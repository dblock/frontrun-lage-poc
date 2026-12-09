module.exports = {
  // A test depends on its dependencies' tests, so a change in core reruns the packages that use it.
  pipeline: { test: ["^test"] },
  // A partial run with FRONTRUN_ONLY must not be cached as a full run, so it gets its own cache key.
  cacheOptions: { cacheKey: process.env.FRONTRUN_ONLY || "all" },
};
