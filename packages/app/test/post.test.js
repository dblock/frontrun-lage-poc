import { expect, test } from "vitest";
import { postUrl } from "../src/post.js";

test("postUrl", () => expect(postUrl(" Hi There ")).toBe("/posts/hi-there"));
