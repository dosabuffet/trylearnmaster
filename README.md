# Try Learn Master

Minimal landing page for [trylearnmaster.com](https://trylearnmaster.com), deployed on Cloudflare Pages.

## Deploy (Cloudflare Pages + GitHub)

1. Sign in to the [Cloudflare dashboard](https://dash.cloudflare.com).
2. Go to **Workers & Pages** → **Create** → **Pages** → **Connect to Git**.
3. Authorize GitHub and select this repository.
4. Build settings:
   - **Framework preset:** None
   - **Build command:** *(leave empty)*
   - **Build output directory:** `/` (root)
5. Click **Save and Deploy**.
6. After the first deploy: **Custom domains** → **Set up a custom domain** → enter `trylearnmaster.com` (and optionally `www.trylearnmaster.com`).

Cloudflare will add the DNS records automatically because the domain is registered with Cloudflare.

## Local preview

Open `index.html` in a browser, or run:

```bash
python3 -m http.server 8080
```

Then visit http://localhost:8080

## GitHub MCP (dosabuffet) via venv

Cursor reads `GITHUB_MCP_TOKEN` from your environment. This project loads it when you activate the venv.

### One-time setup

```bash
cd /Users/prithviraj.decca/tlm
python3 -m venv venv                    # already created if you cloned fresh
chmod +x scripts/*.sh
./scripts/setup-venv-github-mcp.sh      # wires activate/deactivate hooks

cp scripts/github_mcp_token.example venv/.github_mcp_token
# Edit venv/.github_mcp_token — paste your dosabuffet PAT on one line (no quotes)
```

### Daily use

**Option A — open Cursor with the right token (recommended)**

```bash
./scripts/cursor-with-venv.sh
```

**Option B — terminal first, then Cursor**

```bash
source venv/bin/activate
cursor .
```

Cursor only picks up `GITHUB_MCP_TOKEN` at launch, so start it from a shell where the venv is active (or use the script above).

Verify: ask the agent to list your GitHub repos — you should see **dosabuffet**, not noah91.

`venv/.github_mcp_token` is gitignored. Never commit it.

## Structure

- `index.html` — landing page
- `styles.css` — styles
