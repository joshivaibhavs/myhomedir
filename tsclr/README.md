# TSCLR

This script helps you clean up the `.js` and `.d.ts` files generated after you run `tsc`. It checks if a `.ts` file with the same name exists and only then removes the corresponding `.js` and `.d.ts` files.
This is helpful if you have gitignored all `.js` and `.d.ts` files (except for a few project specific config or type extension files) and can't easily clean up the generated files.

### Usage:

Add this file to a suitable executables location (such as `~/bin`) and allow execution (`chmod +x`)

Then you can run the command `tsclr` in the same directory where your `tsconfig.json` files resides.
