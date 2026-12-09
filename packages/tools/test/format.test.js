import { expect, test } from "vitest";
import { money } from "../src/format.js";

test("money", () => expect(money(1234)).toBe("$12.34"));
