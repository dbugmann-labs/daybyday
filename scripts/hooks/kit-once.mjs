/**
 * Runs before every shell command of a Claude Code session in this repository
 * (`.claude/settings.json`) and turns back three that repeat work: the kit's whole suite run
 * directly, GitHub's test script run here, and a fresh copy of the kit to build in.
 * `pnpm run kit` does each of them for less. `docs/running-the-app.md` § *Testing the kit*.
 *
 * It is a reminder, not a fence. A command with `# kit: <reason>` in it goes through, a script
 * that calls `swift test` itself is not seen, and any trouble in here lets the command run.
 *
 * Plain JavaScript, because it runs under whatever Node the session's shell finds.
 */
import path from 'node:path'
import process from 'node:process'
import { fileURLToPath } from 'node:url'

/** The script without the bodies of its here-documents. */
function withoutHeredocs(script) {
  const kept = []
  const open = []
  for (const line of script.split('\n')) {
    if (open.length > 0) {
      if (line.trim() === open[0]) open.shift()
      continue
    }
    kept.push(line)
    for (const [, , quoted, bare] of line.matchAll(/(?<!<)<<-?\s*(?:(['"])(.+?)\1|\\?([\w.-]+))/g)) open.push(quoted ?? bare)
  }
  return kept.join('\n')
}

// Words that stand before the command they run, with their options and numbers.
const PREFIX = /^(?:(?:\w+=\S*|env|caffeinate|nice|nohup|g?timeout|command|exec|xcrun|!|-[\w-]+|\d+[smh]?)\s+)+/

/** The simple commands in a script, without here-documents, comments or quoted phrases. */
function commands(script) {
  return withoutHeredocs(script)
    .replace(/\\\n/g, ' ')
    .replace(/'[^']*'|"(?:\\.|[^"\\])*"/g, (quoted) => (/[\s|&;(){}`<>]/.test(quoted) ? 'QUOTED' : quoted.slice(1, -1)))
    .replace(/(^|\s)#[^\n]*/g, '$1')
    // Where the output goes is no argument of the command.
    .replace(/(?:\d+|&)?>>?\s*(?:&\d|[^\s;|&()]+)/g, ' ')
    .split(/&&|\|\||[;|&\n()`]|(?<!\S)[{}](?!\S)|(?<![\w./-])(?:do|then|else|if|while|until)(?![\w./-])|(?<![\w.-])(?:\/usr\/bin\/)?time(?![\w./-])/)
    .map((command) => command.trim().replace(PREFIX, ''))
}

const isKit = (word) => /(?:^|[/:])src\/DayByDayKit(?:\/\.?)?$/.test(word)

/** Whether a command makes a copy of the kit somewhere else. */
function copiesKit(command, script) {
  const [program, ...rest] = command.split(/\s+/)
  const words = rest.filter((word) => !word.startsWith('-'))
  if (program === 'cp') return rest.some((word) => /^-\w*[Rra]/.test(word)) && words.slice(0, -1).some(isKit)
  if (program === 'rsync') return words.slice(0, -1).some(isKit)
  if (program !== 'git' || !words.includes('archive')) return false
  // `git archive <commit>` alone is the whole tree, and is a working copy once unpacked.
  // `<commit>:<path>` names a folder of it.
  const [commit = '', ...paths] = words.slice(words.indexOf('archive') + 1)
  if (commit.includes(':')) paths.push(commit.slice(commit.indexOf(':') + 1))
  return /\|\s*tar\b/.test(script) && (paths.length === 0 || paths.some(isKit))
}

function objection(script) {
  if (/#\s*kit:\s*\S/.test(script)) return null
  for (const command of commands(script)) {
    if (/^swift\s+test(?:\s|$)/.test(command)) {
      const some = /\s(?:--filter|--help|-h|list|--list-tests)(?![\w-])/.test(command)
      if (!some || /--filter[\s=]+DayByDayKitTests(?:\s|$)/.test(command)) {
        return 'This runs the kit\'s whole suite. Use `pnpm run kit -- --all`: it skips code that has already passed, reads GitHub\'s answer for a pushed commit, and leaves the two slow tests to GitHub. In a scratch copy: `pnpm run kit -- --in <name> --all`.'
      }
    }
    if (/^(?:bash\s+|sh\s+)?(?:\S*\/)?test-kit\.sh(?:\s|$)/.test(command)) {
      return 'GitHub runs this script on every pull request, slow tests included. Here use `pnpm run kit -- --all`.'
    }
    if (copiesKit(command, script)) {
      return 'A fresh copy of the kit is rebuilt from nothing: a minute, and four of processor time. `pnpm run kit -- --copy <name>` (add `--from <commit>` for another version) prints a folder that keeps its build, so only what changed is compiled. Edit it freely, then `pnpm run kit -- --in <name> <test function>`.'
    }
  }
  return null
}

try {
  // Read as it arrives: a synchronous read throws where the input is late or long.
  let input = ''
  process.stdin.setEncoding('utf8')
  for await (const chunk of process.stdin) input += chunk
  const reason = objection(String(JSON.parse(input).tool_input?.command ?? ''))
  if (reason !== null) {
    const kit = path.join(path.dirname(fileURLToPath(import.meta.url)), '..', 'kit.ts')
    process.stdout.write(
      JSON.stringify({
        hookSpecificOutput: {
          hookEventName: 'PreToolUse',
          permissionDecision: 'deny',
          permissionDecisionReason: `${reason} In a worktree cut before that script existed, \`node ${kit}\` stands for \`pnpm run kit --\`. If you need the command as written, add a comment to it: # kit: <why>.`,
        },
      }),
    )
  }
} catch {
  // Never the reason a command cannot run.
}
