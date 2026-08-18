const changed = (process.env.CHANGED_FILES || "").split("\n").filter(Boolean);
const shouldRun = changed.some((f) => f.startsWith("services/api/src/"));
process.exit(shouldRun ? 0 : 1);
