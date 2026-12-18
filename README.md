<p align="center">
  <a href="https://www.ohspotted.com"><img src="images/banner.png" alt="Company Monitoring API by OhSpotted" width="100%"></a>
</p>

# Company Monitoring API

[![Get API key](https://img.shields.io/badge/OhSpotted-Get%20an%20API%20key-111827)](https://www.ohspotted.com/signup) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://www.ohspotted.com/docs) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **OhSpotted Company Monitoring API** manages the list of company pages and job posts you follow: add a page by its address, read its state and latest change, mute, pause or remove it.

- **Follow a Company Page** — Adds a company page, job post or profile to the list.
- **List the Pages You Follow** — The account's list, newest first, with each page's state and its latest signal.
- **Get a Page and Its Latest Change** — One target, with its latest signal.
- **Pause, Mute or Mark as Seen** — Send paused, muted and/or seen.
- **Stop Following a Page** — Takes the page off the list.
- **Plan and Remaining Credits** — The plan, the credits left, how many pages are followed and how many the plan allows, the credits the active pages use in 30 days, and the API and MCP requests made this month out of the plan's.

Use it for competitor monitoring, account watching, market intelligence and keeping a CRM's company data fresh.

| Endpoint | Request | Cost |
|---|---|---|
| [Follow a Company Page](#follow-a-company-page) | `POST /targets` | 3 credits a day per company page |
| [List the Pages You Follow](#list-the-pages-you-follow) | `GET /targets` | No credit |
| [Get a Page and Its Latest Change](#get-a-page-and-its-latest-change) | `GET /targets/{id}` | No credit |
| [Pause, Mute or Mark as Seen](#pause-mute-or-mark-as-seen) | `PATCH /targets/{id}` | No credit |
| [Stop Following a Page](#stop-following-a-page) | `DELETE /targets/{id}` | No credit |
| [Plan and Remaining Credits](#plan-and-remaining-credits) | `GET /usage` | No credit |

## Table of contents

- [How it works](#how-it-works)
- [Follow a Company Page](#follow-a-company-page)
- [List the Pages You Follow](#list-the-pages-you-follow)
- [Get a Page and Its Latest Change](#get-a-page-and-its-latest-change)
- [Pause, Mute or Mark as Seen](#pause-mute-or-mark-as-seen)
- [Stop Following a Page](#stop-following-a-page)
- [Plan and Remaining Credits](#plan-and-remaining-credits)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why OhSpotted?](#why-ohspotted)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **[Create an OhSpotted account](https://www.ohspotted.com/signup)** and copy your API key from [your account](https://www.ohspotted.com/app#api).
2. **Call `https://www.ohspotted.com/api/v1`** with the header `Authorization: Bearer YOUR_API_KEY`.
3. **Use the result** in your app, or read the morning's changes in OhSpotted's daily email.

```bash
export OHSPOTTED_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## Follow a Company Page

Adds a company page, job post or profile to the list. The first read happens shortly after, usually within minutes, and only takes the starting picture: signals are what changes after it, once a day. Needs the credits of one read (2 for a profile, 3 for a company page, 1 for a job).

`POST https://www.ohspotted.com/api/v1/targets` · **3 credits a day per company page** · [API reference](https://www.ohspotted.com/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `url` | body | string | ✅ | The page's address, as copied from a browser (with or without https and www) |

### Python example

```python
import os

import requests

API_KEY = os.environ["OHSPOTTED_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.post(
    "https://www.ohspotted.com/api/v1/targets",
    headers=HEADERS,
    json={'url': 'https://www.linkedin.com/company/microsoft'},
    timeout=120,
)
response.raise_for_status()

with open("follow-company.png", "wb") as f:
    f.write(response.content)
print("Saved follow-company.png", len(response.content), "bytes")
```

### TypeScript example

```typescript
import { writeFile } from "node:fs/promises";

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://www.ohspotted.com/api/v1/targets", {
  method: "POST",
  headers,
  body: JSON.stringify({
  "url": "https://www.linkedin.com/company/microsoft"
}),
});
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

await writeFile("follow-company.png", Buffer.from(await response.arrayBuffer()));
console.log("Saved follow-company.png");
```

### Output

The response body is the generated file (saved as `follow-company.png` in every example). Error responses are JSON with an explanatory message.

## List the Pages You Follow

The account's list, newest first, with each page's state and its latest signal. A target is a company page, job post or profile followed by the account. Send url to find out whether one page is on the list.

`GET https://www.ohspotted.com/api/v1/targets` · **No credit** · [API reference](https://www.ohspotted.com/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `url` | query | string | — | Only the target that follows this address (with or without https, www or tracking parameters): one item, or none when the page isn't on the list |
| `kind` | query | string (`profile`, `company`, `job`) | — | Only this kind of page |
| `page` | query | integer | — | Page number |
| `limit` | query | integer | — | Targets per page |

### Python example

```python
import os

import requests

API_KEY = os.environ["OHSPOTTED_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.ohspotted.com/api/v1/targets",
    headers=HEADERS,
    params={
        "kind": "company",
        "limit": "20",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ListThePagesYouFollow = {
  targets?: {
    id?: string;
    kind?: string;
    url?: string;
    name?: string;
    headline?: string;
    status?: string;
    pause_reason?: string;
    muted?: boolean;
    waiting_first_read?: boolean;
    unavailable?: boolean;
    unread_signals?: number;
    latest_signal?: unknown;
    last_read_at?: string;
    added_at?: string;
  }[];
  total?: number;
  page?: number;
};

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "kind": "company",
  "limit": "20",
});

const response = await fetch(`https://www.ohspotted.com/api/v1/targets?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ListThePagesYouFollow;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "targets": [
    {
      "id": "5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
      "kind": "company",
      "url": "https://www.linkedin.com/company/globex",
      "name": "Globex",
      "headline": "Industrial automation",
      "status": "active",
      "pause_reason": null,
      "muted": false,
      "waiting_first_read": false,
      "unavailable": false,
      "unread_signals": 1,
      "latest_signal": {
        "id": "0b8f6a1e-3c1d-4f43-8f5e-7a9a2d6c4e10",
        "target_id": "5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
        "target_name": "Globex",
        "target_url": "https://www.linkedin.com/company/globex",
        "kind": "headcount_changed",
        "importance": 3,
        "before": "1,001-5,000 employees",
        "after": "5,001-10,000 employees",
        "link": "https://www.linkedin.com/company/globex",
        "occurred_at": "2026-12-01T07:12:00.000Z",
        "unread": true
      },
      "last_read_at": "2026-12-01T07:00:00.000Z",
      "added_at": "2026-11-20T09:30:00.000Z"
    }
  ],
  "total": 1,
  "page": 1
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `targets[]` | object[] |  |
| `targets[].id` | string | Id of this entry of the list |
| `targets[].kind` | string |  |
| `targets[].url` | string | The page's canonical address |
| `targets[].name` | string | From the latest read; null before it |
| `targets[].headline` | string | Headline, tagline or job's company |
| `targets[].status` | string |  |
| `targets[].pause_reason` | string | Why a paused page is paused: you, no credits left, beyond what the plan reads, or our team |
| `targets[].muted` | boolean | Left out of the daily email |
| `targets[].waiting_first_read` | boolean | The first read isn't done yet |
| `targets[].unavailable` | boolean | The page can't be read any more |
| `targets[].unread_signals` | integer | Signals found since the account last looked |
| `targets[].latest_signal` | object |  |
| `targets[].last_read_at` | string |  |
| `targets[].added_at` | string |  |
| `total` | integer | Targets on the list (of that kind) |
| `page` | integer |  |

## Get a Page and Its Latest Change

One target, with its latest signal.

`GET https://www.ohspotted.com/api/v1/targets/{id}` · **No credit** · [API reference](https://www.ohspotted.com/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `id` | path | string | ✅ | id returned when the page was added |

### Python example

```python
import os

import requests

API_KEY = os.environ["OHSPOTTED_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
    headers=HEADERS,
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type GetAPageAndItsLatestChange = {
  id?: string;
  kind?: string;
  url?: string;
  name?: string;
  headline?: string;
  status?: string;
  pause_reason?: string;
  muted?: boolean;
  waiting_first_read?: boolean;
  unavailable?: boolean;
  unread_signals?: number;
  latest_signal?: unknown;
  last_read_at?: string;
  added_at?: string;
};

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1", { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GetAPageAndItsLatestChange;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "id": "5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
  "kind": "company",
  "url": "https://www.linkedin.com/company/globex",
  "name": "Globex",
  "headline": "Industrial automation",
  "status": "active",
  "pause_reason": null,
  "muted": false,
  "waiting_first_read": false,
  "unavailable": false,
  "unread_signals": 1,
  "latest_signal": {
    "id": "0b8f6a1e-3c1d-4f43-8f5e-7a9a2d6c4e10",
    "target_id": "5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
    "target_name": "Globex",
    "target_url": "https://www.linkedin.com/company/globex",
    "kind": "headcount_changed",
    "importance": 3,
    "before": "1,001-5,000 employees",
    "after": "5,001-10,000 employees",
    "link": "https://www.linkedin.com/company/globex",
    "occurred_at": "2026-12-01T07:12:00.000Z",
    "unread": true
  },
  "last_read_at": "2026-12-01T07:00:00.000Z",
  "added_at": "2026-11-20T09:30:00.000Z"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Id of this entry of the list |
| `kind` | string |  |
| `url` | string | The page's canonical address |
| `name` | string | From the latest read; null before it |
| `headline` | string | Headline, tagline or job's company |
| `status` | string |  |
| `pause_reason` | string | Why a paused page is paused: you, no credits left, beyond what the plan reads, or our team |
| `muted` | boolean | Left out of the daily email |
| `waiting_first_read` | boolean | The first read isn't done yet |
| `unavailable` | boolean | The page can't be read any more |
| `unread_signals` | integer | Signals found since the account last looked |
| `latest_signal` | object |  |
| `last_read_at` | string |  |
| `added_at` | string |  |

## Pause, Mute or Mark as Seen

Send paused, muted and/or seen. A paused page isn't read and costs nothing; a muted page is still read and its signals are kept, but it isn't in the daily email. seen: true marks every signal found on the page so far as seen. A page paused because it is beyond the plan can't be resumed (target_limit), nor one our team paused (paused_by_team), and resuming needs the credits of one read (no_credits).

`PATCH https://www.ohspotted.com/api/v1/targets/{id}` · **No credit** · [API reference](https://www.ohspotted.com/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `id` | path | string | ✅ | id returned when the page was added |
| `paused` | body | boolean | — | true to pause, false to resume |
| `muted` | body | boolean | — | true to leave it out of the email |
| `seen` | body | boolean | — | true to mark its signals as seen; false is refused |

### Python example

```python
import os

import requests

API_KEY = os.environ["OHSPOTTED_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.patch(
    "https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
    headers=HEADERS,
    json={'muted': True},
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type PauseMuteOrMarkAsSeen = {
  id?: string;
  kind?: string;
  url?: string;
  name?: string;
  headline?: string;
  status?: string;
  pause_reason?: string;
  muted?: boolean;
  waiting_first_read?: boolean;
  unavailable?: boolean;
  unread_signals?: number;
  latest_signal?: unknown;
  last_read_at?: string;
  added_at?: string;
};

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1", {
  method: "PATCH",
  headers,
  body: JSON.stringify({
  "muted": true
}),
});
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PauseMuteOrMarkAsSeen;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "id": "5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
  "kind": "company",
  "url": "https://www.linkedin.com/company/globex",
  "name": "Globex",
  "headline": "Industrial automation",
  "status": "active",
  "pause_reason": null,
  "muted": false,
  "waiting_first_read": false,
  "unavailable": false,
  "unread_signals": 1,
  "latest_signal": {
    "id": "0b8f6a1e-3c1d-4f43-8f5e-7a9a2d6c4e10",
    "target_id": "5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
    "target_name": "Globex",
    "target_url": "https://www.linkedin.com/company/globex",
    "kind": "headcount_changed",
    "importance": 3,
    "before": "1,001-5,000 employees",
    "after": "5,001-10,000 employees",
    "link": "https://www.linkedin.com/company/globex",
    "occurred_at": "2026-12-01T07:12:00.000Z",
    "unread": true
  },
  "last_read_at": "2026-12-01T07:00:00.000Z",
  "added_at": "2026-11-20T09:30:00.000Z"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Id of this entry of the list |
| `kind` | string |  |
| `url` | string | The page's canonical address |
| `name` | string | From the latest read; null before it |
| `headline` | string | Headline, tagline or job's company |
| `status` | string |  |
| `pause_reason` | string | Why a paused page is paused: you, no credits left, beyond what the plan reads, or our team |
| `muted` | boolean | Left out of the daily email |
| `waiting_first_read` | boolean | The first read isn't done yet |
| `unavailable` | boolean | The page can't be read any more |
| `unread_signals` | integer | Signals found since the account last looked |
| `latest_signal` | object |  |
| `last_read_at` | string |  |
| `added_at` | string |  |

## Stop Following a Page

Takes the page off the list. Its signals are no longer shown to the account; nothing else changes for the people who follow it too.

`DELETE https://www.ohspotted.com/api/v1/targets/{id}` · **No credit** · [API reference](https://www.ohspotted.com/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `id` | path | string | ✅ | id returned when the page was added |

### Python example

```python
import os

import requests

API_KEY = os.environ["OHSPOTTED_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.delete(
    "https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
    headers=HEADERS,
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type StopFollowingAPage = {
  deleted?: boolean;
  id?: string;
};

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1", { method: "DELETE", headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as StopFollowingAPage;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "deleted": true,
  "id": "5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `deleted` | boolean |  |
| `id` | string |  |

## Plan and Remaining Credits

The plan, the credits left, how many pages are followed and how many the plan allows, the credits the active pages use in 30 days, and the API and MCP requests made this month out of the plan's. Not counted as a request. Everything here uses the account's own list and credits, like the app: each page followed is read once a day and costs 2 credits a day for a profile, 3 for a company page and 1 for a job. The free plan includes 120 credits a month and up to 2 pages; the Spotter plan, or credits left from a bought pack, up to 200. The API itself is not billed, but counted per calendar month (UTC) and per minute, in the space a key works in, on its owner's plan: 200 a month and 30 a minute on the free plan, 5,000 and 60 with a bought pack, 50,000 and 120 on Spotter, 500,000 and 300 on Signals. Every counted answer tells the month's quota in X-RateLimit-Limit, what's left in X-RateLimit-Remaining and when it starts again in X-RateLimit-Reset (Unix seconds); past the month's requests, 402 api_limit until the 1st, past the minute's, 429 rate_limited with Retry-After. GET /usage (get_usage), which says how many are left, and the Chrome extension's own requests aren't counted toward the month (its per-minute bound still holds); its key counts like any other on the rest of the API and over MCP. An account can also add 60 pages an hour. A key made in a team workspace works in that workspace's list, on its owner's plan and credits, with its member's role there (a viewer's key only reads); the X-Workspace header (or ?workspace=) may name the key's space ("personal" for your own), never another.

`GET https://www.ohspotted.com/api/v1/usage` · **No credit** · [API reference](https://www.ohspotted.com/docs)

### Request parameters

_No parameter._

### Python example

```python
import os

import requests

API_KEY = os.environ["OHSPOTTED_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.ohspotted.com/api/v1/usage",
    headers=HEADERS,
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type PlanAndRemainingCredits = {
  plan?: string;
  plan_name?: string;
  plan_offered_until?: string;
  credits?: number;
  targets?: number;
  target_limit?: number;
  monthly_credits?: number;
  simulated?: boolean;
  reads_enabled?: boolean;
  api_requests_used?: number;
  api_requests_limit?: number;
  api_requests_reset_at?: string;
  api_requests_per_minute?: number;
  manage_url?: string;
};

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://www.ohspotted.com/api/v1/usage", { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PlanAndRemainingCredits;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "plan": "free",
  "plan_name": "Free",
  "plan_offered_until": null,
  "credits": 96,
  "targets": 1,
  "target_limit": 2,
  "monthly_credits": 60,
  "simulated": false,
  "reads_enabled": true,
  "api_requests_used": 12,
  "api_requests_limit": 200,
  "api_requests_reset_at": "2026-12-01T00:00:00.000Z",
  "api_requests_per_minute": 30,
  "manage_url": "https://www.ohspotted.com/app"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `plan` | string | Plan id: free, spotter, or signals above it. Null in a team workspace for a role that doesn't see its billing (member, viewer) |
| `plan_name` | string | Display name of the plan. Null in a team workspace for a role that doesn't see its billing (member, viewer) |
| `plan_offered_until` | string | When the plan ends, if our team offered it: the account then goes back to the free plan unless the plan is chosen. Null on a plan paid for and on the free plan. |
| `credits` | integer | Credits left, packs included. Null in a team workspace for a role that doesn't see its billing (member, viewer) |
| `targets` | integer | Pages on the list |
| `target_limit` | integer | Pages the plan allows |
| `monthly_credits` | integer | Credits the active pages use in 30 days, at one read a day each |
| `simulated` | boolean | True in demo mode: the news is made up, not read from real pages |
| `reads_enabled` | boolean | False when no page is being looked at (the service isn't set up to read yet) |
| `api_requests_used` | integer | API and MCP requests the space made this month (UTC), refused ones left out |
| `api_requests_limit` | integer | Requests the plan allows per month: 200 a month and 30 a minute on the free plan, 5,000 and 60 with a bought pack, 50,000 and 120 on Spotter, 500,000 and 300 on |
| `api_requests_reset_at` | string | When the month's requests start again: the 1st of next month, 00:00 UTC |
| `api_requests_per_minute` | integer | Requests the plan allows per minute: past them, 429 rate_limited |
| `manage_url` | string | Where to manage the account in the app |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); each reads your key from `OHSPOTTED_API_KEY`.

| Language | `follow-company` | `list-companies` | `get-company` | `update-company` | `unfollow-company` | `usage` |
|---|---|---|---|---|---|---|
| cURL (Bash) | [follow_company.sh](examples/curl/follow_company.sh) | [list_companies.sh](examples/curl/list_companies.sh) | [get_company.sh](examples/curl/get_company.sh) | [update_company.sh](examples/curl/update_company.sh) | [unfollow_company.sh](examples/curl/unfollow_company.sh) | [usage.sh](examples/curl/usage.sh) |
| PHP | [follow_company.php](examples/php/follow_company.php) | [list_companies.php](examples/php/list_companies.php) | [get_company.php](examples/php/get_company.php) | [update_company.php](examples/php/update_company.php) | [unfollow_company.php](examples/php/unfollow_company.php) | [usage.php](examples/php/usage.php) |
| C# | [FollowCompany.cs](examples/csharp/FollowCompany.cs) | [ListCompanies.cs](examples/csharp/ListCompanies.cs) | [GetCompany.cs](examples/csharp/GetCompany.cs) | [UpdateCompany.cs](examples/csharp/UpdateCompany.cs) | [UnfollowCompany.cs](examples/csharp/UnfollowCompany.cs) | [Usage.cs](examples/csharp/Usage.cs) |
| Go | [follow_company.go](examples/go/follow_company.go) | [list_companies.go](examples/go/list_companies.go) | [get_company.go](examples/go/get_company.go) | [update_company.go](examples/go/update_company.go) | [unfollow_company.go](examples/go/unfollow_company.go) | [usage.go](examples/go/usage.go) |
| Java | [FollowCompanyExample.java](examples/java/FollowCompanyExample.java) | [ListCompaniesExample.java](examples/java/ListCompaniesExample.java) | [GetCompanyExample.java](examples/java/GetCompanyExample.java) | [UpdateCompanyExample.java](examples/java/UpdateCompanyExample.java) | [UnfollowCompanyExample.java](examples/java/UnfollowCompanyExample.java) | [UsageExample.java](examples/java/UsageExample.java) |
| Ruby | [follow_company.rb](examples/ruby/follow_company.rb) | [list_companies.rb](examples/ruby/list_companies.rb) | [get_company.rb](examples/ruby/get_company.rb) | [update_company.rb](examples/ruby/update_company.rb) | [unfollow_company.rb](examples/ruby/unfollow_company.rb) | [usage.rb](examples/ruby/usage.rb) |
| Node.js | [follow_company.mjs](examples/nodejs/follow_company.mjs) | [list_companies.mjs](examples/nodejs/list_companies.mjs) | [get_company.mjs](examples/nodejs/get_company.mjs) | [update_company.mjs](examples/nodejs/update_company.mjs) | [unfollow_company.mjs](examples/nodejs/unfollow_company.mjs) | [usage.mjs](examples/nodejs/usage.mjs) |

## Use cases

- **Competitor monitoring** — Follow your competitors and hear when they hire, grow or reposition.
- **Account watching** — Keep an eye on your customers and prospects without checking their pages by hand.
- **Market intelligence** — Follow a whole segment and spot who is growing.
- **CRM enrichment** — Push each company's latest change into your own tools.

## Why OhSpotted?

- **Follow pages, not feeds** — add a company page or a job post once; OhSpotted reads it every day and keeps only what changed.
- **Signals you can act on** — hiring started or stopped, headcount changed, jobs opened or closed, new posts, a new tagline or description, each with the value before and after.
- **Ranked by importance** — every signal is rated 1 (small news), 2 (worth a look) or 3 (the kind of change you want to hear about quickly).
- **Unread tracking built in** — read only what's new with `unread=1`, then mark it as seen.
- **The API is free to call** — credits only pay for the daily reads: 3 a day for a company page, 1 for a job post. Requests are counted per month: 200 on the free plan, 5,000 with a credit pack, 50,000 on Spotter and 500,000 on Signals.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### How do I authenticate?

[Create an OhSpotted account](https://www.ohspotted.com/signup), copy your API key from [your account](https://www.ohspotted.com/app#api) and send it as `Authorization: Bearer YOUR_API_KEY` with every request to `https://www.ohspotted.com/api/v1`. Keys start with `spt_`.

### How much does it cost?

`POST /targets`: 3 credits a day per company page, `GET /targets`: No credit, `GET /targets/{id}`: No credit, `PATCH /targets/{id}`: No credit, `DELETE /targets/{id}`: No credit, `GET /usage`: No credit. The API itself isn't billed: what uses credits is reading the pages you follow, once a day (3 credits a day for a company page, 1 for a job post). The free plan includes 120 credits a month and 2 pages; the Spotter plan follows up to 200. See [OhSpotted pricing](https://www.ohspotted.com/pricing).

### What does the API return?

The response body is the file itself (image or document). Save it directly to disk or stream it to your storage — every example in this repository writes the file locally.

### What does a page cost?

Following a company page uses 3 credits a day, a job post 1. A paused page isn't read and costs nothing; a muted page is still read but left out of the daily email.

### How many pages can I follow?

2 on the free plan, up to 200 on the Spotter plan. You can add 60 pages an hour.

### How often are pages read?

Once a day, never in real time. A signal is a change between two daily reads, so a change made and undone between two reads is never seen.

### What happens right after I follow a page?

The first read happens shortly after, usually within minutes, and only takes the starting picture. Signals are what changes after it.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use OhSpotted from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@ohspotted/sdk`](https://www.npmjs.com/package/@ohspotted/sdk) | `npm install @ohspotted/sdk` |
| Python | [`ohspotted`](https://pypi.org/project/ohspotted/) | `pip install ohspotted` |
| Go | [`ohspotted-go`](https://pkg.go.dev/github.com/ohspotted/ohspotted-go) | `go get github.com/ohspotted/ohspotted-go` |
| .NET | [`OhSpotted`](https://www.nuget.org/packages/OhSpotted) | `dotnet add package OhSpotted` |
| Ruby | [`ohspotted`](https://rubygems.org/gems/ohspotted) | `gem install ohspotted` |
| PHP | [`ohspotted/sdk`](https://packagist.org/packages/ohspotted/sdk) | `composer require ohspotted/sdk` |
| Java | [`ohspotted-java`](https://github.com/ohspotted/ohspotted-java) | build from source, see its README |
| CLI | [`@ohspotted/cli`](https://www.npmjs.com/package/@ohspotted/cli) | `npm install -g @ohspotted/cli` |
| MCP server | [`@ohspotted/mcp`](https://www.npmjs.com/package/@ohspotted/mcp) | `npx -y @ohspotted/mcp` |

## Related repositories

- [Company Change Tracking API](https://github.com/ohspotted/company-change-tracking-api)
- [Hiring Signals API](https://github.com/ohspotted/hiring-signals-api)
- [Sales Trigger Events API](https://github.com/ohspotted/sales-trigger-events-api)
- [All OhSpotted repositories](https://github.com/ohspotted)

## Support

- 📚 Read the [API reference](https://www.ohspotted.com/docs).
- ✉️ Write to [contact@ohspotted.com](mailto:contact@ohspotted.com).
- 🔑 [Get your API key](https://www.ohspotted.com/signup).

---

<p align="center">
  <a href="https://www.ohspotted.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="OhSpotted" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.ohspotted.com">OhSpotted</a>. Examples are released under the MIT license.</sub>
</p>
