// List the Newest Reports of a Sector – Node.js example (Node 18+, ES module)
// Usage: node sector_reports.mjs

const params = new URLSearchParams({
  "sector": "numerique-telecoms",
  "sort": "newest",
  "per_page": "10",
});
const response = await fetch(`https://api.makerhook.com/v1/reports?${params}`);
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
