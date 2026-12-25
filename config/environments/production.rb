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

  # ========================================
  # Action Mailer Configuration
  # ========================================

  app_host = ENV["APP_HOST"].presence ||
             ENV["RENDER_EXTERNAL_HOSTNAME"].presence

  if app_host.present?
    config.action_mailer.default_url_options = {
      host: app_host,
      protocol: "https"
    }
  end
end