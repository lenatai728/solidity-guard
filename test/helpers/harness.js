'use strict';

const norm = (v) => {
  if (typeof v === 'bigint') return v.toString();
  if (Array.isArray(v)) return v.map(norm);
  return v;
};

function revertReason(ethers, e, iface) {
  const data = e?.data ?? e?.error?.data ?? e?.info?.error?.data;
  const hex = typeof data === 'string' ? data : data?.data;
  if (typeof hex === 'string' && hex.startsWith('0x') && hex.length >= 10) {
    try {
      const pe = iface.parseError(hex);
      if (pe) return `${pe.name}(${norm(Array.from(pe.args)).join(',')})`;
    } catch (_) { /* fall through */ }
    if (hex.startsWith('0x08c379a0')) {
      try { return ethers.AbiCoder.defaultAbiCoder().decode(['string'], '0x' + hex.slice(10))[0]; } catch (_) { /* */ }
    }
  }
  return e?.reason ?? e?.revert?.name ?? 'revert';
}

/** Runs fn(); returns a comparable record: success (+events / return value) or revert reason. */
async function attempt(ethers, iface, label, fn) {
  try {
    const r = await fn();
    if (r && typeof r.wait === 'function') {
      const rc = await r.wait();
      const events = [];
      for (const log of rc.logs) {
        let p = null;
        try { p = iface.parseLog(log); } catch (_) { /* unknown log */ }
        events.push(p ? { name: p.name, args: norm(Array.from(p.args)) } : { raw: log.data });
      }
      return { label, ok: true, events };
    }
    return { label, ok: true, value: norm(r) };
  } catch (e) {
    return { label, ok: false, reason: revertReason(ethers, e, iface) };
  }
}

async function makeCtx(ethers, artifact, args = []) {
  const signers = await ethers.getSigners();
  const factory = new ethers.ContractFactory(artifact.abi, '0x' + artifact.evm.bytecode.object, signers[0]);
  const c = await factory.deploy(...args);
  await c.waitForDeployment();
  return {
    c, signers, provider: ethers.provider, ethers, norm,
    attempt: (label, fn) => attempt(ethers, c.interface, label, fn),
  };
}

module.exports = { makeCtx, norm };