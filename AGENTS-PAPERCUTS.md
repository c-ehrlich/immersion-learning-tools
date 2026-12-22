# Agent papercuts

Friction that slowed an agent down in any immersion-learning-tools repo: setup, local dev,
builds, tests, tooling, or docs that were wrong or missing. The point is to fix the cause
later, so write each entry for whoever will make that fix.

## How to add an entry

- First search this file for the same problem. If it is already here, add an indented
  `- YYYY-MM-DD: ...` line under that entry instead of starting a new one.
- Otherwise append a new entry at the end of the file: one top-level bullet that starts
  with the date and the repo, for example `- 2026-12-22 [freegaku] ...`. Use `[home]` for
  this repo and `[all]` for problems shared by several. Indent wrapped lines by two spaces
  so the whole entry stays one block.
- Say what you were doing, the command or step that failed, the error and its impact, any
  workaround you used, and what should change. Mark guesses about the cause as guesses.
- Keep tokens, passwords, cookies, personal data, and raw environment dumps out of this file.
- Whoever fixes a papercut deletes its entry in the same commit as the fix.

## Why it is written this way

`.gitattributes` gives this file git's `union` merge driver: when two branches change it
in the same place, git keeps both sides' lines instead of reporting a conflict. That works
because entries are only ever added. Don't reword or reorder other entries, because a
union merge of two edits to the same lines keeps both versions. After merging or rebasing
a branch that deleted an entry, check that the entry is really gone.

## Entries
