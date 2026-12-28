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

MoonOceans Agent lives at <https://moonoceans.com>, which serves its own `install.sh` and `install.ps1`. Two files at this repository root are **mirrored copies** of those, kept so the older `nikolairozanov.com` URLs keep working:

| File | Served as | Source of truth |
|---|---|---|
| `install.sh` | <https://nikolairozanov.com/install.sh> | <https://moonoceans.com/install.sh> |
| `install.ps1` | <https://nikolairozanov.com/install.ps1> | <https://moonoceans.com/install.ps1> |

When either installer changes, copy it over before pushing:

```bash
curl -fsSL https://moonoceans.com/install.sh  -o install.sh
curl -fsSL https://moonoceans.com/install.ps1 -o install.ps1
```

The download buttons in `_pages/projects.md` are **version-pinned**: the release bundles carry the version in their file name (`MoonOceans-0.2.2-macos-arm64.dmg`), so the page names the release it points at in three places — the `project-item__tag` line, the "Download the desktop app — vX.Y.Z" label, and each `data-url`/`href`. Update all of them together on every MoonOceans Agent release. macOS ships two builds — a native arm64 for Apple silicon and a universal one for Intel — so there is one button per architecture. The `curl` installer needs no change: `install.sh` resolves the newest release itself. The full release procedure is in [`MoonOceansAgent/docs/RELEASING.md`](https://github.com/ai-nikolai/MoonOceansAgent/blob/main/docs/RELEASING.md).

## Deployment

Push to `master`. GitHub Pages builds the site and publishes it to the custom domain configured in `CNAME`.

## Credits

Theme: [Academic Pages](https://github.com/academicpages/academicpages.github.io), based on [Minimal Mistakes](https://github.com/mmistakes/minimal-mistakes). Both are MIT licensed; see `LICENSE`.

Typography: [Atkinson Hyperlegible](https://fonts.google.com/specimen/Atkinson+Hyperlegible), self-hosted, licensed under the SIL Open Font License.
