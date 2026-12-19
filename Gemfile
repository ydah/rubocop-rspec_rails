# frozen_string_literal: true

source 'https://rubygems.org'

gemspec

gem 'bump'
gem 'danger'
gem 'rack'
gem 'rake'
gem 'rspec', '~> 3.11'
gem 'rubocop', '1.61.0' unless ENV['EDGE_RUBOCOP']
gem 'rubocop-performance', '~> 1.7'
gem 'rubocop-rake', '~> 0.6'
gem 'simplecov', '~> 0.22.0'
gem 'tsort'
gem 'yard'

eval_gemfile 'Gemfile.local' if File.exist?('Gemfile.local')
