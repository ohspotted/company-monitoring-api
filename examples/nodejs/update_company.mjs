// Pause, Mute or Mark as Seen – Node.js example (Node 18+, ES module)
// Usage: OHSPOTTED_API_KEY=your-key node update_company.mjs

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY}`, "Content-Type": "application/json" };

const response = await fetch("https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1", {
  method: "PATCH",
  headers,
  body: JSON.stringify({
  "muted": true
}),
});
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
