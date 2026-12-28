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
import { readFileSync } from 'node:fs'
import process from 'node:process'

/** The simple commands in a script, without here-documents, quoted text or comments. */
function commands(script) {
  return script
    .replace(/<<-?\s*(['"]?)(\w+)\1([^\n]*)\n[\s\S]*?\n\s*\2(?=\n|$)/g, ' $3\n')
    .replace(/\\\n/g, ' ')
    .replace(/'[^']*'|"(?:\\.|[^"\\])*"/g, (quoted) => (/\s/.test(quoted) ? 'QUOTED' : quoted.slice(1, -1)))
    .replace(/(^|\s)#[^\n]*/g, '$1')
    .split(/&&|\|\||[;|&\n(){}`]|\b(?:do|then|else|if|while|until|time)\b/)
    .map((command) =>
      command
        .trim()
        .replace(/^(?:(?:\w+=\S*|env|caffeinate|nice|command|exec|!|\/usr\/bin\/time|-n\s+\d+|-\w+)\s+)+/, ''),
    )
}

function objection(script) {
  if (/#\s*kit:\s*\S/.test(script)) return null
  for (const command of commands(script)) {
    if (/^(?:xcrun\s+)?swift\s+test\b/.test(command) && !/\s(?:--filter|--help|-h|list|--list-tests)\b/.test(command)) {
      return 'This runs the kit\'s whole suite. Use `pnpm run kit -- --all`: it skips code that has already passed, reads GitHub\'s answer for a pushed commit, and leaves the two slow tests to GitHub. In a scratch copy: `pnpm run kit -- --in <name> --all`.'
    }
    if (/^(?:bash\s+|sh\s+)?(?:\S*\/)?test-kit\.sh\b/.test(command)) {
      return 'GitHub runs this script on every pull request, slow tests included. Here use `pnpm run kit -- --all`.'
    }
    const archives = /^git\s+(?:-C\s+\S+\s+)?archive\b/.test(command) && /\btar\b/.test(script)
    const copies = /^(?:cp\s+-\w*[Rra]\w*|rsync)\s.*src\/DayByDayKit\/?(?:\s|$)/.test(command)
    if (archives || copies) {
      return 'A fresh copy of the kit is rebuilt from nothing: a minute, and four of processor time. `pnpm run kit -- --copy <name>` (add `--from <commit>` for another version) prints a folder that keeps its build, so only what changed is compiled. Edit it freely, then `pnpm run kit -- --in <name> <test function>`.'
    }
  }
  return null
}

try {
  const { tool_input: input } = JSON.parse(readFileSync(0, 'utf8'))
  const reason = objection(String(input?.command ?? ''))
  if (reason !== null) {
    process.stdout.write(
      JSON.stringify({
        hookSpecificOutput: {
          hookEventName: 'PreToolUse',
          permissionDecision: 'deny',
          permissionDecisionReason: `${reason} If you need it as written, add a comment to the command: # kit: <why>.`,
        },
      }),
    )
  }
} catch {
  // Never the reason a command cannot run.
}
