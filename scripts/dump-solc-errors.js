// Debug helper: prints the source around every solc ParserError.
const fs = require('fs');
const path = require('path');
const solc = require('solc');

const orig = solc.compile.bind(solc);
const dir = path.join(process.cwd(), 'debug-fails');
let n = 0;

solc.compile = function (inputStr, ...rest) {
  const out = orig(inputStr, ...rest);
  try {
    const res = JSON.parse(out);
    const errs = (res.errors || []).filter(
      (e) => e.severity === 'error' && /ParserError/.test(e.type || '')
    );
    if (errs.length) {
      const input = JSON.parse(inputStr);
      fs.mkdirSync(dir, { recursive: true });
      for (const e of errs) {
        const file = e.sourceLocation && e.sourceLocation.file;
        const content = input.sources[file].content;
        const buf = Buffer.from(content, 'utf8');
        const start = e.sourceLocation.start;
        const line = buf.subarray(0, start).toString('utf8').split('\n').length; // 1-based
        const lines = content.split('\n');
        const from = Math.max(0, line - 9);
        const to = Math.min(lines.length, line + 3);
        const f = path.join(dir, `fail-${++n}.sol`);
        fs.writeFileSync(f, content);
        console.log(`\n=== ${e.message}  (line ${line}) -> ${f}`);
        for (let i = from; i < to; i++) {
          console.log(`${i + 1 === line ? '>>' : '  '} ${String(i + 1).padStart(4)} | ${lines[i]}`);
        }
      }
    }
  } catch (_) { /* never break compilation because of the debug hook */ }
  return out;
};