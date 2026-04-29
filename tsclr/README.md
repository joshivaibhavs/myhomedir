# TSCLR

This script helps you clean up the `.js` and `.d.ts` files generated after you run `tsc`. It checks if a `.ts` file with the same name exists and only then removes the corresponding `.js` and `.d.ts` files.
This is helpful if you have gitignored all `.js` and `.d.ts` files (except for a few project specific config or type extension files) and can't easily clean up the generated files.

## Prerequisites

- `zsh`
- `node` (used to read `tsconfig.json`)

## Behavior

- If `compilerOptions.outDir` is set in `tsconfig.json`, the script removes the entire outDir directory.
- If `outDir` is not set, the script removes emitted files in-place:
	- removes `.js` only when a same-path `.ts` file exists
	- removes `.d.ts` only when a same-path `.ts` file exists
- `node_modules` is skipped during in-place cleanup.

## Usage

Add this file to a suitable executable location (such as `~/bin`) and allow execution:

```sh
chmod +x ~/bin/tsclr
```

Run `tsclr` from the same directory where your `tsconfig.json` resides:

```sh
tsclr
```
