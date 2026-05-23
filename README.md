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

## Structure

- `index.html` — landing page
- `styles.css` — styles
