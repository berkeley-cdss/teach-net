#!/bin/sh
# Runs once when the dev container (or GitHub Codespace) is first created.
# It installs the site's dependencies and starts a live preview.

set -e

# Install the Ruby gems listed in the Gemfile.
if [ -f Gemfile ]; then
  bundle install
fi

# Start the local website. It rebuilds automatically when you save a file.
# Open the forwarded "Website preview" port to see it.
bundle exec jekyll serve --livereload --force-polling --host 0.0.0.0
