import { clamp } from "@poc/core";

export const slide = (value) => clamp(value, 0, 100);
