# Tool & Shell Execution Rules

## Bash
- **Use --sandbox with sed** Whenever you need to use the `sed` command, you MUST explicitly include the `--sandbox` flag (e.g., `sed --sandbox -n '...'`).
- **Keep commands atomic:** Run one simple command per Bash tool call. Never chain commands with `&&`, `||`, `;`, or pipes (`|`).
- **Avoid subshells and substitutions:** Never use `$(...)`, backticks `` `...` ``, process substitution `<(...)`, or nested parentheses `(...)`.
- **Avoid inline control flow:** Do not write multi-line scripts, `for`/`while` loops, or `if` statements directly in the Bash tool. If complex logic is needed, write a temporary script file using the `Write` tool and execute it directly.
- **Use built-in tools over shell equivalents:** Prefer `Read`, `Write`, `Edit`, `Glob`, and `Grep` instead of `cat`, `echo >`, `heredocs` (`<<EOF`), `sed`, `awk`, `find`, or `grep` in Bash.

## gh
- **Be explicit with the HTTP verbs** whenever you are using the `gh api` subcommand. ie. for get requests use `gh api -X GET`

# Agent Memory

- **Memory files must be Markdown.** In any memory directory (`~/.claude/agent-memory/<agent>/`, `.claude/agent-memory/<agent>/`, `~/.claude/projects/<project>/memory/`), only create or edit files ending in `.md`. Never write `.json`, `.txt`, `.yaml`, or any other extension there.
- **Why:** everything under `~/.claude/` is a protected path. Only Markdown  files in memory directories are exempt, so any other write triggers a permission prompt that allow rules and hooks can't skip, and an unattended or background run stalls until someone approves it.
- **Structured data goes in a fenced block.** Keep state such as JSON in a `.md` file (for example `state.md`): a one-line heading, then a single fenced  code block tagged `json`. To update it, read the whole file, change the data, and write it back as valid JSON inside the same fence.
- **No scratch files under `~/.claude/`.** Put temporary files (notification bodies, intermediate output) in `$TMPDIR`, or in a `.md` file in your memory directory if you need to keep them. Never put them anywhere else under `~/.claude/`.
- **Migrate legacy files.** If your memory directory contains a non-Markdown file (for example an old `state.json`), move its content into the `.md` equivalent and stop using the old file. Ask before deleting it.
