# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name        = "ruby32_taint_compat"
  s.version     = "0.1.0"
  s.summary     = "No-op Object#tainted?/#taint/#untaint shim, for Liquid 4.0.x " \
                  "(via Jekyll 3.x / github-pages) on Ruby >= 3.2"
  s.authors     = ["FIDL"]
  s.files       = ["lib/ruby32_taint_compat.rb"]
  s.require_paths = ["lib"]
end
