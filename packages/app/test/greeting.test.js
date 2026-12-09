import { expect, test } from "vitest";
import { greeting } from "../src/greeting.js";

test("greeting", () => expect(greeting("Ann")).toBe("Hello, Ann!"));
