# encoding: UTF-8
lib = File.expand_path('../lib/', __FILE__)
$LOAD_PATH.unshift lib unless $LOAD_PATH.include?(lib)

require 'spree_materials/version'

Gem::Specification.new do |s|
  s.platform    = Gem::Platform::RUBY
  s.name        = 'spree_materials'
  s.version     = SpreeMaterials::VERSION
  s.summary     = "Spree extension for managing image and PDF materials, allowing users to upload files and generate shareable links for use in product descriptions."
  s.required_ruby_version = '>= 3.0'

  s.author      = 'be agile Co., Ltd.'
  s.email       = 'develop@be-agile.jp'
  s.homepage    = 'https://github.com/be-agile/spree_materials'
  s.licenses    = ['AGPL-3.0-or-later']

  s.files        = `git ls-files`.split("\n")
  s.require_path = 'lib'
  s.requirements << 'none'

  s.add_dependency 'spree', '= 5.3.6'
  s.add_dependency 'spree_admin', '= 5.3.6'
  s.add_dependency 'spree_extension', '= 0.1.0'
  s.add_dependency 'deface'

  s.add_development_dependency 'spree_dev_tools'
end
