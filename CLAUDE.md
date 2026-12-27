# CLAUDE.md

@AGENTS.md

## Claude Code specifics

`AGENTS.md` above is canonical and tool-agnostic. This section covers only what is particular
to running it in Claude Code.

- **Agents.** The model-routing table in `AGENTS.md` is implemented by `.claude/agents/`.
  Route by opening the matching agent, not by choosing a model ad hoc.
- **The conductor.** `/atlas` is this repo's own command, hand-written in
  `.claude/commands/atlas.md`. It is the session talking to you. No subagent can run it — see
  `AGENTS.md` § *The conductor* and `docs/adr/1002-*`.
- **If the plugin's skills go missing**, follow `docs/process.md` §10 § *If the plugin's skills go
  missing*. Enabling is not installing, and a flagged skill is never the canary.
- **Skills this repo owns.** `grill` is the only one, and it belongs to the conductor (ADR-1009,
  ADR-1006). `docs/process.md` §10 has the checks for what is reachable.
- **OpenSpec commands.** `/opsx:*` are generated into `.claude/commands/opsx/` by
  `openspec update` — do not hand-edit them. **Before running `openspec update` anywhere**, check
  that `openspec config get delivery` prints `commands`; if not, it re-creates duplicate skills.
  `docs/process.md` §10 § *OpenSpec's second surface* has the fix and the reason.
- **Scratch.** `CLAUDE.local.md` and `.claude/settings.local.json` are gitignored. Anything
  another agent must know goes in a tracked file, never in local settings.
- **Rule 6 applies here.** Editing this file, `.claude/settings.json`, or the plugin set is
  work for the session talking to the human. Do not delegate it to a subagent.
