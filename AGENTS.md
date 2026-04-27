# AGENTS.md

## Repo structure

Single file: `qq.sh` — a shell wrapper around an LLM CLI. The command is configurable via the `LLM_CMD` variable at the top of the script (default: `"claude -p"`). No dependencies, no tests.

## Usage modes

- `?? 'prompt'` → direct prompt via `$LLM_CMD "$*"`
- `cat file \| ??` → pipes stdin as the prompt
- `git diff \| ?? analyse this for bugs` → combines piped content with appended query

## Key detail

The script uses `[ -t 0 ]` to detect whether stdin is a TTY (no pipe) vs piped input. This branch separation is intentional — it avoids hanging when called as bare `??`. Do not merge branches without adding a guard for the no-args + TTY case.

## Shell alias

Add to your shell config:
```bash
alias ??='qq'   # if qq.sh is in PATH
# or
alias ??='/full/path/to/qq.sh'
```
