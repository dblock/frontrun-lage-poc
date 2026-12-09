export function add(a, b) {
  return a + b;
}

export function slugify(text) {
  return text.toLowerCase().trim().replace(/[^a-z0-9]+/g, "-");
}

export function clamp(n, min, max) {
  return Math.min(Math.max(n, min), max);
}
