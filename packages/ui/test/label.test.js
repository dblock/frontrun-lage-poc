import { expect, test } from "vitest";
import { label } from "../src/label.js";

test("label", () => expect(label("ok")).toBe("OK"));
