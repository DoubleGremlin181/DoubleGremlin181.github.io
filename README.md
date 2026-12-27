# kavi.sh

Source for [kavi.sh](https://kavi.sh), Kavish Hukmani's personal site. It is a Jekyll site that GitHub Pages builds from the `master` branch. There is no separate theme: the layouts, includes, and styles in this repository are the whole site.

The site began on the [Indigo](https://github.com/sergiokopplin/indigo) theme and later moved to [ReIndigo](https://github.com/DoubleGremlin181/ReIndigo), which is now archived.

## Run the site locally

GitHub Pages builds with Ruby 3.3 and the `github-pages` gem. Use the same Ruby version locally; newer versions fail to load Jekyll 3.

1. Install Ruby 3.3:

   ```sh
   brew install ruby@3.3
   export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH"
   ```

2. Install the gems into `vendor/` (git ignores it):

   ```sh
   bundle config set --local path vendor/bundle
   bundle install
   ```

3. Start the preview server, then open <http://127.0.0.1:4000>:

   ```sh
   bundle exec jekyll serve --baseurl ""
   ```

The server rebuilds the site each time you save a file. `--baseurl ""` is required: without a GitHub API token, the `jekyll-github-metadata` plugin otherwise guesses a project-page base URL and every link gets a `/pages/DoubleGremlin181/` prefix.

To build the site the way GitHub Pages does, with HTML compression and Google Analytics turned on:

```sh
JEKYLL_ENV=production bundle exec jekyll build --baseurl ""
```

Google Analytics loads only in production builds, so local previews do not send page views.

### With Docker

If you would rather not install Ruby, Docker runs the same Ruby 3.3 and `github-pages` setup:

```sh
docker compose up
```

Then open <http://localhost:4000>. The page reloads by itself when you save a file. After changing the `Gemfile`, run `docker compose up --build` to reinstall the gems.

## Repository layout

| Path | Contents |
| --- | --- |
| `_config.yml` | Site settings (see [Configuration](#configuration)). |
| `_posts/` | Blog posts and projects, one Markdown file each. |
| `_hidden/` | Hidden posts (see [Hide a post](#hide-a-post)). |
| `_layouts/` | `default` (page shell), `page` (index pages), `post`, and `compress` (HTML minifier). |
| `_includes/` | Header, footer, navigation, icons, analytics, MathJax, Bokeh, and `site.css`, which is inlined into every page. |
| `_includes/art/` | One dot-matrix SVG header illustration per post. |
| `_includes/css/` | Extra styles for blog posts and projects. |
| `_includes/plots/<post-slug>/` | Bokeh plot embeds for a post. |
| `_data/art.yml` | Captions for the header illustrations. |
| `_data/authors.yml` | Author names for search-engine metadata, keyed by a post's `author`. |
| `assets/` | Images, fonts, the résumé PDF, and downloadable files. |
| `index.html`, `blog.html`, `projects.html`, `tags.html`, `about.md`, `404.html` | Site pages. |
| `resume.html` | The `/resume` redirect. |
| `Dockerfile`, `docker-compose.yml` | The Docker preview. |

## Write a post

Create a file in `_posts/` named `YYYY-MM-DD-<slug>.md`. The slug becomes the URL: `_posts/2025-04-26-domains-in-2025.md` is published at `https://kavi.sh/domains-in-2025/`. Do not rename a published post: the old URL then returns 404 and its search ranking is lost.

```yaml
---
title: "Post title"
layout: post
date: 2026-01-31 12:00
tag:
- python
- visualization
image: /assets/images/posts/<slug>/header.jpg
description: "One-line summary, shown under the title and in search results"
category: blog
author: kavishhukmani
externalLink: false
---
```

| Field | Effect |
| --- | --- |
| `title` | Page heading, browser tab, and search result title. |
| `date` | Publication date; orders posts and groups the Blog page by year. |
| `tag` | Tags listed under the title and counted on the Tags page. |
| `description` | Subtitle under the title, and the meta description for search engines and link previews. |
| `image` | Social preview image for link previews. The page itself shows the header illustration instead. Leave it out if there is none. |
| `author` | Key into `_data/authors.yml`; defaults to `author` in `_config.yml`. |
| `category` | `blog` lists the post on the Blog page. `project` lists it on the Projects page as a card, and points its back link and previous/next links at Projects. |
| `externalLink` | A URL here makes the project card link to that URL instead of the post. |
| `links` | Buttons under the title (see [Buttons and archived links](#buttons-and-archived-links)). |
| `mathjax` | `true` loads MathJax for LaTeX on this page. |
| `plotting` | `true` loads Bokeh for interactive plots on this page. |

### Hide a post

Move the file from `_posts/` to `_hidden/`, keeping its name. The post keeps its URL, but it is left out of the Blog, Projects, and Tags pages, previous/next links, the RSS feed, and `sitemap.xml`, and it asks search engines not to index it. Move it back to publish it again.

### Header illustration

Each post shows `_includes/art/<slug>.svg` above its text when `_data/art.yml` has a caption for that slug:

```yaml
domains-in-2025: "kavi.sh"
```

A post without an entry renders without header art. The illustrations are drawn with circles of radius 2.5 on a 12px grid inside a `0 0 680 382` viewBox. `class="m"` dots use the muted text colour and `class="a"` dots use the accent colour, so the art follows the light and dark themes.

### Buttons and archived links

List buttons for a post's main actions in front matter. Each opens in a new tab.

```yaml
links:
  - label: Try it out
    url: https://example.com/
  - label: Source
    url: https://github.com/DoubleGremlin181/example
```

Posts stay as they were written. When a link's target disappears, keep the original URL and mark it as archived. It then shows a dashed border or underline and an "Archived" tooltip:

```yaml
  - label: Live demo
    url: https://example.com/
    archived: true
```

For a link in the post text, add the class with kramdown:

```markdown
[the dashboard](https://example.com/){: .archived}
```

### Math

Set `mathjax: true`, then write LaTeX between `$$` delimiters:

```markdown
$$ Y_i = f(X_i, \beta) + \varepsilon_i $$
```

### Interactive plots

Set `plotting: true`. Export the Bokeh figure as an HTML component, save it as `_includes/plots/<slug>/<name>.html`, and include it where the plot belongs:

```liquid
{% include plots/<slug>/<name>.html %}
```

The site loads BokehJS 3.8 from the Bokeh CDN; export with the same Bokeh version.

### Other formatting

- `<span class="evidence">…</span>` renders a bordered note, for example "Written as part of coursework".
- `<figcaption class="caption">…</figcaption>` directly after an image renders a centred caption.
- `<details><summary>Title</summary>…</details>` renders a collapsible section with a chevron.
- Fenced code blocks with a language name get syntax highlighting.

## Configuration

These `_config.yml` settings control the site:

| Setting | Effect |
| --- | --- |
| `title` | Site name in the header, footer, and page titles. |
| `author` | Default post author, a key into `_data/authors.yml`. |
| `bio` | Tagline on the home page. |
| `description` | Default meta description for pages without their own. Set to the same text as `bio` with a YAML alias (`*bio`). |
| `picture` | Profile photo shown in the header and on the home page. |
| `url` | `https://kavi.sh`; used for canonical URLs, the sitemap, and the feed. Links between pages are root-relative (`/blog/`), so they also work in local previews. |
| `theme` | `null`: turns off GitHub Pages' default theme, since this repository has its own layouts. |
| `permalink` | `/:title/`; do not change it, or every URL changes. |
| `dark-theme` | `auto` follows the visitor's system setting; `true` or `false` forces dark or light. See [Themes](#built-in-features). |
| `analytics-google` | Google Analytics measurement ID. Remove it to turn analytics off. |
| `resume`, `resume-url`, `resume-external` | The Résumé links in the navigation and About page, and the target of `/resume`. With `resume: false` the links are hidden and `/resume` redirects home. To stop publishing the PDF as well, keep `assets/resume` in `exclude`; remove it from `exclude` when turning the résumé back on. |
| `github`, `linkedin`, `email` | Contact links on the home and About pages. |
| `blog`, `projects`, `about` | Show or hide each page in the navigation. |
| `show-tags` | Show tags under post titles. |

## Built-in features

- **SEO:** `jekyll-seo-tag` writes the title, description, canonical URL, Open Graph and Twitter tags, and JSON-LD for every page. `jekyll-sitemap` generates `/sitemap.xml`, and `robots.txt` points to it.
- **RSS:** `jekyll-feed` generates `/feed.xml`, linked from the footer.
- **Résumé link:** `/resume` records a `resume_redirect` event in Google Analytics (production builds only), then redirects to the résumé PDF. Replace `assets/resume/KavishHukmani_resume.pdf` to update the résumé.
- **Tags page:** tags are counted and sorted by how many visible posts use them. Each tag has an anchor, for example `/tags/#python`.
- **Themes:** light and dark palettes, chosen without a flash of the wrong theme on load. With `dark-theme: auto`, the site follows the visitor's system setting, and switches live if that setting changes. Pressing the toggle overrides it, and the choice is remembered on that browser. Toggling back to the system setting forgets the override, so the site follows the system again.
- **Performance:** CSS is inlined, the Geist and Geist Mono fonts are self-hosted in `assets/fonts/`, and pages load no third-party scripts apart from Google Analytics, plus MathJax or Bokeh on the posts that use them and embeds written into a post (Flourish charts, GitHub gists).

## Update the profile photo

Pages show `picture` from `_config.yml` (`assets/images/profile-240.jpg`), a 240px copy of `assets/images/profile.png`. After changing the photo, regenerate the copy:

```sh
sips -s format jpeg -s formatOptions 82 -Z 240 assets/images/profile.png --out assets/images/profile-240.jpg
```

## Deploy

Push to `master`. GitHub Pages builds and publishes the site to [kavi.sh](https://kavi.sh) within a few minutes. `CNAME` holds the custom domain.

## Credits

- Site code: MIT License (see `LICENSE.md`). Originally based on [Indigo](https://github.com/sergiokopplin/indigo) by Sérgio Kopplin.
- [Geist and Geist Mono](https://github.com/vercel/geist-font) fonts, SIL Open Font License (see `assets/fonts/OFL.txt`).
- Icons from [Lucide](https://lucide.dev), ISC License.
