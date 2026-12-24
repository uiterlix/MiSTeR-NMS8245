// Types a program in on an NMS 8245 in openMSX and compares what JavaScript says with
// what Node says.
//   node compare.mjs JS.ROM JS.SYM GC < file.js      (GC 1: garbage is collected for every new object)
//   FUZZ=seed,count node compare.mjs JS.ROM JS.SYM GC     random expressions instead
// PART=2/4: the second quarter; what comes before it is typed, but not compared.
import vm from 'node:vm'
import { inspect } from 'node:util'
import { spawnSync } from 'node:child_process'
import { readFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
const [rom, sym, gc = '0'] = process.argv.slice(2)
let lines
if (process.env.FUZZ) {
  let [seed, count] = process.env.FUZZ.split(',').map(Number)
  const rnd = n => { seed = seed + 0x6D2B79F5 | 0; let t = Math.imul(seed ^ seed >>> 15, 1 | seed); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) % n }
  const pick = a => a[rnd(a.length)]
  const atom = () => pick([() => String(rnd(10)), () => String(rnd(400)), () => String(rnd(32768)), () => String(rnd(100000)), () => rnd(200) / 8 + '', () => pick(['NaN', 'Infinity', 'true', 'false', 'null', 'undefined', '0x80000000', '1e10', '0.1']),
    () => pick(["''", "'a'", "'ab'", "'b'", "'12'", "' 7 '", "'-3'", "'q1'", "'1.5'", "'0x1F'"]), () => pick(['va', 'vb', 'vc', 'vd', 've'])])()
  const env = { va: 3, vb: -25, vc: 'str', vd: 1000, ve: 2.5 }
  let bad
  // What only shows that numbers have 14 decimal digits here, and no -0: too big for them, or a difference that is nearly nothing.
  const eighths = v => !Number.isFinite(Number(v)) || Number.isInteger(Number(v) * 8)
  const inRange = v => typeof v !== 'number' || !Number.isFinite(v) || Object.is(v, 0) || (Math.abs(v) < 1e13 && Math.abs(v) > 1e-6)
  const val = t => { const v = Function(...Object.keys(env), 'return (' + t + ')')(...Object.values(env)); if (!inRange(v) || (typeof v === 'string' && (v.length > 60 || /\.\d{6}|e[-+]/.test(v)))) bad = true; return v }
  const gen = d => {
    let t
    if (d == 0) t = atom()
    else {
      const k = rnd(20)
      if (k < 14) { const a = gen(d - 1), op = pick(['+', '-', '*', '/', '%', '&', '|', '^', '<<', '>>', '>>>', '==', '!=', '===', '!==', '<', '>', '<=', '>=', '+', '-', '*', '&&', '||', '??', ',', '/']), b = gen(d - 1); t = `(${a} ${op} ${b})`; if (op === '%' && !(eighths(val(a)) && eighths(val(b)))) bad = true }
      else if (k < 18) t = pick(['-', '+', '!', '~', 'typeof ']) + gen(d - 1).replace(/^([-+])/, ' $1')
      else t = '(' + gen(d - 1) + ' ? ' + gen(d - 1) + ' : ' + gen(d - 1) + ')'
    }
    val(t); return t
  }
  lines = ["let va = 3, vb = -25, vc = 'str', vd = 1000, ve = 2.5"]
  while (lines.length < count) { bad = false; const t = gen(1 + rnd(4)); if (t.length <= 240 && !bad) lines.push(t) }
} else lines = readFileSync(0, 'utf8').trimEnd().split('\n')

// as JavaScript there shows a value: Node's way, but all on one line, and functions and errors shorter
const isErr = v => Object.prototype.toString.call(v) === '[object Error]'
const show = v => isErr(v) ? String(v) : inspect(v, { breakLength: Infinity, compact: true, maxArrayLength: null, maxStringLength: null })
  .replace(/\[Function[^\]]*\]|\[class[^\]]*\]/g, 'function').replace(/(?<![\w.'])-0(?![\w.'])/g, '0')
let out = []
const print = (...a) => { out.push(a.map(v => typeof v === 'string' ? v : show(v)).join(' ')) }
const ctx = vm.createContext({ print, console: { log: print } })
vm.runInContext('Error.stackTraceLimit = 0', ctx)
const brief = t => t.replace(/^((?!Reference)\w+Error: ).*$/gm, '$1').trimEnd() // the text of an error may differ
const want = []
let text = '', first = 0
lines.forEach((l, i) => {
  if (!text.trim()) { text = ''; first = i }
  text += l + '\n'; out = []
  if (text.lastIndexOf('/*') > text.lastIndexOf('*/')) return
  try { new vm.Script(text) } catch (e) {
    if (/end of input|Unterminated template/.test(e.message)) return
  }
  try { const v = vm.runInContext(text, ctx); if (v !== undefined) out.push(show(v)) }
  catch (e) { out.push(isErr(e) ? String(e).replace(/Cannot access.*/, 'no value yet') : 'Uncaught ' + show(e)) }
  want.push([first, text, out.join('\n')]); text = ''
})
const NUM = /-?\d+(\.\d+)?(e[-+]\d+)?/g
const near = (a, b) => {  // the same, but for the last digits of fractions
  if (a === b) return true
  if (a.replace(NUM, '#') !== b.replace(NUM, '#')) return false
  const y = b.match(NUM)
  return (a.match(NUM) ?? []).every((p, i) => p === y[i] || (/[.e]/.test(p + y[i]) || p.length > 13) && Math.abs(p - y[i]) <= 1e-12 * Math.abs(p) + 1e-13)
}
const [k, n] = (process.env.PART ?? '1/1').split('/').map(Number)
const from = want.length * (k - 1) / n | 0, todo = want.slice(0, want.length * k / n | 0)
const p = spawnSync('python3', [fileURLToPath(new URL('type.py', import.meta.url)), rom, sym, gc, String(todo.slice(0, from).reduce((s, w) => s + w[1].split('\n').length - 1, 0))],
  { input: JSON.stringify(todo.map(w => w[1].slice(0, -1)).join('\n').split('\n')), encoding: 'utf8', maxBuffer: 1 << 26 })
if (p.status || p.stderr) { console.log('FAILED:', p.stderr); if (p.status) process.exit(1) }
const got = JSON.parse(p.stdout)
let fails = 0
todo.forEach(([line, t, w], i) => {
  const mine = got.splice(0, t.split('\n').length - 1).map(s => s.replace(/(^|\n)[>.] $/, '$1')).join('')
  if (i >= from && !near(brief(w), brief(mine)) && fails++ < (process.env.SHOW ?? 25)) console.log(`line ${line + 1}: ${t.trimEnd()}\n  Node: ${brief(w)}\n  MSX:  ${brief(mine)}`)
})
console.log(fails ? `FAILED: ${fails} of ${todo.length - from}` : `PASSED: ${todo.length - from} pieces`)
process.exit(fails ? 1 : 0)
