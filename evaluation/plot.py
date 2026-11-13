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
variants = data["meta"]["variants"]
NAN = float("nan")


def stat(c, v, m, field="mean"):
    s = S.get(c, {}).get(v, {}).get(m)
    return NAN if s is None else s[field]


def bars(ax, metric, title):
    n = len(contracts)
    w = 0.8 / n
    x = np.arange(len(variants))
    for i, c in enumerate(contracts):
        vals = [stat(c, v, metric) for v in variants]
        errs = [stat(c, v, metric, "sd") for v in variants]
        ax.bar(x + (i - (n - 1) / 2) * w, vals, w, yerr=errs, capsize=2, label=c)
    ax.set_xticks(x)
    ax.set_xticklabels(variants)
    ax.set_title(title, fontsize=10)


def panel_figure(metrics, fname, suptitle):
    fig, axes = plt.subplots(2, 3, figsize=(15, 8))
    for ax, (m, t) in zip(axes.flat, metrics):
        bars(ax, m, t)
    axes.flat[0].legend(fontsize=8)
    fig.suptitle(suptitle)
    fig.tight_layout()
    fig.savefig(os.path.join(RES, fname), dpi=150)
    plt.close(fig)


panel_figure([
    ("potency.statements", "Statements (AST)"),
    ("potency.cyclomaticTotal", "Cyclomatic complexity (sum over functions)"),
    ("potency.maxNesting", "Max nesting depth of if/loops"),
    ("bytecode.off.jumpdest", "JUMPDEST count (optimizer off)"),
    ("bytecode.off.jumpi", "JUMPI count (optimizer off)"),
    ("bytecode.off.size", "Deployed bytecode size, bytes (optimizer off)"),
], "fig_potency.png", "Potency (mean ± sd over seeds)")

panel_figure([
    ("stealth.generatedShare", "Share of names not present in the original"),
    ("stealth.insertedShare", "Share of statements added by obfuscation"),
    ("stealth.meanNameLength", "Mean declared-name length"),
    ("stealth.nameEntropy", "Character entropy of declared names (bits)"),
    ("stealth.jsdOriginal", "JSD of AST node-type histogram vs original"),
    ("stealth.jsdReference", "JSD of AST node-type histogram vs reference corpus"),
], "fig_stealth.png", "Stealth: source-level proxies (mean ± sd over seeds)")

COST = [
    ("bytecode.%s.size", "Deployed size / V0"),
    ("gas.%s.deploy", "Deployment gas / V0"),
    ("gas.%s.sequence", "Runtime gas, fixed call sequence / V0"),
]
rungs = variants[1:]


def ratio(c, v, metric):
    base = stat(c, "V0", metric)
    val = stat(c, v, metric)
    sd = stat(c, v, metric, "sd")
    if not base or base != base or val != val:
        return NAN, 0.0
    return val / base, (0.0 if sd != sd else sd / base)


fig, axes = plt.subplots(len(contracts), 3, figsize=(15, 3.6 * len(contracts)), squeeze=False)
x = np.arange(len(rungs))
w = 0.38
for r, c in enumerate(contracts):
    for col, (pat, title) in enumerate(COST):
        ax = axes[r][col]
        for j, (tag, label) in enumerate([("off", "optimizer off"), ("on", "optimizer on (runs=200)")]):
            pairs = [ratio(c, v, pat % tag) for v in rungs]
            ax.bar(x + (j - 0.5) * w, [p[0] for p in pairs], w, yerr=[p[1] for p in pairs], capsize=2, label=label)
        ax.axhline(1, color="k", lw=0.8, ls="--")
        ax.set_xticks(x)
        ax.set_xticklabels(rungs)
        ax.set_title(f"{c}: {title}", fontsize=9)
axes[0][0].legend(fontsize=8)
fig.suptitle("Cost relative to the original (mean over seeds, error bar = sd)")
fig.tight_layout()
fig.savefig(os.path.join(RES, "fig_cost.png"), dpi=150)
plt.close(fig)
print("wrote fig_potency.png, fig_stealth.png, fig_cost.png")