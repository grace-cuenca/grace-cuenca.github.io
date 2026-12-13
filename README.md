# grace-cuenca.github.io

Personal website, built with the [al-folio](https://github.com/alshedivat/al-folio) theme. Pushing to `main` rebuilds and publishes the site.

| To change            | Edit                                                                              |
| -------------------- | --------------------------------------------------------------------------------- |
| Bio                  | `_pages/about.md`                                                                 |
| Photo, office        | `assets/img/prof_pic.jpg`, and `profile` in `_pages/about.md` |
| Email, social links  | `_data/socials.yml`, then set `social: true` in `_pages/about.md`                                                            |
| Research, CV         | `_pages/research.md`, `_pages/cv.md`                                              |
| Publications         | Add BibTeX entries to `_bibliography/papers.bib`                                  |
| Blog posts           | Add `_posts/YYYY-MM-DD-title.md`                                                  |
| News                 | Add files to `_news/` and set `announcements: enabled: true` in `_pages/about.md` |
| Name, icon, settings | `_config.yml`                                                                     |

To preview locally: `bundle install`, then `bundle exec jekyll serve` (Ruby 3.3.5).

The previous hand-built site is on the `old-site` branch.
