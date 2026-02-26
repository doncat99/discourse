#!/usr/bin/env ruby
# frozen_string_literal: true

class ConfigureEsgSso
  def run
    discourse_connect_url = normalize(ENV["ESG_DISCOURSE_CONNECT_URL"])
    discourse_connect_secret = normalize(ENV["ESG_DISCOURSE_CONNECT_SECRET"])

    existing_url = normalize(SiteSetting.discourse_connect_url)
    existing_secret = normalize(SiteSetting.discourse_connect_secret)

    discourse_connect_url ||= existing_url
    discourse_connect_secret ||= existing_secret

    if discourse_connect_url.nil?
      raise "Missing ESG DiscourseConnect URL. Set ESG_DISCOURSE_CONNECT_URL or configure SiteSetting.discourse_connect_url first."
    end

    if discourse_connect_secret.nil?
      raise "Missing ESG DiscourseConnect secret. Set ESG_DISCOURSE_CONNECT_SECRET or configure SiteSetting.discourse_connect_secret first."
    end

    SiteSetting.discourse_connect_url = discourse_connect_url
    SiteSetting.discourse_connect_secret = discourse_connect_secret

    # Required by Discourse validator when auth_overrides_email is enabled.
    SiteSetting.email_editable = false

    SiteSetting.enable_discourse_connect = true
    SiteSetting.enable_local_logins = false
    SiteSetting.enable_local_logins_via_email = false
    SiteSetting.allow_new_registrations = false
    SiteSetting.enable_signup_cta = false
    SiteSetting.login_required = true
    SiteSetting.auth_overrides_email = true
    SiteSetting.auth_overrides_username = true
    SiteSetting.auth_overrides_name = true
    SiteSetting.auth_overrides_avatar = true

    puts "Applied Discourse auth cutover settings:"
    puts "  enable_discourse_connect=true"
    puts "  enable_local_logins=false"
    puts "  enable_local_logins_via_email=false"
    puts "  allow_new_registrations=false"
    puts "  enable_signup_cta=false"
    puts "  login_required=true"
    puts "  email_editable=false"
    puts "  auth_overrides_email=true"
    puts "  auth_overrides_username=true"
    puts "  auth_overrides_name=true"
    puts "  auth_overrides_avatar=true"
    puts "  discourse_connect_url=#{SiteSetting.discourse_connect_url}"
    puts "  discourse_connect_secret=[REDACTED]"
  end

  private

  def normalize(value)
    return nil if value.nil?

    stripped = value.strip
    stripped.empty? ? nil : stripped
  end
end

ConfigureEsgSso.new.run
