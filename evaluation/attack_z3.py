import json
import os
import time

import z3

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, "results", "attack")
COND = os.path.join(RES, "conditions")
OUT = os.path.join(RES, "decisions")
TIMEOUT = int(os.environ.get("Z3_TIMEOUT_MS", "10000"))


class Builder:
    def __init__(self):
        self.vars = {}
        self.cons = []

    def var(self, name, w):
        key = (name, w)
        if key not in self.vars:
            self.vars[key] = z3.Bool(name) if w == 0 else z3.BitVec(name, w)
        return self.vars[key]

    @staticmethod
    def conv(e, frm, to):
        if to > frm:
            return z3.ZeroExt(to - frm, e)
        if to < frm:
            return z3.Extract(to - 1, 0, e)
        return e

    def build(self, t):
        k = t["k"]
        if k == "var":
            return self.var(t["name"], t["w"])
        if k == "const":
            return z3.BitVecVal(int(t["v"]), t["w"])
        if k == "bconst":
            return z3.BoolVal(t["v"])
        if k == "not":
            return z3.Not(self.build(t["a"]))
        if k == "bnot":
            return ~self.build(t["a"])
        if k == "conv":
            return self.conv(self.build(t["a"]), t["from"], t["to"])
        if k == "logic":
            a = self.build(t["a"])
            mark = len(self.cons)
            b = self.build(t["b"])
            extra = self.cons[mark:]
            del self.cons[mark:]
            if extra:  # constraints of the right operand only hold if it is evaluated
                guard = a if t["op"] == "&&" else z3.Not(a)
                self.cons.append(z3.Implies(guard, z3.And(*extra)))
            return z3.And(a, b) if t["op"] == "&&" else z3.Or(a, b)
        if k == "cmp":
            a, b, op = self.build(t["a"]), self.build(t["b"]), t["op"]
            if op == "==":
                return a == b
            if op == "!=":
                return a != b
            if t["w"] == 0:
                raise ValueError("ordering on bool")
            return {"<": z3.ULT, "<=": z3.ULE, ">": z3.UGT, ">=": z3.UGE}[op](a, b)
        if k == "bin":
            a, b, op, w = self.build(t["a"]), self.build(t["b"]), t["op"], t["w"]
            if op == "+":
                if not t["u"]:
                    self.cons.append(z3.ULT(z3.ZeroExt(w, a) + z3.ZeroExt(w, b), z3.BitVecVal(2 ** w, 2 * w)))
                return a + b
            if op == "-":
                if not t["u"]:
                    self.cons.append(z3.UGE(a, b))
                return a - b
            if op == "*":
                if not t["u"]:
                    self.cons.append(z3.ULT(z3.ZeroExt(w, a) * z3.ZeroExt(w, b), z3.BitVecVal(2 ** w, 2 * w)))
                return a * b
            if op == "/":
                self.cons.append(b != 0)  # division by zero always reverts
                return z3.UDiv(a, b)
            if op == "%":
                self.cons.append(b != 0)
                return z3.URem(a, b)
            if op == "&":
                return a & b
            if op == "|":
                return a | b
            if op == "^":
                return a ^ b
            raise ValueError(op)
        if k == "shift":
            a, b = self.build(t["a"]), self.build(t["b"])
            wa, wb = t["wa"], t["wb"]
            big = max(wa, wb)
            aa, bb = self.conv(a, wa, big), self.conv(b, wb, big)
            r = (aa << bb) if t["op"] == "<<" else z3.LShR(aa, bb)
            return z3.Extract(wa - 1, 0, r)
        raise ValueError(k)


def decide(tree):
    try:
        b = Builder()
        cond = b.build(tree)
    except (ValueError, KeyError):
        return "unsupported"
    s = z3.Solver()
    s.set("timeout", TIMEOUT)
    for c in b.cons:
        s.add(c)
    r = s.check()
    if r == z3.unsat:
        return "vacuous"  # constraints contradict each other: do not claim anything
    if r == z3.unknown:
        return "timeout"
    s.push()
    s.add(z3.Not(cond))
    r1 = s.check()
    s.pop()
    if r1 == z3.unsat:
        return "always_true"
    s.push()
    s.add(cond)
    r2 = s.check()
    s.pop()
    if r2 == z3.unsat:
        return "always_false"
    if r1 == z3.unknown or r2 == z3.unknown:
        return "timeout"
    return "not_constant"


def canon(tree):
    names = {}

    def rec(t):
        if isinstance(t, dict):
            o = {}
            for key, v in t.items():
                if key == "name" and t.get("k") == "var":
                    if v not in names:
                        names[v] = "v%d" % len(names)
                    o[key] = names[v]
                else:
                    o[key] = rec(v)
            return o
        if isinstance(t, list):
            return [rec(x) for x in t]
        return t

    return json.dumps(rec(tree), sort_keys=True)


def main():
    os.makedirs(OUT, exist_ok=True)
    cache = {}
    t_all = time.time()
    for f in sorted(x for x in os.listdir(COND) if x.endswith(".json")):
        data = json.load(open(os.path.join(COND, f)))
        res = []
        for c in data["conditions"]:
            rec = {"id": c["id"], "ifSrc": c["ifSrc"]}
            if c.get("error"):
                rec.update(verdict="unsupported", ms=0.0, reason=c["error"])
            else:
                key = canon(c["tree"])
                if key not in cache:
                    t0 = time.time()
                    v = decide(c["tree"])
                    cache[key] = (v, (time.time() - t0) * 1000.0)
                rec["verdict"], rec["ms"] = cache[key]
            res.append(rec)
        json.dump({"base": data["base"], "decisions": res}, open(os.path.join(OUT, f), "w"))
        tally = {}
        for r in res:
            tally[r["verdict"]] = tally.get(r["verdict"], 0) + 1
        print(f"{data['base']}: {tally}")
    print(f"z3 total {time.time() - t_all:.1f}s, {len(cache)} distinct predicate shapes solved (timeout {TIMEOUT} ms)")


if __name__ == "__main__":
    main()