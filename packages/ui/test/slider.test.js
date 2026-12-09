import { expect, test } from "vitest";
import { slide } from "../src/slider.js";

test("slide", () => expect(slide(150)).toBe(100));
