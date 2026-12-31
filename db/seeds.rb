# Creates the single Admin account from environment variables.
# Override the defaults in development with APEX_ADMIN_EMAIL and APEX_ADMIN_PASSWORD.
email = ENV.fetch("APEX_ADMIN_EMAIL", "admin@apex.test")
password = ENV.fetch("APEX_ADMIN_PASSWORD", "apex-password")

if User.exists?
  puts "Admin account already exists: #{User.first.email_address}"
else
  User.create!(email_address: email, password: password)
  puts "Admin account created: #{email}"
end
