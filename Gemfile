# frozen_string_literal: true

source "https://rubygems.org"

# Use the Ruby version pinned in .ruby-version.
ruby file: ".ruby-version"

# Gems used to build the website.
gem "jekyll", "~> 4.3"
gem "kramdown-parser-gfm"
gem "webrick"

# Jekyll plugins.
group :jekyll_plugins do
  gem "jekyll-sitemap"
end

# Tools used to run the accessibility tests. These are not needed just to edit
# the site, only to run `bundle exec rspec` locally or in CI.
group :development, :test do
  gem "axe-core-capybara"
  gem "axe-core-rspec"
  gem "capybara"
  gem "capybara-screenshot"
  gem "rack"
  gem "rackup"
  gem "rspec"
  gem "selenium-webdriver"
end
