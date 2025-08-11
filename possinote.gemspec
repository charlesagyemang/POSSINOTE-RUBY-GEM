Gem::Specification.new do |spec|
  spec.name          = "possinote"
  spec.version       = "1.0.0"
  spec.authors       = ["PossiNote Team"]
  spec.email         = ["support@possitech.net"]
  spec.summary       = "Official Ruby SDK for PossiNote API"
  spec.description   = "A comprehensive Ruby SDK for sending SMS, emails, and scheduling messages via the PossiNote API"
  spec.homepage      = "https://github.com/charlesagyemang/POSSINOTE-RUBY-GEM"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.6.0"

  spec.files         = Dir["lib/**/*", "README.md", "LICENSE"]
  spec.require_paths = ["lib"]

  spec.add_dependency "httparty", "~> 0.21"
  spec.add_dependency "json", "~> 2.6"

  spec.add_development_dependency "rspec", "~> 3.12"
  spec.add_development_dependency "webmock", "~> 3.18"
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rubocop", "~> 1.50"

  spec.metadata = {
    "source_code_uri" => "https://github.com/charlesagyemang/POSSINOTE-RUBY-GEM",
    "changelog_uri" => "https://github.com/charlesagyemang/POSSINOTE-RUBY-GEM/blob/main/CHANGELOG.md",
    "bug_tracker_uri" => "https://github.com/charlesagyemang/POSSINOTE-RUBY-GEM/issues",
    "documentation_uri" => "https://github.com/charlesagyemang/POSSINOTE-RUBY-GEM"
  }
end
