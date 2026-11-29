// 比较两个目录的 public 成员签名（忽略参数名），用于核对存根和反编译源码是否一致。
// 用法：node scripts/compare-api.mjs api-src/3.3 references/bvn3.3
import fs from 'node:fs'
import path from 'node:path'
import { parseAS3 } from './as3-parser.mjs'

function walk(d, out = []) {
  for (const f of fs.readdirSync(d, { withFileTypes: true })) {
    const p = path.join(d, f.name)
    if (f.isDirectory()) walk(p, out)
    else if (p.endsWith('.as')) out.push(p)
  }
  return out
}
const load = (root) => {
  const m = new Map()
  for (const f of walk(root)) {
    const c = parseAS3(fs.readFileSync(f, 'utf8'), f)
    if (c) m.set((c.package ? c.package + '.' : '') + c.name, c)
    else console.log('NOPARSE', f)
  }
  return m
}
const a = load(process.argv[2])
const b = load(process.argv[3])
console.log('stub classes', a.size, 'src classes', b.size)
const sig = (m) => `${m.static ? 'static ' : ''}${m.kind} ${m.name}(${(m.params || []).map((p) => p.type + (p.default !== undefined ? '=' + p.default : '')).join(',')}):${m.returns || m.type}`
let diffs = 0
for (const [k, c] of b) {
  if (!a.has(k)) { if (c.access === 'public') console.log('MISSING CLASS', k); continue }
  const pa = new Set(a.get(k).members.filter((m) => m.access === 'public').map(sig))
  const pb = new Set(c.members.filter((m) => m.access === 'public').map(sig))
  for (const s of pb) if (!pa.has(s)) { console.log(k, '+src', s); diffs++ }
  for (const s of pa) if (!pb.has(s)) { console.log(k, '-src', s); diffs++ }
}
for (const k of a.keys()) if (!b.has(k)) console.log('STUB ONLY', k)
console.log('diffs', diffs)
