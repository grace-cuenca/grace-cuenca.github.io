# Personal Website Template

A clean, minimal, personal website: a short bio plus Research and CV pages. Pure HTML/CSS/JS — no build step, no framework, so it's easy to host directly on GitHub Pages.

## Structure

```
personal-website/
├── index.html        ← home page: name and bio
├── research.html     ← Research tab (placeholder)
├── cv.html           ← CV tab (placeholder)
├── css/style.css      ← colors, fonts, layout (see variables at the top)
├── js/main.js         ← footer year
└── images/            ← put portrait.jpg and any project images here
```

## 1. Customize the content

Open `index.html` to edit the text. The contact links, Projects, and Writing sections are commented out until there is something to put in them:

- Your name appears in the `<title>`, the meta description, the header, the photo's alt text, and the footer
- The bio is in the intro section; the meta description near the top repeats it
- Projects — uncomment the section, then duplicate the `<li>` for each project
- Contact links — uncomment the list and replace `yourusername` and `you@example.com`
- Writing — uncomment the section, and link each item to a real post or paper
- Drop a photo at `images/portrait.jpg` (it is cropped to a 4:5 portrait; 400×500px or larger works well); if you skip it, the sidebar simply shows no photo
- If you have a résumé PDF, add it as `cv.pdf` in the root folder and link to it from `cv.html`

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
- The font (Gentium Book Plus) loads from Google's CDN; if you'd rather not depend on an external font host, delete the Google Fonts `<link>` tags in `index.html` and the site will fall back to system fonts.
- The header is repeated in `index.html`, `research.html`, and `cv.html`, so a change to the tabs needs to be made in all three.
