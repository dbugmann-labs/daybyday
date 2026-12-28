/**
 * What `pnpm run kit` decides without running anything: which code this is, whether it has
 * already passed, and which scratch copy a worktree may have.
 */
import { createHash } from 'node:crypto'

/**
 * The two days-away property tests. Each holds a core for more than a minute, where the other
 * 2,300 tests take ten seconds together, so a whole run on this machine leaves them to GitHub.
 * `scripts/test-kit.sh`, which GitHub runs, never leaves anything out.
 */
export const SLOW_TESTS = ['everyActOnDaysAway.*DaysMovingForward', 'everyActOnDaysAway.*DaysInAnyOrder']

/** One key for one state of the package, the same whether it is read from a folder or a commit. */
export function contentKey(files: readonly { path: string; blob: string }[]): string {
  const lines = files.map(({ path, blob }) => `${blob} ${path}`).sort()
  return createHash('sha256').update(lines.join('\n')).digest('hex').slice(0, 40)
}

/** `git ls-tree -r <ref>:src/DayByDayKit`, as files. */
export function parseTree(listing: string): { path: string; blob: string }[] {
  return listing
    .split('\n')
    .map((line) => /^\d+ blob ([0-9a-f]+)\t(.+)$/.exec(line))
    .filter((match) => match !== null)
    .map((match) => ({ blob: match[1]!, path: match[2]! }))
}

export type CheckRun = { id: number; name: string; status: string; conclusion: string | null; check_suite: { id: number } }
export type Verdict = { state: 'passed' | 'skipped' | 'failed'; run: CheckRun } | { state: 'running' | 'unknown' | 'none' }

/**
 * What GitHub says about the kit's tests on one commit, read from its newest CI run alone. `none`
 * is a commit CI has not run on. A skipped `swift` counts only if `scope`, the job that decides
 * it, succeeded: a run cancelled by hand can leave `swift` skipped as well.
 */
export function verdict(checks: readonly CheckRun[]): Verdict {
  const ci = checks.filter((c) => c.name === 'scope' || c.name === 'swift')
  if (ci.length === 0) return { state: 'none' }
  const latest = Math.max(...ci.map((c) => c.check_suite.id))
  const newest = (name: string): CheckRun | undefined =>
    ci.filter((c) => c.name === name && c.check_suite.id === latest).sort((a, b) => b.id - a.id)[0]
  const swift = newest('swift')
  const scope = newest('scope')
  // `swift` appears some seconds after `scope` has let it through.
  if (!swift) return { state: scope?.status !== 'completed' || scope.conclusion === 'success' ? 'running' : 'unknown' }
  if (swift.status !== 'completed') return { state: 'running' }
  if (swift.conclusion === 'success') return { state: 'passed', run: swift }
  if (swift.conclusion === 'skipped' && scope?.conclusion === 'success') return { state: 'skipped', run: swift }
  if (swift.conclusion === 'failure') return { state: 'failed', run: swift }
  return { state: 'unknown' }
}

/** How many tests a log says ran, over every run in it. */
export function testsRun(log: string): number {
  return [...log.matchAll(/Test run with (\d+) tests? /g)].reduce((sum, match) => sum + Number(match[1]), 0)
}

/** The lines of a Swift file that hang on the platform, `#if` to `#endif`, or none. */
export function platformLines(source: string): string {
  const kept: string[] = []
  // One entry for each open `#if`: whether it, or one around it, asks for the platform.
  const open: boolean[] = []
  for (const line of source.split('\n')) {
    const directive = /^\s*#(if|elseif|endif)\b(.*)/.exec(line)
    if (directive?.[1] === 'if') open.push((open.at(-1) ?? false) || /\b(?:canImport|os|targetEnvironment)\(/.test(directive[2]!))
    if (open.at(-1)) kept.push(line)
    if (directive?.[1] === 'endif') open.pop()
  }
  return kept.join('\n')
}

/** The patterns no test answers to, given `swift test list`'s lines. */
export function unmatched(patterns: readonly string[], tests: readonly string[]): string[] {
  return patterns.filter((pattern) => !tests.some((test) => new RegExp(pattern).test(test)))
}

/** `worktree` is the folder's whole path: two clones may each have a worktree of one name. */
export type Slot = { slot: number; worktree: string; name: string }

/**
 * The slot a worktree's copy of this name lives in. A copy keeps its place, and a place whose
 * worktree is gone goes to the next one that asks: SwiftPM rebuilds everything in a folder it has
 * not seen, and only what changed in one it has. A place whose worktree still stands is never taken.
 */
export function claim(slots: readonly Slot[], worktree: string, name: string, stands: (worktree: string) => boolean): Slot {
  const own = slots.find((s) => s.worktree === worktree && s.name === name)
  if (own) return own
  const left = slots.find((s) => !stands(s.worktree))
  if (left) return { slot: left.slot, worktree, name }
  const taken = new Set(slots.map((s) => s.slot))
  let slot = 1
  while (taken.has(slot)) slot++
  return { slot, worktree, name }
}
