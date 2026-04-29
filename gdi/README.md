# GDI

GDI (git diff independent) lists changed files that do not add new import/include dependencies.
This helps identify files that are likely easier to review, cherry-pick, or merge independently.

## What it checks

- Looks at changed files from `git diff` (unstaged by default, or staged with `--staged`).
- Scans only added lines in each changed file.
- Flags a file as dependent if added lines contain common dependency patterns such as:
  - `import ...`
  - `from ... import ...`
  - `require("...")`
  - `#include ...`
  - language-specific include/use/import variants

If no new dependency pattern is found in added lines, the file is printed as independent.

## Usage

```sh
# Show help
gdi --help

# Check unstaged changes in current directory scope
gdi

# Check staged changes
gdi --staged

# Check unstaged changes for a pathspec
gdi path/to/dir

# Check staged changes for a pathspec
gdi --staged path/to/dir
```

## Requirements

- `zsh`
- `git`
- Run inside a git repository

## Installation

Symlink it into your bin directory:

```sh
ln -s /path/to/this/repo/gdi/gdi ~/bin/gdi
chmod +x ~/bin/gdi
```

## Notes

- The script considers only added lines in diffs (not removed or unchanged lines).
- Output is heuristic-based and may produce false positives/negatives depending on language/style.
