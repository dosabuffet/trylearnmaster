# Try Learn Master

Production web app for [trylearnmaster.com](https://trylearnmaster.com), built with **React + TypeScript + Vite** and deployed on **Cloudflare Pages**.

## Stack

| Layer | Choice |
|-------|--------|
| UI | React 19, React Router |
| Build | Vite 6, TypeScript |
| Hosting | Cloudflare Pages |
| CLI | Wrangler (optional local deploy) |

## Local development

```bash
npm install
npm run dev
```

Open http://localhost:5173

## Production deploy

### Option A — GitHub Actions (recommended)

1. Create a [Cloudflare API token](https://dash.cloudflare.com/profile/api-tokens) with **Cloudflare Pages — Edit** permission.
2. In GitHub repo **Settings → Secrets → Actions**, add `CLOUDFLARE_API_TOKEN`.
3. Push to `main` — `.github/workflows/deploy.yml` builds and deploys automatically.

### Option B — Wrangler from your machine

```bash
npx wrangler login
npm run build
npm run deploy
```

### Option C — Cloudflare dashboard (Git)

If Git integration is fixed in your account: **Workers & Pages → trylearnmaster → Connect to Git** → repo `dosabuffet/trylearnmaster`, branch `main`, build command `npm run build`, output `dist`.

## Project layout

```
src/
  components/   # shared UI (AppShell, etc.)
  pages/        # route pages (HomePage, …)
  App.tsx       # routes
public/         # static assets, SPA redirects
```

Add new routes in `src/App.tsx` and create pages under `src/pages/`.

## Custom domains

Managed on the **trylearnmaster** Cloudflare Pages project:

- `trylearnmaster.com`
- `www.trylearnmaster.com`

DNS should CNAME to `trylearnmaster.pages.dev` (proxied).

## GitHub MCP (dosabuffet) via venv

See `scripts/github_mcp_token.example` and `source venv/bin/activate` — or `./scripts/cursor-with-venv.sh` to open Cursor with `GITHUB_MCP_TOKEN` set.
