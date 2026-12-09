# Frontrun and Lage POC

A small npm workspace that tries [frontrun](https://github.com/dblock/frontrun-js) inside [lage](https://github.com/microsoft/lage). Lage decides which packages run and skips the ones it has already tested. Frontrun decides which tests run, and first, inside the packages that remain.

![A terminal showing lage skipping every package, then a change in core that reruns app and ui, where frontrun picks the one failing test file in app.](demo/demo.gif)

## Layout

- `packages/core` has `add`, `slugify`, and `clamp`.
- `packages/app` depends on core. Its tests cover `add` and `slugify` through core, and one test covers nothing in core.
- `packages/ui` depends on core. Its tests cover `clamp` through core, and one test covers nothing in core.
- `packages/tools` depends on nothing, so a change in core never reaches it.
- `lage.config.cjs` runs each package's `test` script after its dependencies' tests.
- `config/vitest.package.js` is the Vitest configuration every package shares.

## Usage

```sh
npm install
npx lage test
```

The demo is `demo/demo.tape`, recorded with [VHS](https://github.com/charmbracelet/vhs) by running `vhs demo/demo.tape` from the repository root on a clean checkout. To see what each package selects, run `./demo.sh`.

## The Demo

1. A full run tests all four packages, and frontrun records which lines each test runs.
2. A second run skips all four, because nothing changed. Lage keys its cache on each package's files and its dependencies' tests.
3. The demo drops a `.trim()` in core's `slugify`. Core's own test is too weak to notice, as can happen in a real library, so core passes and its dependents run.
4. With `--since HEAD`, lage leaves out `tools`. Frontrun runs 1 of 1 files in core, and 1 of 3 files in app, and that file fails first. Ui does not cover the change, so frontrun runs all of its tests.
5. Undoing the change restores every result from lage's cache, so nothing runs.

## Findings

Frontrun 0.1.0 works per project, and a plain workspace setup does not see across packages:

- It records coverage only for files under the project root, and it drops `node_modules`. A workspace dependency resolves to a sibling package outside the root, so a test in `app` is never recorded as covering `core`.
- It diffs with `git diff --relative` from the project root, so an edit in `core` is invisible to `app`.

Setting each package's Vitest `root` to the repository root fixes both, and each package keeps its own data in `packages/<name>/.frontrun`.

Lage needs two settings to stay correct with it:

- `pipeline: { test: ["^test"] }` makes a package's tests depend on its dependencies' tests. With an empty pipeline, lage's cache key ignores sibling packages, so after a change in core it skipped app and ui from its cache.
- `cacheKey` includes `FRONTRUN_ONLY`. A selective run is a partial run, and without a separate key lage would cache it as if it were a full pass.

What does not work well yet:

- When a changed line is not covered by any test in a package, frontrun runs every test in that package. Changing `add` therefore runs all of ui, because ui's coverage never touches `add`. That is a safe choice, but it removes the savings in sibling packages. Sharing one coverage map across packages, or a way to say that a package's tests cannot run a line, would fix it.
- With `^test`, a failing core stops its dependents from running, so a change that breaks core's own tests never reaches app.
- Frontrun records coverage only on a full passing run with a clean working tree.
- The packages are plain JavaScript with no build step. Tests that import built output would need source maps for frontrun to map lines back.

## License

[MIT](LICENSE)
