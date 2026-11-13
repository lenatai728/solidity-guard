import json
import os

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, "results")
data = json.load(open(os.path.join(RES, "results.json")))
S = data["summary"]
contracts = data["meta"]["contracts"]
NAN = float("nan")


def stat(c, v, m, field="mean"):
    s = S.get(c, {}).get(v, {}).get(m)
    return NAN if s is None else s[field]


def items(vs):
    return [(c, v) for c in contracts for v in vs]


def panel(ax, its, series, title, scale=1.0, log=False):
    x = np.arange(len(its))
    n = len(series)
    w = 0.8 / n
    for i, (label, metric) in enumerate(series):
        vals = [stat(c, v, metric) * scale for c, v in its]
        errs = [stat(c, v, metric, "sd") * scale for c, v in its]
        errs = [0.0 if e != e else e for e in errs]
        ax.bar(x + (i - (n - 1) / 2) * w, vals, w, yerr=errs, capsize=2, label=label)
    ax.set_xticks(x)
    ax.set_xticklabels([f"{c}\n{v}" for c, v in its], fontsize=6)
    ax.set_title(title, fontsize=10)
    if log:
        ax.set_yscale("log")
    ax.legend(fontsize=7)


fig, axes = plt.subplots(2, 3, figsize=(17, 9))
ins = items(["V2", "V3", "V3x"])
flat = items(["V3", "V3x"])
panel(axes[0][0], ins, [("dead-code remover", "resilience.dead.removedPct"),
                        ("z3 + dead-code", "resilience.combined.removedPct")],
      "Inserted statements removed (%)", 100)
panel(axes[0][1], ins, [("identified by z3", "resilience.z3.identifiedPct")],
      "Opaque predicates identified (%)", 100)
panel(axes[0][2], flat, [("naive attacker", "resilience.dispatch.naive.recall"),
                         ("state-aware attacker", "resilience.dispatch.aware.recall")],
      "Dispatcher: true edges recovered (%)", 100)
panel(axes[1][0], items(["V1", "V2", "V3", "V3x"]), [("vs original", "resilience.similarity.raw"),
                                                     ("after z3 + dead-code", "resilience.similarity.afterAttack")],
      "Alpha-normalised AST similarity to V0 (1 = identical)")
panel(axes[1][1], ins, [("size", "resilience.optimizer.sizeResidual"),
                        ("JUMPI count", "resilience.optimizer.jumpiResidual")],
      "Overhead surviving solc optimizer (%)", 100)
panel(axes[1][2], ins, [("z3 (sum over predicates)", "resilience.z3.msTotal"),
                        ("z3 + dead-code (rewrite)", "resilience.combined.ms")],
      "Attack time per variant (ms, log)", 1.0, log=True)
fig.suptitle("Resilience against automated attacks (mean ± sd over seeds)")
fig.tight_layout()
fig.savefig(os.path.join(RES, "fig_resilience.png"), dpi=150)
print("wrote fig_resilience.png")