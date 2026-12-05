// Follow a Company Page – Node.js example (Node 18+, ES module)
// Usage: OHSPOTTED_API_KEY=your-key node follow_company.mjs
import { writeFile } from "node:fs/promises";

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY}`, "Content-Type": "application/json" };

const response = await fetch("https://www.ohspotted.com/api/v1/targets", {
  method: "POST",
  headers,
  body: JSON.stringify({
  "url": "https://www.linkedin.com/company/microsoft"
}),
});
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

await writeFile("follow-company.png", Buffer.from(await response.arrayBuffer()));
console.log("Saved follow-company.png");
