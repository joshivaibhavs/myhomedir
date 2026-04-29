# myhomedir

### Useful scripts I developed over the years

## Scripts

- `tsclr`: Clean up TypeScript emitted files (`.js`, `.d.ts`) after `tsc`.
- `gdi`: List changed files that do not add new import/include dependencies.

## Installation

Create symlinks to your bin directory, for example:

```sh
ln -s /path/to/this/repo/tsclr/tsclr ~/bin/tsclr
ln -s /path/to/this/repo/gdi/gdi ~/bin/gdi
```

## Quick usage

```sh
# From a TypeScript project root (where tsconfig.json exists)
tsclr

# From inside a git repository
gdi
gdi --staged
gdi src/
```

See the script-specific docs in `tsclr/README.md` and `gdi/README.md`.
