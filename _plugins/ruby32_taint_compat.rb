# frozen_string_literal: true

# Ruby 3.0 made Object#taint/#untaint a no-op and Object#tainted? always
# return false; Ruby 3.2 removed all three methods outright. Liquid 4.0.x
# (hard-pinned by Jekyll 3.x, which the `github-pages` gem pins) still calls
# `obj.tainted?` while rendering templates, so `jekyll serve` crashes with
# `NoMethodError: undefined method 'tainted?'` on any Ruby >= 3.2 — which is
# effectively every Ruby you'd install today (Homebrew's current `ruby`
# formula, and the `jekyll/jekyll` Docker image, are both >= 3.4).
#
# This restores the pre-3.2 no-op behavior so Liquid's taint checks are
# harmless. Guarded so it's a no-op itself on a Ruby old enough to still
# have the real methods (e.g. whatever GitHub Pages' production build
# servers run) — safe to leave in place indefinitely, and irrelevant once
# this site ever moves off github-pages/Jekyll 3.x.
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
