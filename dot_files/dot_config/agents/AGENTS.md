## Shell & files

- When using shell commands, prefer `fd` over `find`, `rg` over `grep`, and `jq` for JSON.
- Do not read huge or generated files in full (lockfiles, build artifacts, minified files); search with `rg` or read targeted line ranges instead.

## Command output

- Default to compact output for git, builds, linters, package managers, and test runs (e.g., `git status -s`, `git diff --stat`, `git log --oneline -n 10`).
- If output is large, filter or cap it (`rg`, `head`/`tail`). Only enable verbose output after narrowing to the specific failing target or file.

## Scope & cleanup

- Keep diffs minimal and focused on the requested task; avoid unrelated refactors or formatting changes.
- Clean up temporary files you created once no longer needed; never delete pre-existing files.
