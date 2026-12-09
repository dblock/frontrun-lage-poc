import { add } from "@poc/core";

export const total = (prices) => prices.reduce(add, 0);
