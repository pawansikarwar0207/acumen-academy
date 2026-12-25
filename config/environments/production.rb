Rails.application.configure do
  config.enable_reloading = false
  config.eager_load = true
  config.consider_all_requests_local = false
  config.force_ssl = true
  config.public_file_server.enabled = true
  config.require_master_key = true
  config.log_level = ENV.fetch(
    "RAILS_LOG_LEVEL",
    "info"
  )
  config.logger = ActiveSupport::Logger.new($stdout)
  config.active_record.dump_schema_after_migration = false
  config.session_store :cookie_store,
                       key: "_cedarbridge_session",
                       same_site: :lax,
                       httponly: true,
                       secure: true
end
