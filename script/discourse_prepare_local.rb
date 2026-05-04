#!/usr/bin/env ruby
# frozen_string_literal: true

admin_email = ENV.fetch("ESG_DISCOURSE_ADMIN_EMAIL", "local-admin@esg.study")
admin_username = ENV.fetch("ESG_DISCOURSE_ADMIN_USERNAME", "localadmin")
admin_name = ENV.fetch("ESG_DISCOURSE_ADMIN_NAME", "Local Admin")
admin_password = ENV.fetch("ESG_DISCOURSE_ADMIN_PASSWORD", "LocalAdmin123!")

user = User.with_email(admin_email).first_or_initialize
user.email = admin_email
user.username = user.username.presence || UserNameSuggester.suggest(admin_username)
user.password = admin_password if user.new_record?
user.name = admin_name if user.respond_to?(:name) && user.name.blank?
user.approved = true if user.respond_to?(:approved=)
user.active = true
user.save!

user.grant_admin! unless user.admin?
user.change_trust_level!(1) if user.trust_level < 1
user.email_tokens.update_all(confirmed: true)
user.activate unless user.active?
user.save! if user.changed?

SiteSetting.has_login_hint = false
SiteSetting.global_notice = ""
Group.refresh_automatic_groups!(:staff, :admins)

puts "Prepared local Discourse admin:"
puts "  email=#{user.email}"
puts "  username=#{user.username}"
puts "  active=#{user.active}"
puts "  admin=#{user.admin}"
puts "  approved=#{user.respond_to?(:approved) ? user.approved : "n/a"}"
puts "  human_admin_count=#{User.where(admin: true).human_users.count}"
puts "  has_login_hint=#{SiteSetting.has_login_hint}"
