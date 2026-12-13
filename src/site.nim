## Static site generator for the personal website.
## Run `nim c -r src/site.nim` from the repo root to regenerate
## index.html, css/style.css, and js/main.js. GitHub Pages then
## serves those generated files directly — no server-side Nim needed.

import std/[strformat, strutils, os]

# ---------------------------------------------------------------------------
# Content — edit these to customize the site.
# ---------------------------------------------------------------------------

type
  NavLink = tuple[label, href: string]
  SocialLink = tuple[label, url: string]
  Project = tuple[name, desc: string, tags: seq[string], demoUrl, sourceUrl: string]
  Post = tuple[title, date, url: string]

const
  siteName = "Your Name"
  siteTagline = "A short, punchy line about what you do — e.g. \"frontend " &
    "developer who cares about accessible, fast web experiences.\""
  aboutText = "Write two or three sentences about who you are, what you " &
    "work on, and what you care about. Keep it conversational — this is " &
    "the part people read to decide whether to keep scrolling, so avoid " &
    "jargon and get specific about what you actually do day to day."
  email = "you@example.com"

let
  navLinks: seq[NavLink] = @[
    ("About", "#about"),
    ("Projects", "#projects"),
    ("Writing", "#writing"),
    ("Contact", "#contact"),
    ("Résumé", "resume.pdf"),
  ]

  skills: seq[string] = @[
    "Skill or tool one", "Skill or tool two", "Skill or tool three",
    "Skill or tool four", "Skill or tool five", "Skill or tool six",
  ]

  projects: seq[Project] = @[
    (name: "Project One",
     desc: "One or two sentences describing the project, the problem it solves, and your role in building it.",
     tags: @["React", "Node.js", "PostgreSQL"],
     demoUrl: "#", sourceUrl: "#"),
    (name: "Project Two",
     desc: "One or two sentences describing the project, the problem it solves, and your role in building it.",
     tags: @["Python", "Data viz"],
     demoUrl: "#", sourceUrl: "#"),
    (name: "Project Three",
     desc: "One or two sentences describing the project, the problem it solves, and your role in building it.",
     tags: @["Swift", "iOS"],
     demoUrl: "#", sourceUrl: "#"),
  ]

  writingPosts: seq[Post] = @[
    (title: "Title of a post you wrote", date: "Jan 2026", url: "#"),
    (title: "Another post title goes here", date: "Nov 2025", url: "#"),
  ]

  heroSocials: seq[SocialLink] = @[
    ("GitHub", "https://github.com/yourusername"),
    ("LinkedIn", "https://linkedin.com/in/yourusername"),
    ("Email", "mailto:" & email),
  ]

  contactSocials: seq[SocialLink] = @[
    ("GitHub", "https://github.com/yourusername"),
    ("LinkedIn", "https://linkedin.com/in/yourusername"),
    ("Twitter / X", "https://twitter.com/yourusername"),
  ]

# ---------------------------------------------------------------------------
# HTML fragments
# ---------------------------------------------------------------------------

proc renderNav(links: seq[NavLink]): string =
  for link in links:
    result &= fmt"<a href=\"{link.href}\">{link.label}</a>\n"

proc renderSocials(links: seq[SocialLink]): string =
  for link in links:
    let target = if link.url.startsWith("mailto:"): "" else: " target=\"_blank\" rel=\"noopener\""
    result &= fmt"<li><a href=\"{link.url}\"{target}>{link.label}</a></li>\n"

proc renderSkills(items: seq[string]): string =
  for item in items:
    result &= fmt"<li>{item}</li>\n"

proc renderTags(tags: seq[string]): string =
  tags.join(" · ")

proc renderProjects(items: seq[Project]): string =
  for p in items:
    result &= fmt"""
        <article class="project">
          <h3>{p.name}</h3>
          <p>{p.desc}</p>
          <p class="project-tags">{renderTags(p.tags)}</p>
          <p class="project-links">
            <a href="{p.demoUrl}" target="_blank" rel="noopener">Demo →</a>
            <a href="{p.sourceUrl}" target="_blank" rel="noopener">Source →</a>
          </p>
        </article>
"""

proc renderWriting(posts: seq[Post]): string =
  for post in posts:
    result &= fmt"""
        <li>
          <a href="{post.url}">
            <span class="writing-title">{post.title}</span>
            <span class="writing-date">{post.date}</span>
          </a>
        </li>
"""

proc renderPage(): string =
  fmt"""<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>{siteName} — Portfolio</title>
  <meta name="description" content="Personal website of {siteName} — bio, projects, and contact information." />

  <link rel="icon" href="favicon.ico" />

  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />

  <link rel="stylesheet" href="css/style.css" />
</head>
<body>

  <header class="site-header">
    <div class="wrap header-inner">
      <a href="#top" class="wordmark">{siteName}</a>
      <nav class="site-nav">
        {renderNav(navLinks)}
      </nav>
    </div>
  </header>

  <main id="top">

    <section class="hero wrap">
      <h1>{siteName}</h1>
      <p class="hero-tagline">{siteTagline}</p>
      <p class="hero-actions">
        <a href="#projects">See my work →</a>
        <a href="#contact">Get in touch →</a>
      </p>
      <ul class="social-links">
        {renderSocials(heroSocials)}
      </ul>
    </section>

    <section id="about" class="section wrap">
      <h2 class="section-title"><span>01</span> About</h2>
      <p class="about-text">{aboutText}</p>
      <ul class="skills-list">
        {renderSkills(skills)}
      </ul>
    </section>

    <section id="projects" class="section wrap">
      <h2 class="section-title"><span>02</span> Projects</h2>
      <div class="project-list">
        {renderProjects(projects)}
      </div>
    </section>

    <section id="writing" class="section wrap">
      <h2 class="section-title"><span>03</span> Writing</h2>
      <ul class="writing-list">
        {renderWriting(writingPosts)}
      </ul>
    </section>

    <section id="contact" class="section wrap contact-section">
      <h2 class="section-title"><span>04</span> Contact</h2>
      <p class="contact-lead">Have a project in mind, or just want to say hi? My inbox is open.</p>
      <a class="contact-email" href="mailto:{email}">{email}</a>
      <ul class="social-links contact-socials">
        {renderSocials(contactSocials)}
      </ul>
    </section>

  </main>

  <footer class="site-footer">
    <div class="wrap">
      <p>© <span id="year"></span> {siteName}. Built with Nim &amp; hosted on GitHub Pages.</p>
    </div>
  </footer>

  <script src="js/main.js"></script>
</body>
</html>
"""

# ---------------------------------------------------------------------------
# CSS and JS — static output, no templating needed.
# ---------------------------------------------------------------------------

const cssContent = """
/* ==========================================================================
   Personal website — clean & minimal
   Generated from src/site.nim — edit the source, not this file.
   ========================================================================== */

:root {
  --color-bg: #ffffff;
  --color-text: #141414;
  --color-text-muted: #6b6b6b;
  --color-border: #e8e8e6;
  --color-accent: #2f5d50;

  --font-sans: "Inter", -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;

  --max-width: 640px;
}

* {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: var(--font-sans);
  color: var(--color-text);
  background: var(--color-bg);
  line-height: 1.65;
  -webkit-font-smoothing: antialiased;
}

.wrap {
  max-width: var(--max-width);
  margin: 0 auto;
  padding: 0 24px;
}

a {
  color: inherit;
  text-decoration: none;
}

h1, h2, h3 {
  font-weight: 600;
  line-height: 1.25;
  margin: 0 0 0.5em;
}

/* ---------- Header ---------- */

.site-header {
  padding: 28px 0;
  border-bottom: 1px solid var(--color-border);
}

.header-inner {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 12px;
}

.wordmark {
  font-weight: 600;
  font-size: 1rem;
}

.site-nav {
  display: flex;
  flex-wrap: wrap;
  gap: 20px;
}

.site-nav a {
  font-size: 0.92rem;
  color: var(--color-text-muted);
  border-bottom: 1px solid transparent;
}

.site-nav a:hover {
  color: var(--color-text);
  border-bottom-color: var(--color-text);
}

/* ---------- Hero ---------- */

.hero {
  padding: 72px 24px 56px;
}

.hero h1 {
  font-size: clamp(1.9rem, 4vw, 2.4rem);
}

.hero-tagline {
  color: var(--color-text-muted);
  max-width: 48ch;
  margin: 0 0 20px;
}

.hero-actions {
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
  margin: 0 0 24px;
}

.hero-actions a {
  font-weight: 500;
  border-bottom: 1px solid var(--color-accent);
}

.hero-actions a:hover {
  color: var(--color-accent);
}

/* ---------- Links & lists ---------- */

.social-links {
  list-style: none;
  display: flex;
  gap: 18px;
  padding: 0;
  margin: 0;
  flex-wrap: wrap;
}

.social-links a {
  font-size: 0.9rem;
  color: var(--color-text-muted);
  border-bottom: 1px solid transparent;
}

.social-links a:hover {
  color: var(--color-text);
  border-bottom-color: var(--color-text);
}

/* ---------- Sections ---------- */

.section {
  padding: 56px 24px;
  border-top: 1px solid var(--color-border);
}

.section-title {
  display: flex;
  align-items: baseline;
  gap: 10px;
  font-size: 1.3rem;
  margin-bottom: 28px;
}

.section-title span {
  font-size: 0.8rem;
  font-weight: 600;
  color: var(--color-text-muted);
}

/* ---------- About ---------- */

.about-text {
  color: var(--color-text-muted);
  max-width: 60ch;
  margin: 0 0 24px;
}

.skills-list {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  flex-wrap: wrap;
  gap: 8px 10px;
  font-size: 0.9rem;
  color: var(--color-text-muted);
}

.skills-list li:not(:last-child)::after {
  content: "·";
  margin-left: 10px;
  color: var(--color-border);
}

/* ---------- Projects ---------- */

.project-list {
  display: flex;
  flex-direction: column;
}

.project {
  padding: 24px 0;
  border-top: 1px solid var(--color-border);
}

.project:first-child {
  border-top: none;
  padding-top: 0;
}

.project h3 {
  font-size: 1.05rem;
  margin-bottom: 6px;
}

.project p {
  margin: 0 0 10px;
}

.project > p:nth-of-type(1) {
  color: var(--color-text-muted);
}

.project-tags {
  font-size: 0.85rem;
  color: var(--color-text-muted);
}

.project-links {
  display: flex;
  gap: 18px;
}

.project-links a {
  font-size: 0.9rem;
  font-weight: 500;
  color: var(--color-accent);
}

/* ---------- Writing ---------- */

.writing-list {
  list-style: none;
  margin: 0;
  padding: 0;
}

.writing-list li {
  border-top: 1px solid var(--color-border);
}

.writing-list li:first-child {
  border-top: none;
}

.writing-list a {
  display: flex;
  justify-content: space-between;
  gap: 16px;
  padding: 14px 0;
}

.writing-title {
  font-weight: 500;
}

.writing-date {
  color: var(--color-text-muted);
  font-size: 0.88rem;
  white-space: nowrap;
}

.writing-list a:hover .writing-title {
  color: var(--color-accent);
}

/* ---------- Contact ---------- */

.contact-lead {
  color: var(--color-text-muted);
  max-width: 50ch;
  margin: 0 0 20px;
}

.contact-email {
  display: inline-block;
  font-weight: 600;
  font-size: 1.1rem;
  border-bottom: 1px solid var(--color-accent);
  margin-bottom: 28px;
}

.contact-email:hover {
  color: var(--color-accent);
}

/* ---------- Footer ---------- */

.site-footer {
  padding: 28px 24px 48px;
  border-top: 1px solid var(--color-border);
}

.site-footer p {
  color: var(--color-text-muted);
  font-size: 0.85rem;
  margin: 0;
}
"""

const jsContent = """
// Auto-update the footer year
const yearEl = document.getElementById('year');
if (yearEl) {
  yearEl.textContent = new Date().getFullYear();
}
"""

# ---------------------------------------------------------------------------
# Entry point
# ---------------------------------------------------------------------------

when isMainModule:
  createDir("css")
  createDir("js")
  writeFile("index.html", renderPage())
  writeFile("css/style.css", cssContent)
  writeFile("js/main.js", jsContent)
  echo "Generated index.html, css/style.css, js/main.js"
