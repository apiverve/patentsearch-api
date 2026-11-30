# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_patentsearch"
  spec.version       = "1.2.7"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Patent Search API - Ruby Client"
  spec.description   = "Patent Search finds US patents granted since 1976 by keywords in the title and abstract, by owner, by inventor or by CPC classification, narrowed by grant year. Combine any of them: solid state battery patents owned by Toyota since 2020. Results come back newest first with number, title, grant date, owner and primary class, 25 per page. Updated weekly from USPTO."
  spec.homepage      = "https://apiverve.com/marketplace/patentsearch?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/patentsearch-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/patentsearch"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
