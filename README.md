# Frontrun and Lage POC

A small npm workspace that tries [frontrun](https://github.com/dblock/frontrun-js) inside [lage](https://github.com/microsoft/lage) to see whether lage can pick the packages and frontrun can pick the tests within them.

## Layout

- `packages/core` has `add`, `slugify`, and `clamp`.
- `packages/app` depends on core. Its tests cover `add` and `slugify` through core, and one test covers nothing in core.
- `packages/ui` depends on core. Its tests cover `clamp` through core, and one test covers nothing in core.
- `lage.config.cjs` runs each package's `test` script.
- `config/vitest.package.js` is the Vitest configuration every package shares.

## Usage

```sh
npm install
./demo.sh
```

The demo records coverage with a full run, changes one line in core, and prints what each package selects with `FRONTRUN_ONLY=likely`.

## Findings

Frontrun 0.1.0 works per project, and a plain workspace setup does not see across packages:

- It records coverage only for files under the project root, and it drops `node_modules`. A workspace dependency resolves to a sibling package outside the root, so a test in `app` is never recorded as covering `core`.
- It diffs with `git diff --relative` from the project root, so an edit in `core` is invisible to `app`.

Setting each package's Vitest `root` to the repository root fixes both, and each package keeps its own data in `packages/<name>/.frontrun`. With that:

- Changing `add` in core selects only `cart.test.js` in app, which fails first, instead of all three files.
- Changing `clamp` in core selects only `slider.test.js` in ui.

What does not work well yet:

- When a changed line is not covered by any test in a package, frontrun runs every test in that package. Changing `add` therefore runs all of ui, because ui's coverage never touches `add`. That is a safe choice, but it removes the savings in sibling packages. Sharing one coverage map across packages, or a way to say that a package's tests cannot run a line, would fix it.
- Lage's own cache only skips a package whose inputs are unchanged. It does not know about frontrun's data, so keep `.frontrun` out of lage's input and output globs.
- Frontrun records coverage only on a full passing run with a clean working tree.

## License

[MIT](LICENSE)
