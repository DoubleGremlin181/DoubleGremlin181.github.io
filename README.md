Source code for [kavi.sh](https://kavi.sh)
=============

A personal website built with Jekyll and served by GitHub Pages.

Originally based on the [Indigo](https://github.com/sergiokopplin/indigo) theme by sergiokopplin, later [ReIndigo](https://github.com/DoubleGremlin181/ReIndigo).

## Header illustrations

Each post's header art is an inline SVG at `_includes/art/<post-slug>.svg`, with its caption in `_data/art.yml`. A post without an entry in `_data/art.yml` renders without header art.

## Run locally

```sh
bundle install
bundle exec jekyll serve --baseurl ""
```

`--baseurl ""` stops `jekyll-github-metadata` from guessing a project-page base URL when it has no GitHub API token. Google Analytics loads only in production builds.

## Profile photo

Pages show `site.picture` (`assets/images/profile-240.jpg`), a 240px copy of `assets/images/profile.png`. After changing the photo, regenerate the copy:

```sh
sips -s format jpeg -s formatOptions 82 -Z 240 assets/images/profile.png --out assets/images/profile-240.jpg
```

## Post buttons and archived links

A post can list buttons under its title in front matter. Mark a link whose target no longer exists as archived: it keeps its original URL and shows a dashed border with an "Archived" tooltip.

```yaml
links:
  - label: Source
    url: https://github.com/DoubleGremlin181/example
  - label: Live demo
    url: https://example.com/
    archived: true
```

For a link in the post body, add the class with kramdown: `[text](https://example.com/){: .archived}`.
