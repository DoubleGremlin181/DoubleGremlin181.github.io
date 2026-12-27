# Local preview image that matches GitHub Pages: Ruby 3.3 and the github-pages gem.
# Newer Ruby versions cannot run the Jekyll 3 that GitHub Pages uses.
FROM ruby:3.3-slim-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential git libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Install gems at build time, from a copy of the Gemfile kept outside the mounted
# site, so a Gemfile.lock or vendor/ folder on the host never gets in the way.
# Rebuild (docker compose up --build) after changing the Gemfile.
ENV BUNDLE_GEMFILE=/usr/src/gems/Gemfile
COPY Gemfile /usr/src/gems/Gemfile
RUN bundle install --jobs 4 --retry 5

WORKDIR /site
EXPOSE 4000 35729

# --baseurl "" stops jekyll-github-metadata from prefixing every link (see README).
CMD ["bundle", "exec", "jekyll", "serve", "--host", "0.0.0.0", "--baseurl", "", "--force_polling", "--livereload"]
