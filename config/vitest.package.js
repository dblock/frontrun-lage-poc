import path from "node:path";
import { fileURLToPath } from "node:url";
import { defineConfig } from "vitest/config";
import frontrun from "frontrun/vitest";

const repo = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");

/**
 * Vitest config for one workspace package whose frontrun root is the repo root, so coverage and changes
 * cover sibling packages too.
 * @param {string} packageDir Absolute path to the package.
 */
export default function packageConfig(packageDir) {
  const name = path.basename(packageDir);
  return defineConfig({
    root: repo,
    plugins: [frontrun()],
    test: { include: [`packages/${name}/test/**/*.test.js`] },
  });
}
