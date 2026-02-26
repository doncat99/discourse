#!/usr/bin/env ruby
# frozen_string_literal: true

puts "Discourse auth mode check:"
puts "  enable_discourse_connect=#{SiteSetting.enable_discourse_connect}"
puts "  enable_local_logins=#{SiteSetting.enable_local_logins}"
puts "  enable_local_logins_via_email=#{SiteSetting.enable_local_logins_via_email}"
puts "  allow_new_registrations=#{SiteSetting.allow_new_registrations}"
puts "  enable_signup_cta=#{SiteSetting.enable_signup_cta}"
puts "  login_required=#{SiteSetting.login_required}"
puts "  auth_overrides_email=#{SiteSetting.auth_overrides_email}"
puts "  auth_overrides_username=#{SiteSetting.auth_overrides_username}"
puts "  auth_overrides_name=#{SiteSetting.auth_overrides_name}"
puts "  auth_overrides_avatar=#{SiteSetting.auth_overrides_avatar}"
puts "  discourse_connect_url=#{SiteSetting.discourse_connect_url}"
puts "  discourse_connect_secret_present=#{SiteSetting.discourse_connect_secret.present?}"
