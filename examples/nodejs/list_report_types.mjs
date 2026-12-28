// List Report Types – Node.js example (Node 18+, ES module)
// Usage: node list_report_types.mjs

const response = await fetch("https://api.makerhook.com/v1/report-types");
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
