/**
 * Tests the kit on this machine without doing it twice.
 *
 *   pnpm run kit -- <test function>...        the tests you are working on
 *   pnpm run kit -- --all                     everything
 *   pnpm run kit -- --copy <name>             a scratch copy to break or measure; prints its folder
 *   pnpm run kit -- --copy <name> --from <commit>
 *   pnpm run kit -- --in <name> <test function>...   or --all, in that copy
 *
 * `--again` runs what has already passed. `docs/running-the-app.md` § *Testing the kit* has the
 * reasons and the measurements.
 *
 * **What has passed is remembered by content**, for every worktree and copy on this machine, in
 * `~/Library/Caches/daybyday/kit`. Only a pass is remembered, and only one that ran a test.
 *
 * **`--all` asks GitHub first.** Where the code is a pushed commit's, or `main`'s, GitHub tests it
 * anyway, and its answer covers every test. Otherwise it runs here, without the two slow tests
 * named in `scripts/lib/kit.ts`. Nothing merges before GitHub has run those too.
 */
import { execFileSync, spawn, spawnSync } from 'node:child_process'
import { createHash } from 'node:crypto'
import { appendFileSync, existsSync, mkdirSync, readdirSync, readFileSync, renameSync, rmSync, statSync, writeFileSync } from 'node:fs'
import { homedir } from 'node:os'
import path from 'node:path'

import { repoSlug } from './lib/ci.ts'
import { claim, contentKey, parseTree, SLOW_TESTS, testsRun, verdict, type CheckRun, type Slot } from './lib/kit.ts'

const KIT = 'src/DayByDayKit'
const CACHE = path.join(homedir(), 'Library', 'Caches', 'daybyday', 'kit')
// GitHub takes about five minutes. Past this it is stuck, and running here is the better answer.
const WAIT_MINUTES = 15

function fail(message: string): never {
  console.error(`kit: ${message}`)
  process.exit(1)
}

function git(args: string[], input?: string): string {
  return execFileSync('git', args, { encoding: 'utf8', input, maxBuffer: 64 * 1024 * 1024, stdio: ['pipe', 'pipe', 'pipe'] })
}

function gitOr(args: string[]): string | null {
  try {
    return git(args).trim()
  } catch {
    return null
  }
}

function gh(args: string[]): string | null {
  const local = path.join(homedir(), '.local', 'bin', 'gh')
  const result = spawnSync(existsSync(local) ? local : 'gh', args, { encoding: 'utf8', maxBuffer: 64 * 1024 * 1024 })
  return result.status === 0 ? result.stdout : null
}

const root = git(['rev-parse', '--show-toplevel']).trim()
process.chdir(root)
const worktree = path.basename(root)

// --- arguments

const args = process.argv.slice(2).filter((a) => a !== '--')
function flag(name: string): boolean {
  const at = args.indexOf(name)
  if (at >= 0) args.splice(at, 1)
  return at >= 0
}
function option(name: string): string | undefined {
  const at = args.indexOf(name)
  if (at < 0) return undefined
  const [, value] = args.splice(at, 2)
  if (value === undefined || value.startsWith('--')) fail(`${name} takes a value`)
  return value
}
const again = flag('--again')
const all = flag('--all')
const copyName = option('--copy')
const from = option('--from')
const inName = option('--in')
const unknown = args.find((a) => a.startsWith('-'))
if (unknown !== undefined) fail(`no option ${unknown}; see the head of scripts/kit.ts`)
if (from !== undefined && copyName === undefined) fail('--from goes with --copy')
if (copyName !== undefined && (all || inName !== undefined || args.length > 0)) fail('--copy only makes the copy; run tests in it with --in')
if (copyName === undefined && all === args.length > 0) fail('name the tests to run, or --all')

// --- the files that make up the package

/** Every file of the package under `dir`, build output and hidden files aside. */
function walk(dir: string, below = ''): string[] {
  return readdirSync(path.join(dir, below), { withFileTypes: true }).flatMap((entry) => {
    if (entry.name.startsWith('.')) return []
    const file = path.join(below, entry.name)
    return entry.isDirectory() ? walk(dir, file) : [file]
  })
}

function keyOfFolder(dir: string): string {
  const files = walk(dir)
  const blobs = git(['hash-object', '--no-filters', '--stdin-paths'], files.map((f) => path.join(dir, f)).join('\n')).trim().split('\n')
  return contentKey(files.map((file, i) => ({ path: file, blob: blobs[i]! })))
}

function keyOfCommit(ref: string): string | null {
  const listing = gitOr(['ls-tree', '-r', `${ref}:${KIT}`])
  return listing === null ? null : contentKey(parseTree(listing).filter(({ path: p }) => !p.split('/').some((part) => part.startsWith('.'))))
}

// --- scratch copies

const SLOTS = path.join(CACHE, 'slots')

function slots(): Slot[] {
  if (!existsSync(SLOTS)) return []
  return readdirSync(SLOTS).flatMap((entry) => {
    const owner = path.join(SLOTS, entry, 'owner.json')
    return existsSync(owner) ? [{ slot: Number(entry), ...(JSON.parse(readFileSync(owner, 'utf8')) as { worktree: string; name: string }) }] : []
  })
}

function folderOf(slot: Slot): string {
  return path.join(SLOTS, String(slot.slot), 'DayByDayKit')
}

/** Two sessions may ask at the same moment, so claiming is done one at a time. */
function claimed(name: string): Slot {
  mkdirSync(SLOTS, { recursive: true })
  const lock = path.join(CACHE, 'claiming')
  for (let tries = 0; ; tries++) {
    try {
      mkdirSync(lock)
      break
    } catch {
      // Held for milliseconds. One a minute old belongs to a run that was killed.
      if (existsSync(lock) && Date.now() - statSync(lock, { throwIfNoEntry: false })!.mtimeMs > 60_000) rmSync(lock, { recursive: true, force: true })
      if (tries > 700) fail(`${lock} is held; delete it if nothing else is running`)
      Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, 100)
    }
  }
  try {
    const standing = new Set(
      git(['worktree', 'list', '--porcelain']).split('\n').filter((l) => l.startsWith('worktree ')).map((l) => path.basename(l.slice('worktree '.length))),
    )
    const slot = claim(slots(), worktree, name, standing)
    mkdirSync(path.join(SLOTS, String(slot.slot)), { recursive: true })
    writeFileSync(path.join(SLOTS, String(slot.slot), 'owner.json'), JSON.stringify({ worktree, name }))
    return slot
  } finally {
    rmSync(lock, { recursive: true, force: true })
  }
}

/** Makes `to` hold exactly `files`. A file already right is not touched, so it is not rebuilt. */
function sync(files: { path: string; content: Buffer }[], to: string): number {
  mkdirSync(to, { recursive: true })
  const wanted = new Set(files.map((f) => f.path))
  let changed = 0
  for (const extra of walk(to).filter((f) => !wanted.has(f))) {
    rmSync(path.join(to, extra))
    changed++
  }
  for (const file of files) {
    const target = path.join(to, file.path)
    if (existsSync(target) && readFileSync(target).equals(file.content)) continue
    mkdirSync(path.dirname(target), { recursive: true })
    writeFileSync(target, file.content)
    changed++
  }
  return changed
}

if (copyName !== undefined) {
  let files: { path: string; content: Buffer }[]
  if (from === undefined) {
    files = walk(KIT).map((file) => ({ path: file, content: readFileSync(path.join(KIT, file)) }))
  } else {
    const listing = gitOr(['ls-tree', '-r', `${from}:${KIT}`])
    if (listing === null) fail(`${from} has no ${KIT}`)
    files = parseTree(listing)
      .filter(({ path: p }) => !p.split('/').some((part) => part.startsWith('.')))
      .map(({ path: file, blob }) => ({ path: file, content: execFileSync('git', ['cat-file', 'blob', blob], { maxBuffer: 64 * 1024 * 1024 }) }))
  }
  const slot = claimed(copyName)
  const folder = folderOf(slot)
  const built = existsSync(path.join(folder, '.build'))
  const changed = sync(files, folder)
  console.error(`kit: copy "${copyName}" holds ${from ?? 'this worktree'}, ${changed} file(s) changed${built ? '' : '; its first build takes about a minute'}`)
  console.log(folder)
  process.exit(0)
}

// --- what has already passed

let folder = path.join(root, KIT)
if (inName !== undefined) {
  const own = slots().find((s) => s.worktree === worktree && s.name === inName)
  if (!own) fail(`no copy "${inName}" of this worktree; make it with: pnpm run kit -- --copy ${inName}`)
  folder = folderOf(own)
}
const key = keyOfFolder(folder)
const selection = all ? 'all' : `only ${[...args].sort().join(' ')}`
const toolchain = execFileSync('swift', ['--version'], { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] })
const memory = path.join(CACHE, 'passed', createHash('sha256').update(`${key}\n${selection}\n${toolchain}`).digest('hex').slice(0, 40))

function remember(what: string): void {
  mkdirSync(path.dirname(memory), { recursive: true })
  const fresh = `${memory}.${process.pid}`
  writeFileSync(fresh, `${what}, ${new Date().toLocaleString('en-GB')}, from ${worktree}\n`)
  renameSync(fresh, memory)
}

if (!again && existsSync(memory)) {
  console.log(`kit: this exact code has already passed — ${readFileSync(memory, 'utf8').trim()}. Nothing run; --again runs it.`)
  process.exit(0)
}

// --- GitHub's answer, for the whole suite

function checksOn(sha: string): CheckRun[] {
  const answer = gh(['api', `repos/${repoSlug()}/commits/${sha}/check-runs?per_page=100`, '--jq', '.check_runs'])
  return answer === null ? [] : (JSON.parse(answer) as CheckRun[])
}

if (all && !again) {
  for (const ref of ['HEAD', 'origin/main']) {
    if (keyOfCommit(ref) !== key) continue
    const sha = git(['rev-parse', ref]).trim()
    const until = Date.now() + WAIT_MINUTES * 60_000
    let answer = verdict(checksOn(sha))
    if (answer.state === 'running') console.log(`kit: GitHub is testing ${ref} (${sha.slice(0, 7)}) now; waiting for its answer`)
    while (answer.state === 'running' && Date.now() < until) {
      await new Promise((resolve) => setTimeout(resolve, 15_000))
      answer = verdict(checksOn(sha))
    }
    if (answer.state === 'passed') {
      const log = answer.run.conclusion === 'success' ? gh(['api', '--allow-escape-sequences', `repos/${repoSlug()}/actions/jobs/${answer.run.id}/logs`]) : null
      const count = log === null ? 0 : testsRun(log)
      const what = `GitHub ran ${count > 0 ? `all ${count} tests` : 'every test'} for ${ref} (${sha.slice(0, 7)})`
      remember(what)
      console.log(`kit: passed — ${what}. Nothing run here.`)
      process.exit(0)
    }
    if (answer.state === 'failed') {
      const log = gh(['api', '--allow-escape-sequences', `repos/${repoSlug()}/actions/jobs/${answer.run.id}/logs`]) ?? ''
      console.log(log.split('\n').filter((line) => /✘|error:/.test(line)).slice(0, 60).join('\n'))
      fail(`failed on GitHub for ${ref} (${sha.slice(0, 7)}). Run the tests above here by name.`)
    }
  }
}

// --- here

// A home folder of its own: the tests open the record's real place, and another version of the
// app may have left a record there that this one refuses.
const home = path.join(CACHE, 'homes', inName === undefined ? worktree : `${worktree}-${inName}`)
mkdirSync(home, { recursive: true })
const logs = path.join(CACHE, 'logs')
mkdirSync(logs, { recursive: true })
for (const old of readdirSync(logs)) {
  if (Date.now() - statSync(path.join(logs, old)).mtimeMs > 7 * 24 * 3600_000) rmSync(path.join(logs, old), { force: true })
}
const log = path.join(logs, `${worktree}${inName === undefined ? '' : `-${inName}`}-${process.pid}.log`)
writeFileSync(log, '')

const chosen = all ? SLOW_TESTS.flatMap((t) => ['--skip', t]) : args.flatMap((t) => ['--filter', t])
const started = Date.now()
const child = spawn('swift', ['test', '--package-path', folder, ...chosen], {
  env: { ...process.env, CFFIXED_USER_HOME: home },
  stdio: ['ignore', 'pipe', 'pipe'],
})
let output = ''
for (const stream of [child.stdout, child.stderr]) {
  stream.setEncoding('utf8')
  stream.on('data', (chunk: string) => {
    output += chunk
    appendFileSync(log, chunk)
  })
}
const status = await new Promise<number | null>((resolve) => child.on('close', resolve))
const count = testsRun(output)
const lines = output.split('\n').filter((line) => /✘|error:|Fatal error|Test run with/.test(line))
console.log(lines.slice(0, 80).join('\n'))
const took = `${Math.round((Date.now() - started) / 1000)}s`
if (status !== 0) fail(`failed, ${took} — full log ${log}`)
if (count === 0) fail(`no test ran, ${took}: a pattern matches the test's function, never its title — full log ${log}`)
// What was built is what was read only if nobody edited it meanwhile.
if (keyOfFolder(folder) === key) remember(`${count} tests`)
console.log(`kit: passed — ${count} test(s), ${took}. Full log ${log}`)
if (all) console.log('kit: the two slow days-away tests were left to GitHub, which runs them on the pull request. Here: pnpm run kit -- everyActOnDaysAway')
