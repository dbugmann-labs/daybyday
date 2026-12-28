import { spawn, spawnSync } from 'node:child_process'
import { readFileSync } from 'node:fs'
import { describe, expect, it } from 'vitest'
import { claim, contentKey, parseTree, platformLines, SLOW_TESTS, testsRun, unmatched, verdict, type CheckRun } from '../scripts/lib/kit.ts'

// `pnpm run kit` reports code as passed without running it. What must hold is that it never does
// so for other code, or on an answer GitHub has not given.
const check = (name: string, status: string, conclusion: string | null, id = 1, suite = 1): CheckRun => ({ id, name, status, conclusion, check_suite: { id: suite } })
const scope = check('scope', 'completed', 'success')

describe('contentKey', () => {
  const files = [
    { path: 'Package.swift', blob: 'aa' },
    { path: 'Sources/DayByDayKit/Rules.swift', blob: 'bb' },
  ]

  it('is the same for a folder and a commit, in whatever order they list their files', () => {
    const listing = '100644 blob bb\tSources/DayByDayKit/Rules.swift\n100644 blob aa\tPackage.swift\n'
    expect(contentKey(parseTree(listing))).toBe(contentKey(files))
  })

  it('changes with a file\'s content, its name, and its being there', () => {
    const others = [[files[0]!, { path: files[1]!.path, blob: 'cc' }], [files[0]!, { path: 'Sources/Other.swift', blob: 'bb' }], [files[0]!]]
    expect(new Set([files, ...others].map(contentKey)).size).toBe(4)
  })
})

describe('verdict', () => {
  it('tells a success from a skip that `scope` decided', () => {
    expect(verdict([scope, check('swift', 'completed', 'success')]).state).toBe('passed')
    expect(verdict([scope, check('swift', 'completed', 'skipped')]).state).toBe('skipped')
  })

  it('reads one run, and never one run\'s `scope` with another\'s `swift`', () => {
    const cancelled = [check('scope', 'completed', 'cancelled', 1, 1), check('swift', 'completed', 'skipped', 2, 1)]
    expect(verdict([...cancelled, check('scope', 'completed', 'success', 3, 2)]).state).toBe('running')
    expect(verdict([scope, check('swift', 'completed', 'success', 2, 1), check('scope', 'in_progress', null, 3, 2)]).state).toBe('running')
  })

  it('takes no other end for a pass', () => {
    expect(verdict([check('scope', 'completed', 'cancelled'), check('swift', 'completed', 'skipped')]).state).toBe('unknown')
    expect(verdict([scope, check('swift', 'completed', 'cancelled')]).state).toBe('unknown')
    expect(verdict([scope, check('swift', 'completed', 'failure')]).state).toBe('failed')
    expect(verdict([check('swift-mac', 'completed', 'success'), check('verify', 'completed', 'success')]).state).toBe('none')
    expect(verdict([]).state).toBe('none')
  })

  it('waits for a run that has not finished, and reads the newest of two', () => {
    expect(verdict([check('scope', 'in_progress', null)]).state).toBe('running')
    expect(verdict([scope]).state).toBe('running')
    expect(verdict([scope, check('swift', 'queued', null)]).state).toBe('running')
    expect(verdict([scope, check('swift', 'completed', 'success', 1), check('swift', 'completed', 'failure', 2)]).state).toBe('failed')
  })
})

describe('testsRun', () => {
  it('adds up every run in a log, and finds none where a filter matched nothing', () => {
    expect(testsRun('✔ Test run with 2298 tests in 1 suite passed\n✔ Test run with 1 test in 0 suites passed')).toBe(2299)
    expect(testsRun('✔ Test run with 0 tests in 0 suites passed')).toBe(0)
  })
})

it('finds the lines that hang on the platform, and no others', () => {
  const source = (log: string, rest: string): string =>
    `import Foundation\n#if canImport(os)\nimport os\n#if DEBUG\n${log}\n#endif\n#endif\n#if DEBUG\nlet a = 1\n#endif\n${rest}\n`
  expect(platformLines(source('log()', 'x'))).toBe('#if canImport(os)\nimport os\n#if DEBUG\nlog()\n#endif\n#endif')
  expect(platformLines(source('log()', 'x'))).toBe(platformLines(source('log()', 'y')))
  expect(platformLines(source('log()', 'x'))).not.toBe(platformLines(source('other()', 'x')))
  expect(platformLines('let a = 1')).toBe('')
})

it('names the patterns no test answers to', () => {
  const tests = ['DayByDayKitTests.dueOnAnchor()', 'DayByDayKitTests.CopySuite/aCopyIsKept()']
  expect(unmatched(['dueOn', 'CopySuite', 'dueOnAnchro'], tests)).toEqual(['dueOnAnchro'])
})

describe('claim', () => {
  const slots = [
    { slot: 1, worktree: '/a/daybyday', name: 'probe' },
    { slot: 2, worktree: '/b/daybyday', name: 'probe' },
  ]

  it('gives a worktree its own copy back, and never one whose worktree still stands', () => {
    expect(claim(slots, '/b/daybyday', 'probe', () => true).slot).toBe(2)
    expect(claim(slots, '/b/daybyday', 'base', () => true).slot).toBe(3)
  })

  it('hands on the place of a worktree that is gone', () => {
    expect(claim(slots, '/b/daybyday', 'base', (w) => w === '/b/daybyday')).toEqual({ slot: 1, worktree: '/b/daybyday', name: 'base' })
  })
})

it('names the same slow tests as the script GitHub runs', () => {
  const script = readFileSync('scripts/test-kit.sh', 'utf8')
  for (const pattern of SLOW_TESTS) expect(script).toContain(`'${pattern}'`)
})

describe('the hook', () => {
  function turnedBack(command: string): boolean {
    const result = spawnSync(process.execPath, ['scripts/hooks/kit-once.mjs'], { input: JSON.stringify({ tool_input: { command } }), encoding: 'utf8' })
    expect(result.status).toBe(0)
    if (result.stdout === '') return false
    expect(JSON.parse(result.stdout).hookSpecificOutput.permissionDecision).toBe('deny')
    return true
  }

  it.each([
    'swift test',
    'cd src/DayByDayKit && caffeinate -is swift test > $S/all.log 2>&1; echo $?',
    'for k in kit3 kit4; do (cd $k && CFFIXED_USER_HOME=$PWD/home swift test > ../$k.log 2>&1) & done; wait',
    'nice -n 5 swift test --skip-build --skip slow',
    '/usr/bin/time -p swift test -c release',
    'bash scripts/test-kit.sh',
    'mkdir x && git archive HEAD src/DayByDayKit | tar -x -C x',
    'cp -Rc src/DayByDayKit "$S/copy"',
    'cp -R src/DayByDayKit/. $S/x',
    'git archive HEAD | tar -x -C x',
    'git archive HEAD:src/DayByDayKit | tar -x -C x',
    '{ swift test; } 2>&1 | tail',
    'cp -R src/DayByDayKit $S/x > $S/log',
    'timeout 600 swift test',
    'nohup swift test &',
    'caffeinate -t 3600 swift test',
    'swift test --filter DayByDayKitTests',
  ])('turns back %s', (command) => expect(turnedBack(command)).toBe(true))

  it.each([
    'swift test --filter dueOnAnchor',
    'CFFIXED_USER_HOME=$S swift test --package-path src/DayByDayKit --filter "a|b"',
    'swift test list',
    'swift build --build-tests',
    'pnpm run kit -- --all',
    'grep -rn "swift test" docs',
    'git commit -m "docs: say when to run swift test"',
    'cat > notes.md <<\'EOF\'\nRun:\nswift test\nEOF\nwc -l notes.md',
    'git log --oneline # swift test',
    'cp src/DayByDayKit/Package.swift /tmp/x',
    'git archive -o release.zip HEAD',
    'grep -rnE "xcodebuild|scripts/test-kit.sh" docs',
    'git archive HEAD docs | tar -x -C $S',
    'git archive -o $S/docs.tar HEAD docs',
    'rsync -a $S/fixed/ src/DayByDayKit/',
    'cat <<A <<\'EOF-1\'\nswift test\nA\nswift test\nEOF-1',
    'sed -n 1,20p scripts/test-kit.sh',
    'git archive HEAD:docs | tar -x -C $S',
    'cat {scripts/kit.ts,scripts/test-kit.sh}',
    'cp -R $S/fixed/. src/DayByDayKit > $S/log',
    'cat <<\\EOF\nswift test\nEOF',
    "cat <<'END OF'\nswift test\nEND OF",
    'swift test # kit: timing the whole suite before and after',
  ])('lets through %s', (command) => expect(turnedBack(command)).toBe(false))

  it('reads a command that arrives late, or is long', async () => {
    for (const [wait, command] of [[60, 'swift test'], [0, `swift test\n${'echo a line of a long script\n'.repeat(10_000)}`]] as const) {
      const hook = spawn(process.execPath, ['scripts/hooks/kit-once.mjs'])
      let said = ''
      hook.stdout.on('data', (chunk) => (said += chunk))
      await new Promise((resolve) => setTimeout(resolve, wait))
      hook.stdin.end(JSON.stringify({ tool_input: { command } }))
      await new Promise((resolve) => hook.on('close', resolve))
      expect(said).toContain('"deny"')
    }
  })

  it('lets a command run when it cannot read its input', () => {
    const result = spawnSync(process.execPath, ['scripts/hooks/kit-once.mjs'], { input: 'not json', encoding: 'utf8' })
    expect([result.status, result.stdout]).toEqual([0, ''])
  })
})
