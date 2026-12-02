#!/usr/bin/env bash
# Live-preview the site locally, including posts in _drafts/.
#
# Usage: bin/preview.sh            then open http://localhost:4000/blog/
#
# The page reloads automatically whenever you save a post. Drafts in _drafts/
# are shown here but never published. Uses Homebrew's Ruby 3.3 (what the
# deploy workflow uses); the default Ruby 4.x can't load jekyll-scholar.
set -euo pipefail
cd "$(dirname "$0")/.."

ruby33="$(brew --prefix ruby@3.3 2>/dev/null)/bin"
[[ -x "$ruby33/ruby" ]] || { echo "Need Ruby 3.3: brew install ruby@3.3" >&2; exit 1; }
export PATH="$ruby33:$PATH"

bundle check >/dev/null || bundle install
exec bundle exec jekyll serve --livereload --drafts --future "$@"
