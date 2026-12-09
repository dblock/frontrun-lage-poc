import { expect, test } from "vitest";
import { add, clamp, slugify } from "../src/index.js";

test("add", () => expect(add(1, 2)).toBe(3));
test("slugify", () => expect(slugify(" Hello World ")).toBe("hello-world"));
test("clamp", () => expect(clamp(5, 0, 3)).toBe(3));
