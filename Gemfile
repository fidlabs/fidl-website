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
gem "webrick"

# Liquid 4.0.x (pulled in by Jekyll 3.x above) calls a Ruby method that was
# removed in Ruby 3.2 (see vendor/ruby32_taint_compat for why). This has to
# be in the :jekyll_plugins group, not a _plugins/*.rb file — github-pages
# forces Jekyll's safe mode on for local builds, which disables _plugins/
# entirely regardless of Ruby version, but gems in this Bundler group load
# unconditionally.
gem "ruby32_taint_compat", path: "vendor/ruby32_taint_compat", group: :jekyll_plugins
