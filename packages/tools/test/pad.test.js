import { expect, test } from "vitest";
import { pad } from "../src/pad.js";

test("pad", () => expect(pad("ab", 4)).toBe("ab  "));
