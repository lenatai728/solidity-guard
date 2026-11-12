'use strict';
const { compileAst } = require('../compiler');
const { walk, parseSrc, byteLen } = require('../utils/ast-utils');
const { SourceEditor } = require('../utils/source-editor');
const { NameGenerator } = require('../utils/name-generator');

function collectFacts(ast) {
  const facts = {
    asmRefs: new Set(),          // declaration ids referenced from inline assembly
    namedArgCallees: new Set(),  // function ids called with f({a: 1}) syntax
    unresolvedNamedCall: false,  // e.g. new C({a: 1}) -> be conservative with all params
    candidates: [],
    preserved: 0,                // public/external API items we deliberately keep
  };
  const add = (node, kind, ownerFnId = null) => {
    if (node && node.name) facts.candidates.push({ node, kind, ownerFnId });
  };
  const overridable = (n) =>
    Boolean(n.virtual || n.overrides || (n.baseFunctions && n.baseFunctions.length) ||
            (n.baseModifiers && n.baseModifiers.length));

  walk(ast, (n) => {
    switch (n.nodeType) {
      case 'InlineAssembly':
        for (const r of n.externalReferences || []) facts.asmRefs.add(r.declaration);
        break;

      case 'FunctionCall':
        if (n.names && n.names.length > 0) {
          const e = n.expression;
          if (e && (e.nodeType === 'Identifier' || e.nodeType === 'MemberAccess') && e.referencedDeclaration != null) {
            facts.namedArgCallees.add(e.referencedDeclaration);
          } else {
            facts.unresolvedNamedCall = true;
          }
        }
        break;

      case 'ContractDefinition':
        for (const c of n.nodes) {
          if (c.nodeType === 'VariableDeclaration' && c.stateVariable) {
            if ((c.visibility === 'internal' || c.visibility === 'private') && !overridable(c)) add(c, 'state-var');
            else facts.preserved++;
          }
        }
        break;

      case 'FunctionDefinition': {
        const renamableFn =
          (n.kind === 'function' || n.kind === 'freeFunction') && n.name &&
          (n.visibility === 'internal' || n.visibility === 'private') && !overridable(n) && n.implemented;
        if (renamableFn) add(n, 'function');
        else if (n.name) facts.preserved++;
        if (n.implemented && !overridable(n)) {
          for (const p of [...n.parameters.parameters, ...n.returnParameters.parameters]) add(p, 'param', n.id);
        }
        break;
      }

      case 'ModifierDefinition':
        if (!overridable(n)) {
          add(n, 'modifier');
          for (const p of n.parameters.parameters) add(p, 'param', n.id);
        }
        break;

      case 'TryCatchClause':
        if (n.parameters) for (const p of n.parameters.parameters) add(p, 'param', null);
        break;

      case 'VariableDeclarationStatement':
        for (const d of n.declarations) if (d) add(d, 'local');
        break;

      default:
    }
  });
  return facts;
}

function apply(source, options = {}) {
  const { nameStyle = 'seq', seed = 1, renameParams = true } = options;
  const ast = compileAst(source);
  const facts = collectFacts(ast);
  const editor = new SourceEditor(source);
  const skipped = [];

  // ---- 1. decide which declarations are eligible --------------------------------
  const targets = new Map();
  for (const c of facts.candidates) {
    const n = c.node;
    let reason = null;
    if (facts.asmRefs.has(n.id)) reason = 'referenced from inline assembly';
    else if (!n.nameLocation) reason = 'AST has no nameLocation';
    else if (c.kind === 'param' && !renameParams) reason = 'parameter renaming disabled';
    else if (c.kind === 'param' && facts.unresolvedNamedCall) reason = 'unresolved named-argument call in file';
    else if (c.kind === 'param' && c.ownerFnId != null && facts.namedArgCallees.has(c.ownerFnId)) {
      reason = 'function is called with named arguments';
    }
    if (reason) { skipped.push({ name: n.name, kind: c.kind, reason }); continue; }

    const loc = parseSrc(n.nameLocation);
    if (editor.slice(loc.start, loc.end) !== n.name) {
      skipped.push({ name: n.name, kind: c.kind, reason: 'declaration text mismatch' });
      continue;
    }
    targets.set(n.id, { id: n.id, kind: c.kind, oldName: n.name, declRange: loc, refs: [], bad: null });
  }

  // ---- 2. collect every reference to those declarations ------------------------
  const seen = new Set();
  const addRef = (id, range, expected) => {
    const t = targets.get(id);
    if (!t || t.bad) return;
    if (expected !== t.oldName || editor.slice(range.start, range.end) !== expected) {
      t.bad = 'reference text mismatch';
      return;
    }
    const key = `${range.start}:${range.end}`;
    if (seen.has(key)) return;
    seen.add(key);
    t.refs.push(range);
  };

  walk(ast, (n) => {
    if (n.nodeType === 'Identifier') {
      if (n.referencedDeclaration != null) {
        addRef(n.referencedDeclaration, parseSrc(n.src), n.name);
      } else {
        for (const id of n.overloadedDeclarations || []) {
          if (targets.has(id)) targets.get(id).bad = 'ambiguous overloaded reference';
        }
      }
    } else if (n.nodeType === 'IdentifierPath') {
      if (n.referencedDeclaration != null && targets.has(n.referencedDeclaration)) {
        const last = n.name.split('.').pop();
        const full = parseSrc(n.src);
        addRef(n.referencedDeclaration, { start: full.end - byteLen(last), end: full.end }, last);
      }
    } else if (n.nodeType === 'MemberAccess') {
      const id = n.referencedDeclaration;
      if (id != null && targets.has(id)) {
        if (!n.memberLocation) targets.get(id).bad = 'MemberAccess without memberLocation';
        else addRef(id, parseSrc(n.memberLocation), n.memberName);
      }
    }
  });

  // ---- 3. generate fresh names and queue the edits -------------------------------
  const used = new Set(source.match(/[A-Za-z_$][A-Za-z0-9_$]*/g) || []); // conservative: every token
  const gen = new NameGenerator({ style: nameStyle, seed, used });
  const ordered = [...targets.values()].sort((a, b) => a.declRange.start - b.declRange.start);
  const details = [];
  for (const t of ordered) {
    if (t.bad) { skipped.push({ name: t.oldName, kind: t.kind, reason: t.bad }); continue; }
    const newName = gen.next();
    editor.replace(t.declRange.start, t.declRange.end, newName);
    for (const r of t.refs) editor.replace(r.start, r.end, newName);
    details.push({ kind: t.kind, from: t.oldName, to: newName, references: t.refs.length });
  }

  return {
    source: editor.apply(),
    report: {
      summary: `${details.length} identifiers renamed, ${skipped.length} skipped, ` +
               `${facts.preserved} public-interface items preserved`,
      renamed: details.length,
      skipped,
      details,
    },
  };
}

module.exports = { name: 'rename', apply };