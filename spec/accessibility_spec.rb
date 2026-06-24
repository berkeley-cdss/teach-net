# frozen_string_literal: true

# Run accessibility checks for every page on the website.
# This builds the site, then runs the axe-core accessibility checker against
# each page in a headless browser.
#
# Adapted from berkeley-cdss/berkeley-class-site. This site uses a single
# (light) theme, so the per-theme light/dark passes from the original have been
# removed; the axe-core checks themselves are unchanged.

# spec_helper ensures the website is built and can be served locally.
require 'spec_helper'

# Axe-core test standards groups.
# See https://github.com/dequelabs/axe-core/blob/develop/doc/API.md#axe-core-tags
# In most places WCAG 2.1 AA is the minimum requirement, but 2.2 is the current
# WCAG standard.
REQUIRED_A11Y_STANDARDS = %i[wcag2a wcag2aa wcag21a wcag21aa].freeze
COMPLETE_A11Y_STANDARDS = %i[wcag22aa best-practice section508].freeze

# axe-core rules that are not required / do not apply.
# You may temporarily want to add rules here during development.
# See: https://github.com/dequelabs/axe-core/blob/develop/doc/rule-descriptions.md
SKIPPED_RULES = [].freeze

# Elements that are not required to be accessible. It should be rare to add to
# this list. This disables all rules for an element, e.g.
# <img data-a11y-errors="true" src="..." /> would pass even without alt text.
EXCLUDED_ELEMENTS = [
  '[data-a11y-errors="true"]'
].freeze

# Pages that do not need a11y tests run. It should be rare to add to this array.
SKIPPED_PAGES = [].freeze

# Build the site so the checks run against the latest output.
build_jekyll_site!
ALL_PAGES = load_sitemap

PAGES_TO_TEST = ALL_PAGES - SKIPPED_PAGES

RSpec.shared_examples 'a11y tests' do
  it 'meets WCAG 2.1' do
    expect(page).to be_axe_clean
      .according_to(*REQUIRED_A11Y_STANDARDS)
      .skipping(*SKIPPED_RULES)
      .excluding(*EXCLUDED_ELEMENTS)
  end

  it 'meets WCAG 2.2' do
    expect(page).to be_axe_clean
      .according_to(*COMPLETE_A11Y_STANDARDS)
      .skipping(*SKIPPED_RULES)
      .excluding(*EXCLUDED_ELEMENTS)
  end
end

PAGES_TO_TEST.each do |path|
  describe "#{path} is accessible", :js, type: :feature do
    before { visit(path) }

    include_context 'a11y tests'
  end
end
