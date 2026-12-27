# frozen_string_literal: true

# Credentials come from HITECHCLOUD_AI_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/ai"

client = HiTechCloudAi::Client.new
begin
  puts client.models.list_models.inspect
rescue HiTechCloudAi::Error => e
  warn "#{e.class}: #{e.message}"
end
