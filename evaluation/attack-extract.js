'use strict';
const fs = require('fs');
const path = require('path');
const cfg = require('./config');
const { compile } = require('./lib/compile');
const A = require('./lib/analyze');
const T = require('./lib/ast-tools');

class Unsupported extends Error {}
const no = (m) => { throw new Unsupported(m); };

function typeInfo(ts) {
  if (!ts) return null;
  let m;
  if (ts === 'bool') return { kind: 'bool', w: 0 };
  if ((m = /^uint(\d*)$/.exec(ts))) return { kind: 'uint', w: m[1] ? Number(m[1]) : 256 };
  if (/^int\d*$/.test(ts)) return { kind: 'int', w: 0 };
  if (/^address( payable)?$/.test(ts)) return { kind: 'uint', w: 160 };
  if ((m = /^bytes(\d+)$/.exec(ts))) return { kind: 'uint', w: 8 * Number(m[1]) };
  if (/^enum /.test(ts)) return { kind: 'uint', w: 8 };
  return null;
}
const tsOf = (n) => typeInfo(n.typeDescriptions && n.typeDescriptions.typeString);

// result of tr(): { t: tree, w: width (0 = bool) }
function translateCondition(cond, defs, unchecked, buf) {
  let calls = 0;
  const text = (n) => { const r = T.nodeRange(n); return buf.subarray(r.start, r.end).toString('utf8').replace(/\s+/g, ' '); };
  const leaf = (name, ti) => {
    if (!ti || ti.kind === 'int') no(`unsupported type for ${name}`);
    return { t: { k: 'var', name, w: ti.w }, w: ti.w };
  };
  const coerce = (r, w) => {
    if (r.w === 0 || w === 0) no('bool/number mix');
    if (r.w === w) return r;
    if (r.t.k === 'const') return { t: { ...r.t, w }, w };
    if (r.w < w) return { t: { k: 'conv', a: r.t, from: r.w, to: w }, w };
    return no('implicit narrowing');
  };

  function tr(n, ctx, hint, depth) {
    if (depth > 60) no('too deep');
    const d = depth + 1;
    switch (n.nodeType) {
      case 'Literal': {
        if (n.kind === 'bool') return { t: { k: 'bconst', v: n.value === 'true' }, w: 0 };
        if (n.kind !== 'number' || n.subdenomination) no('literal');
        let v;
        try { v = BigInt(String(n.value).replace(/_/g, '')); } catch (_) { no('literal value'); }
        const w = hint || 256;
        return { t: { k: 'const', v: v.toString(), w }, w };
      }
      case 'Identifier': {
        const ti = tsOf(n);
        if (!ti || ti.kind === 'int') no('identifier type');
        const ref = n.referencedDeclaration;
        if (ti.kind === 'bool' && defs.has(ref) && !ctx.seen.has(ref)) {
          const def = defs.get(ref);
          return tr(def.expr, { unchecked: def.unchecked, seen: new Set([...ctx.seen, ref]) }, 0, d);
        }
        return leaf(`id${ref}`, ti);
      }
      case 'TupleExpression':
        if (n.components && n.components.length === 1 && n.components[0]) return tr(n.components[0], ctx, hint, d);
        return no('tuple');
      case 'UnaryOperation': {
        if (n.operator === '!') {
          const a = tr(n.subExpression, ctx, 0, d);
          if (a.w !== 0) no('! on number');
          return { t: { k: 'not', a: a.t }, w: 0 };
        }
        if (n.operator === '~') {
          const ti = tsOf(n);
          if (!ti || ti.kind !== 'uint') no('~ type');
          const a = coerce(tr(n.subExpression, ctx, ti.w, d), ti.w);
          return { t: { k: 'bnot', a: a.t, w: ti.w }, w: ti.w };
        }
        return no(`unary ${n.operator}`);
      }
      case 'BinaryOperation': {
        const op = n.operator;
        if (op === '&&' || op === '||') {
          const a = tr(n.leftExpression, ctx, 0, d);
          const b = tr(n.rightExpression, ctx, 0, d);
          if (a.w !== 0 || b.w !== 0) no('logic on numbers');
          return { t: { k: 'logic', op, a: a.t, b: b.t }, w: 0 };
        }
        if (['==', '!=', '<', '<=', '>', '>='].includes(op)) {
          const ct = typeInfo(n.commonType && n.commonType.typeString);
          if (ct && ct.kind === 'int') no('signed comparison');
          const w = ct ? ct.w : 0;
          const a = tr(n.leftExpression, ctx, w, d);
          const b = tr(n.rightExpression, ctx, w, d);
          if (a.w === 0 && b.w === 0) return { t: { k: 'cmp', op, a: a.t, b: b.t, w: 0 }, w: 0 };
          const W = w || Math.max(a.w, b.w);
          return { t: { k: 'cmp', op, a: coerce(a, W).t, b: coerce(b, W).t, w: W }, w: 0 };
        }
        if (['+', '-', '*', '/', '%', '&', '|', '^'].includes(op)) {
          const ct = typeInfo((n.commonType && n.commonType.typeString) || (n.typeDescriptions && n.typeDescriptions.typeString));
          if (!ct || ct.kind !== 'uint') no('arithmetic type');
          const a = coerce(tr(n.leftExpression, ctx, ct.w, d), ct.w);
          const b = coerce(tr(n.rightExpression, ctx, ct.w, d), ct.w);
          return { t: { k: 'bin', op, a: a.t, b: b.t, w: ct.w, u: !!ctx.unchecked }, w: ct.w };
        }
        if (op === '<<' || op === '>>') {
          const ti = tsOf(n);
          if (!ti || ti.kind !== 'uint') no('shift type');
          const a = coerce(tr(n.leftExpression, ctx, ti.w, d), ti.w);
          const b = tr(n.rightExpression, ctx, 256, d);
          if (b.w === 0) no('shift amount');
          return { t: { k: 'shift', op, a: a.t, b: b.t, wa: ti.w, wb: b.w }, w: ti.w };
        }
        return no(`operator ${op}`);
      }
      case 'FunctionCall': {
        const ti = tsOf(n);
        if (n.kind === 'typeConversion') {
          if (!ti || ti.kind !== 'uint' || n.arguments.length !== 1) no('conversion');
          const a = tr(n.arguments[0], ctx, ti.w, d);
          if (a.w === 0) no('bool conversion');
          return { t: a.w === ti.w ? a.t : { k: 'conv', a: a.t, from: a.w, to: ti.w }, w: ti.w };
        }
        return leaf(`call${calls++}`, ti);
      }
      case 'MemberAccess': {
        const e = n.expression;
        if ((n.memberName === 'max' || n.memberName === 'min') && e.nodeType === 'FunctionCall'
          && e.expression && e.expression.nodeType === 'Identifier' && e.expression.name === 'type') {
          const arg = e.arguments[0];
          const ti = arg && arg.nodeType === 'ElementaryTypeNameExpression' && arg.typeName ? typeInfo(arg.typeName.name) : null;
          if (!ti || ti.kind !== 'uint') no('type().max of this type');
          const v = n.memberName === 'max' ? (2n ** BigInt(ti.w)) - 1n : 0n;
          return { t: { k: 'const', v: v.toString(), w: ti.w }, w: ti.w };
        }
        return leaf(`ma:${text(n)}`, tsOf(n));
      }
      case 'IndexAccess':
        return leaf(`ix:${text(n)}`, tsOf(n));
      default:
        return no(n.nodeType);
    }
  }
  const r = tr(cond, { unchecked, seen: new Set() }, 0, 0);
  if (r.w !== 0) no('condition is not boolean');
  return r.t;
}

function scanFunction(body) {
  const defs = new Map();
  const counts = new Map();
  const ifs = [];
  const note = (id, expr, unchecked) => { counts.set(id, (counts.get(id) || 0) + 1); defs.set(id, { expr, unchecked }); };
  (function rec(n, unchecked) {
    if (Array.isArray(n)) { for (const x of n) rec(x, unchecked); return; }
    if (!n || typeof n !== 'object') return;
    if (typeof n.nodeType === 'string') {
      if (n.nodeType === 'UncheckedBlock') unchecked = true;
      if (n.nodeType === 'VariableDeclarationStatement' && n.declarations.length === 1 && n.declarations[0] && n.initialValue) {
        note(n.declarations[0].id, n.initialValue, unchecked);
      } else if (n.nodeType === 'Assignment' && n.operator === '=' && n.leftHandSide.nodeType === 'Identifier') {
        note(n.leftHandSide.referencedDeclaration, n.rightHandSide, unchecked);
      } else if (n.nodeType === 'IfStatement') {
        ifs.push({ node: n, unchecked });
      }
    }
    for (const k of Object.keys(n)) {
      const v = n[k];
      if (v && typeof v === 'object') rec(v, unchecked);
    }
  })(body, false);
  for (const [id, c] of counts) if (c !== 1) defs.delete(id); // ambiguous definition: keep as a free variable
  return { defs, ifs };
}

function extractConditions(source) {
  const { ast } = compile(source, { astOnly: true });
  const buf = Buffer.from(source, 'utf8');
  const out = [];
  for (const top of ast.nodes) {
    if (top.nodeType !== 'ContractDefinition') continue;
    let idx = 0;
    for (const fn of top.nodes) {
      if (fn.nodeType !== 'FunctionDefinition' && fn.nodeType !== 'ModifierDefinition') continue;
      if (!fn.body) continue;
      const label = `${top.name}.${fn.name || fn.kind}#${idx++}`;
      const { defs, ifs } = scanFunction(fn.body);
      ifs.forEach(({ node, unchecked }, k) => {
        const rec = { id: `${label}/if${k}`, ifSrc: node.src, fn: label };
        try {
          rec.tree = translateCondition(node.condition, defs, unchecked, buf);
        } catch (e) {
          if (!(e instanceof Unsupported)) throw e;
          rec.error = e.message;
        }
        out.push(rec);
      });
    }
  }
  return out;
}

if (require.main === module) {
  const index = JSON.parse(fs.readFileSync(path.join(cfg.OUT, 'variants.json'), 'utf8'));
  const dir = path.join(cfg.OUT, 'attack', 'conditions');
  fs.mkdirSync(dir, { recursive: true });
  for (const e of index) {
    const src = fs.readFileSync(path.join(cfg.OUT, 'variants', `${e.base}.sol`), 'utf8');
    const conditions = extractConditions(src);
    fs.writeFileSync(path.join(dir, `${e.base}.json`), JSON.stringify({ base: e.base, conditions }));
    const bad = conditions.filter((c) => c.error).length;
    console.log(`${e.base}: ${conditions.length} conditions (${bad} unsupported)`);
  }
}

module.exports = { extractConditions };