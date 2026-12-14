source "https://rubygems.org"

gem "github-pages", group: :jekyll_plugins

# github-pages pins an old Jekyll (3.x) that does bare `require "csv"` /
# `require "logger"` / etc. Those were default gems bundled with Ruby itself
# until Ruby 3.4+ unbundled them — on a modern Ruby (Homebrew's, not macOS's
# ancient system Ruby) they have to be declared here or `jekyll serve` fails
# with a LoadError the moment it hits the first one. Harmless on an older
# Ruby too, so this is safe either way.
gem "csv"
gem "logger"
gem "base64"
gem "bigdecimal"
