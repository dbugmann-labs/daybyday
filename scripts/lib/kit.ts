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

export type CheckRun = { id: number; name: string; status: string; conclusion: string | null; started_at: string | null }
export type Verdict = { state: 'passed' | 'failed'; run: CheckRun } | { state: 'running' | 'unknown' }

/**
 * What GitHub says about the kit's tests on one commit. Its `swift` job is skipped where the same
 * kit has passed before, and that is a pass only if `scope`, the job that decides it, succeeded:
 * a run cancelled by hand can leave `swift` skipped as well.
 */
export function verdict(checks: readonly CheckRun[]): Verdict {
  const newest = (name: string): CheckRun | undefined =>
    checks.filter((c) => c.name === name).sort((a, b) => b.id - a.id)[0]
  const swift = newest('swift')
  const scope = newest('scope')
  if (!swift) return { state: scope && scope.status !== 'completed' ? 'running' : 'unknown' }
  if (swift.status !== 'completed') return { state: 'running' }
  if (swift.conclusion === 'success') return { state: 'passed', run: swift }
  if (swift.conclusion === 'skipped' && scope?.conclusion === 'success') return { state: 'passed', run: swift }
  if (swift.conclusion === 'failure') return { state: 'failed', run: swift }
  return { state: 'unknown' }
}

/** How many tests a log says ran, over every run in it. */
export function testsRun(log: string): number {
  return [...log.matchAll(/Test run with (\d+) tests? /g)].reduce((sum, match) => sum + Number(match[1]), 0)
}

export type Slot = { slot: number; worktree: string; name: string }

/**
 * The slot a worktree's copy of this name lives in. A copy keeps its place, and a place whose
 * worktree is gone goes to the next one that asks: SwiftPM rebuilds everything in a folder it has
 * not seen, and only what changed in one it has. A place whose worktree still stands is never taken.
 */
export function claim(slots: readonly Slot[], worktree: string, name: string, standing: ReadonlySet<string>): Slot {
  const own = slots.find((s) => s.worktree === worktree && s.name === name)
  if (own) return own
  const left = slots.find((s) => !standing.has(s.worktree))
  if (left) return { slot: left.slot, worktree, name }
  const taken = new Set(slots.map((s) => s.slot))
  let slot = 1
  while (taken.has(slot)) slot++
  return { slot, worktree, name }
}
