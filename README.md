# qq.sh

A minimal shell wrapper around an LLM CLI for quick questions.

## Installation

Add an alias to your shell config (e.g., `~/.bashrc`, `~/.zshrc`):

```bash
alias ??='/path/to/qq.sh'
```

Then reload your shell:

```bash
source ~/.bashrc  # or ~/.zshrc
```

## Configuration

The LLM command is configurable via the `LLM_CMD` variable at the top of `qq.sh`:

```bash
LLM_CMD="claude -p"  # default
```

Change this to use a different LLM CLI (e.g., `openai`, `ollama`, etc.).

## Usage

### Direct prompt

```bash
?? "explain this code"
```

### Pipe content

```bash
cat file.txt | ??
```

### Pipe with additional query

```bash
git diff | ?? "analyse this for bugs"
```

## Requirements

- A compatible LLM CLI installed and configured
- No other dependencies
