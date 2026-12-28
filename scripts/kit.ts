/**
 * Tests the kit on this machine without doing it twice.
 *
 *   pnpm run kit -- <test function>...        the tests you are working on
 *   pnpm run kit -- --all                     everything
 *   pnpm run kit -- --copy <name>             a scratch copy to break or measure; prints its folder
 *   pnpm run kit -- --copy <name> --from <commit>
 *   pnpm run kit -- --copy <name> --reset     the same, over edits made in it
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
 * named in `scripts/lib/kit.ts`. Nothing merges before GitHub has run those too. The two kinds of
 * pass are remembered apart, and one from here never stands in for GitHub's.
 *
 * **GitHub's answer is taken only where it is about this very code.** It tests a pull request
 * merged into `main`, so the kit on `main` must not have moved since the branch was cut, and it
 * tests on Linux, so a change to a file with lines for Apple's platforms alone is tested here.
 */
import { execFileSync, spawn, spawnSync } from 'node:child_process'
import { createHash } from 'node:crypto'
import { appendFileSync, existsSync, mkdirSync, readdirSync, readFileSync, renameSync, rmSync, statSync, writeFileSync } from 'node:fs'
import { homedir } from 'node:os'
import path from 'node:path'

import { repoSlug } from './lib/ci.ts'
import { claim, contentKey, parseTree, SLOW_TESTS, testsRun, unmatched, verdict, type CheckRun, type Slot } from './lib/kit.ts'

const KIT = 'src/DayByDayKit'
const CACHE = path.join(homedir(), 'Library', 'Caches', 'daybyday', 'kit')
// GitHub takes about five minutes. Past this it is stuck, and running here is the better answer.
const WAIT_MINUTES = 15
// How long a push may take to show up as a run, and how far back on `main` to look for one: the
// issue graph's commits start none.
const GRACE_SECONDS = 90
const MAIN_COMMITS = 10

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
const reset = flag('--reset')
const copyName = option('--copy')
const from = option('--from')
const inName = option('--in')
const unknown = args.find((a) => a.startsWith('-'))
if (unknown !== undefined) fail(`no option ${unknown}; see the head of scripts/kit.ts`)
if ((from !== undefined || reset) && copyName === undefined) fail('--from and --reset go with --copy')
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
    return existsSync(owner) ? [{ slot: Number(entry), ...(JSON.parse(readFileSync(owner, 'utf8')) as Omit<Slot, 'slot'>) }] : []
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
      const held = statSync(lock, { throwIfNoEntry: false })
      if (held && Date.now() - held.mtimeMs > 60_000) rmSync(lock, { recursive: true, force: true })
      if (tries > 700) fail(`${lock} is held; delete it if nothing else is running`)
      Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, 100)
    }
  }
  try {
    const slot = claim(slots(), root, name, existsSync)
    const place = path.join(SLOTS, String(slot.slot))
    mkdirSync(place, { recursive: true })
    const owner = path.join(place, 'owner.json')
    // Taken over from a worktree that is gone, edits and all.
    if (!slots().some((s) => s.slot === slot.slot && s.worktree === root && s.name === name)) rmSync(path.join(place, 'made'), { force: true })
    writeFileSync(owner, JSON.stringify({ worktree: root, name }))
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
  // What the copy held when it was made. Anything else in it now is somebody's edit.
  const made = path.join(path.dirname(folder), 'made')
  if (!reset && existsSync(made) && readFileSync(made, 'utf8') !== keyOfFolder(folder)) {
    fail(`copy "${copyName}" has been edited since it was made. If the edits are yours, add --reset; if not, take another name.`)
  }
  const changed = sync(files, folder)
  writeFileSync(made, keyOfFolder(folder))
  console.error(`kit: copy "${copyName}" holds ${from ?? 'this worktree'}, ${changed} file(s) changed${built ? '' : '; its first build takes about a minute'}`)
  console.log(folder)
  process.exit(0)
}

// --- what has already passed

let folder = path.join(root, KIT)
if (inName !== undefined) {
  const own = slots().find((s) => s.worktree === root && s.name === inName)
  if (!own) fail(`no copy "${inName}" of this worktree; make it with: pnpm run kit -- --copy ${inName}`)
  folder = folderOf(own)
}
const key = keyOfFolder(folder)
const toolchain = execFileSync('swift', ['--version'], { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] })
type Kind = 'github' | 'here'

function memoryOf(kind: Kind): string {
  const selection = kind === 'github' ? 'everything, on GitHub' : all ? 'all but the slow ones' : `only ${JSON.stringify([...args].sort())}`
  return path.join(CACHE, 'passed', createHash('sha256').update(`${key}\n${selection}\n${toolchain}`).digest('hex').slice(0, 40))
}

function remember(kind: Kind, what: string): void {
  const memory = memoryOf(kind)
  mkdirSync(path.dirname(memory), { recursive: true })
  const fresh = `${memory}.${process.pid}`
  writeFileSync(fresh, `${what}, ${new Date().toLocaleString('en-GB')}, from ${worktree}\n`)
  renameSync(fresh, memory)
}

const SLOW_NOTE = 'kit: the two slow days-away tests were left to GitHub, which runs them on the pull request. Here: pnpm run kit -- everyActOnDaysAway'

function leaveIfRemembered(kind: Kind): void {
  if (again || !existsSync(memoryOf(kind))) return
  console.log(`kit: this exact code has already passed — ${readFileSync(memoryOf(kind), 'utf8').trim()}. Nothing run; --again runs it.`)
  if (all && kind === 'here') console.log(SLOW_NOTE)
  process.exit(0)
}
leaveIfRemembered(all ? 'github' : 'here')

// --- GitHub's answer, for the whole suite

function checksOn(sha: string): CheckRun[] {
  const answer = gh(['api', `repos/${repoSlug()}/commits/${sha}/check-runs?per_page=100`, '--jq', '.check_runs'])
  return answer === null ? [] : (JSON.parse(answer) as CheckRun[])
}

const sleep = (seconds: number): Promise<void> => new Promise((resolve) => setTimeout(resolve, seconds * 1000))

/** The files that differ from `main`'s and hold lines only an Apple platform compiles. */
function applesOwn(): string[] {
  return git(['diff', '--name-only', 'origin/main', 'HEAD', '--', KIT])
    .split('\n')
    .filter((file) => file !== '' && existsSync(file) && /^\s*#(?:else)?if .*(?:canImport|os)\(/m.test(readFileSync(file, 'utf8')))
}

/** Exits where GitHub has an answer about this very code; returns where it has none. */
async function askGitHub(sha: string, name: string, fresh: boolean): Promise<void> {
  const label = `${name} (${sha.slice(0, 7)})`
  const asked = Date.now()
  let answer = verdict(checksOn(sha))
  if (answer.state === 'running' || (answer.state === 'none' && fresh)) console.log(`kit: waiting for GitHub to test ${label}`)
  while (
    (answer.state === 'running' && Date.now() - asked < WAIT_MINUTES * 60_000) ||
    (answer.state === 'none' && fresh && Date.now() - asked < GRACE_SECONDS * 1000)
  ) {
    await sleep(15)
    answer = verdict(checksOn(sha))
  }
  const logOf = (run: CheckRun): string =>
    gh(['api', '--allow-escape-sequences', `repos/${repoSlug()}/actions/jobs/${run.id}/logs`]) ?? ''
  if (answer.state === 'failed') {
    console.log(logOf(answer.run).split('\n').filter((line) => /✘|error:/.test(line)).slice(0, 60).join('\n'))
    fail(`failed on GitHub for ${label}. Run the tests above here by name.`)
  }
  // On a pull request a skip can also mean "the same kit as `main`'s", and then `main` is asked.
  if (answer.state === 'passed' || (answer.state === 'skipped' && (name === 'main' || key !== keyOfCommit('origin/main')))) {
    const count = answer.state === 'passed' ? testsRun(logOf(answer.run)) : 0
    const what = `GitHub ran ${count > 0 ? `all ${count} tests` : 'every test of this kit'} on Linux, for ${label}`
    remember('github', what)
    console.log(`kit: passed — ${what}. Nothing run here.`)
    process.exit(0)
  }
}

if (all && !again) {
  // Another branch may have merged since this clone last looked.
  gitOr(['fetch', '--quiet', 'origin', 'main'])
  const base = gitOr(['merge-base', 'HEAD', 'origin/main'])
  const head = git(['rev-parse', 'HEAD']).trim()
  if (base !== null && base !== head && keyOfCommit('HEAD') === key) {
    const pushed = (gitOr(['branch', '--remotes', '--contains', 'HEAD']) ?? '') !== ''
    const own = applesOwn()
    if (!pushed) console.log('kit: this commit is not pushed, so GitHub has not seen it')
    else if (keyOfCommit(base) !== keyOfCommit('origin/main')) console.log('kit: the kit on main has moved, and GitHub tests this branch merged with it, so its answer is not about this code')
    else if (own.length > 0) console.log(`kit: ${own.map((f) => path.basename(f)).join(', ')} changed and holds lines only a Mac compiles, which GitHub's Linux run does not cover`)
    else await askGitHub(head, 'this commit', true)
  }
  for (const sha of git(['rev-list', `--max-count=${MAIN_COMMITS}`, 'origin/main']).trim().split('\n')) {
    if (keyOfCommit(sha) !== key) break
    await askGitHub(sha, 'main', false)
  }
  leaveIfRemembered('here')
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
if (args.length > 1) {
  const listed = execFileSync('swift', ['test', 'list', '--skip-build', '--package-path', folder], { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] })
  const missing = unmatched(args, listed.split('\n').filter((line) => line !== ''))
  if (missing.length > 0) fail(`no test answers to ${missing.join(' or ')}; the ${count} that ran passed — full log ${log}`)
}
// What was built is what was read only if nobody edited it meanwhile.
if (keyOfFolder(folder) !== key) fail(`${count} test(s) passed, but the code was edited while they ran; run it again`)
remember('here', `${count} test(s) on this Mac`)
console.log(`kit: passed — ${count} test(s), ${took}. Full log ${log}`)
if (all) console.log(SLOW_NOTE)
