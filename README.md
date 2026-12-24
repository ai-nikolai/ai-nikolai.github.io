# nikolairozanov.com

Personal academic website of **Nikolai Rozanov** — CS PhD candidate at Imperial College London, working on LLM agents and reasoning.

Built with [Jekyll](https://jekyllrb.com/) on the [Academic Pages](https://github.com/academicpages/academicpages.github.io) theme (a fork of [Minimal Mistakes](https://mademistakes.com/work/minimal-mistakes-jekyll-theme/)), deployed with GitHub Pages to [nikolairozanov.com](https://nikolairozanov.com).

## Local development

Requirements: Ruby, Bundler, and Node.js (Node is only needed to rebuild `assets/js/main.min.js`).

```bash
bundle install
bundle exec jekyll serve -l -H localhost
```

The site is served at <http://localhost:4000>. Configuration changes require restarting the server.

If Ruby dependencies are a problem, Docker works too:

```bash
docker compose up
```

## Content

| Path | Purpose |
|---|---|
| `_pages/about.md` | Homepage / about page |
| `_pages/projects.md` | Open-source projects |
| `_pages/talks.md` | Academic talks |
| `_pages/conferences.md` | Conferences and workshops |
| `_pages/service.md` | Academic service |
| `_pages/blog.md` | Blog index |
| `_posts/` | Blog posts |
| `_data/navigation.yml` | Header navigation |
| `_config.yml` | Site-wide settings, author profile, analytics |
| `_sass/_custom.scss` | Typography and project card styles |
| `files/` | PDFs (CV, slides, certificates) |
| `images/` | Profile photo, social preview card, favicons, project covers |
| `_includes/seo.html` | SEO tags, canonical URLs, social preview, schema |
| `_includes/head/custom.html` | Favicons and extra `<head>` tags |

Use root-relative links (`{{ site.baseurl }}/files/...`) rather than absolute production URLs so local previews work.

## Published downloads

Two files at the repository root are served directly to users and are **mirrored copies** of files that live in [SuperAgent](https://github.com/ai-nikolai/SuperAgent):

| File | Served as | Source of truth |
|---|---|---|
| `install.sh` | <https://nikolairozanov.com/install.sh> | `SuperAgent/install.sh` |
| `install.ps1` | <https://nikolairozanov.com/install.ps1> | `SuperAgent/install.ps1` |

When either installer changes, copy it over before pushing:

```bash
cp ../SuperAgent/install.sh  install.sh
cp ../SuperAgent/install.ps1 install.ps1
```

The download buttons in `_pages/projects.md` point at `github.com/ai-nikolai/SuperAgent/releases/latest/download/<asset>`, so they follow the newest SuperAgent release on their own — they only need editing if an asset name changes or the prose goes stale (for example the macOS signing/notarization note). The full SuperAgent release procedure, including the macOS signing secrets, is in `SuperAgent/docs/RELEASING.md`.

## Deployment

Push to `master`. GitHub Pages builds the site and publishes it to the custom domain configured in `CNAME`.

## Credits

Theme: [Academic Pages](https://github.com/academicpages/academicpages.github.io), based on [Minimal Mistakes](https://github.com/mmistakes/minimal-mistakes). Both are MIT licensed; see `LICENSE`.

Typography: [Atkinson Hyperlegible](https://fonts.google.com/specimen/Atkinson+Hyperlegible), self-hosted, licensed under the SIL Open Font License.
