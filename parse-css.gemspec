$:.unshift File.join(File.dirname(__FILE__), 'lib')
require "parse-css/version"

Gem::Specification.new do |s|
  s.name     = "parse-css"
  s.version  = ::ParseCSS::VERSION
  s.authors  = ["Cameron Dutro"]
  s.email    = ["camertron@gmail.com"]
  s.homepage = "http://github.com/camertron/parse-css"
  s.description = s.summary = "A Ruby wrapper around the parse-css JavaScript library."
  s.platform = Gem::Platform::RUBY

  s.require_path = "lib"

  s.add_dependency "mini_racer", "~> 0.19"

  s.files = Dir["{lib,test,vendor}/**/*", "Gemfile", "LICENSE", "CHANGELOG.md", "README.md", "Rakefile", "parse-css.gemspec"]
end
