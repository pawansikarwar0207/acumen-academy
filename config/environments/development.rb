Rails.application.configure do
  config.enable_reloading = true
  config.eager_load = false
  config.consider_all_requests_local = true
  config.server_timing = true
  config.public_file_server.enabled = true
  config.secret_key_base = ENV.fetch("SECRET_KEY_BASE") { "local-development-" * 8 }

  config.action_mailer.default_url_options = {
    host: "localhost",
    port: 3000
  }

  config.action_mailer.delivery_method = :file

  config.action_mailer.file_settings = {
    location: Rails.root.join("tmp", "mails").to_s
  }

  config.action_mailer.perform_deliveries = true
  config.action_mailer.raise_delivery_errors = true
end
