# Personal Website Template

A clean, minimal, single-page personal website: hero, about, projects, writing (optional), and contact. Pure HTML/CSS/JS — no build step, no framework, so it's easy to host directly on GitHub Pages.

## Structure

```
personal-website/
├── index.html        ← all page content lives here
├── css/style.css      ← colors, fonts, layout (see variables at the top)
├── js/main.js         ← mobile menu + footer year, ~20 lines
└── images/            ← put portrait.jpg and any project images here
```

## 1. Customize the content

Open `index.html` and replace the placeholder text:

- Your name (appears in the `<title>`, the logo, the hero, and the footer)
- The hero tagline and About paragraph
- Your skills list
- The three example project cards — duplicate the `<article class="project-card">` block for more, or delete extras
- Social links (GitHub, LinkedIn, email, Twitter/X) — search for `yourusername` and `you@example.com` and replace them
- The Writing section — delete it entirely if you don't plan to blog, or link each item to a real post
- Drop a square photo at `images/portrait.jpg` (roughly 400×400px works well); if you skip it, the circle just stays empty rather than showing a broken image
- If you have a résumé PDF, add it as `resume.pdf` in the root folder — the nav already links to it

To change the look, edit the CSS variables at the top of `css/style.css` (`--color-accent` is the easiest one to try first).

## 2. Host it on GitHub Pages (user site)

A "user site" is published at `https://<your-username>.github.io` — it must live in a repo with that exact name.

1. On GitHub, create a new repository named exactly `<your-username>.github.io` (replace `<your-username>` with your actual GitHub username).
2. Push this folder's contents to the root of that repo's `main` branch:

   ```bash
   cd personal-website
   git init
   git add .
   git commit -m "Initial site"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<your-username>.github.io.git
   git push -u origin main
   ```

3. In the repo, go to **Settings → Pages**. For a user-site repo, GitHub usually enables Pages automatically, deploying from the `main` branch, root folder. If it isn't already on, set **Source** to "Deploy from a branch", branch `main`, folder `/ (root)`, then save.
4. Wait a minute or two, then visit `https://<your-username>.github.io`. It may take a few minutes on the first deploy.

### Using a custom domain instead

If you own a domain, add a file named `CNAME` (no extension) to the repo root containing just your domain, e.g.:

```
yourname.com
```

Then point your domain's DNS at GitHub Pages (an `A` record to GitHub's IPs, or a `CNAME` record to `<your-username>.github.io` for a subdomain) and set the custom domain under **Settings → Pages** as well.

## Notes

- No build tools, no dependencies — it's plain HTML/CSS/JS, so it will just work on GitHub Pages as-is.
- The two Google Fonts (Inter, Source Serif 4) load from Google's CDN; if you'd rather not depend on an external font host, delete the `<link>` tags for them in `index.html` and the site will fall back to system fonts.
- Everything is in one page linked by anchors (`#about`, `#projects`, etc.) for simplicity. If you'd rather split it into multiple pages later, the CSS and nav structure will carry over with minor changes.
