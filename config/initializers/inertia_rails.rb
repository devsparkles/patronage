# frozen_string_literal: true

InertiaRails.configure do |config|
  # Set the default version
  config.version = ViteRuby.digest

  # Path to the root template used by Inertia requests
  config.layout = 'application'
end
