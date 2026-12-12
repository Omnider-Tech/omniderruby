# frozen_string_literal: true

require_relative "lib/omnider/version"

Gem::Specification.new do |spec|
  spec.name          = "omnider"
  spec.version       = Omnider::VERSION
  spec.authors       = ["Omnider"]
  spec.email         = ["support@omnider.com"]

  spec.summary       = "Official Ruby SDK for the Omnider REST API"
  spec.description   = "Ruby client for the Omnider REST API."
  spec.homepage      = "https://omnider.com"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["homepage_uri"] = spec.homepage

  spec.files = Dir.chdir(__dir__) do
    Dir["lib/**/*", "README.md", "LICENSE*", "omnider.gemspec"]
  end
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 2.7", "< 3"

  spec.add_development_dependency "minitest", "~> 5.0"
  spec.add_development_dependency "rake", "~> 13.0"
end
