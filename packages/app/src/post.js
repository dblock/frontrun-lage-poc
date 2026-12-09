import { slugify } from "@poc/core";

export const postUrl = (title) => `/posts/${slugify(title)}`;
