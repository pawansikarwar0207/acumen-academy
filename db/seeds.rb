# Explicit opt-in. Do not put real passwords in source code.
if ENV["ADMIN_EMAIL"].present? && ENV["ADMIN_PASSWORD"].present?
  
  admin = AdminUser.find_or_initialize_by(email: ENV.fetch("ADMIN_EMAIL"))
  if admin.new_record?
    admin.password = ENV.fetch("ADMIN_PASSWORD")
    admin.save!
    puts "Administrator created."
  else
    puts "Administrator already exists; no password was changed."
  end
end
