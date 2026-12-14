# frozen_string_literal: true

# Ruby 3.0 made Object#taint/#untaint a no-op and Object#tainted? always
# return false; Ruby 3.2 removed all three methods outright. Liquid 4.0.x
# (hard-pinned by Jekyll 3.x, which the `github-pages` gem pins) still calls
# `obj.tainted?` while rendering templates, so `jekyll build`/`serve` crashes
# with `NoMethodError: undefined method 'tainted?'` on any Ruby >= 3.2 —
# effectively every Ruby you'd install today.
#
# This restores the pre-3.2 no-op behavior. Guarded so it's a no-op itself on
# a Ruby old enough to still have the real methods (e.g. whatever GitHub
# Pages' production build servers run) — safe to leave in place indefinitely,
# and irrelevant once this site ever moves off github-pages/Jekyll 3.x.
#
# This has to be a real gem in the `:jekyll_plugins` Bundler group (see
# Gemfile), NOT a `_plugins/*.rb` file: the `github-pages` gem forces
# Jekyll's "safe mode" on by default for local builds (to mirror GitHub's
# own production sandbox), and safe mode disables `_plugins/` entirely,
# independent of Ruby version. Gems in the `:jekyll_plugins` Bundler group
# load unconditionally — that's the same mechanism `github-pages` itself
# relies on — so this is the one hook that still runs in safe mode.
unless Object.method_defined?(:tainted?)
  class Object
    def tainted?
      false
    end

    def taint
      self
    end

    def untaint
      self
    end
  end
end
