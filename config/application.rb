require_relative "boot"
require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"
require "active_job/railtie"
require "action_mailer/railtie"
require "rails/test_unit/railtie"

Bundler.require(*Rails.groups)

module CedarbridgeAcademy
  class Application < Rails::Application
    config.load_defaults 8.1
    config.time_zone = "Central Time (US & Canada)"
    config.active_record.default_timezone = :utc
    config.cache_store = :memory_store
    config.filter_parameters += %i[
      password
      password_confirmation
      reset_password_token
      email
      phone
      message
      adult_name
    ]
    config.session_store :cookie_store, key: "_cedarbridge_session", same_site: :lax, httponly: true
  end
end
