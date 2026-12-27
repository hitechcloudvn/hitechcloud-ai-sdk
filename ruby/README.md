# hitechcloud-ai (Ruby)

Official Ruby SDK for HiTechCloud AI Hub — AI Gateway. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-ai", git: "https://github.com/hitechcloudvn/hitechcloud-ai-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/ai"

client = HiTechCloudAi::Client.new # reads HITECHCLOUD_AI_URL, HITECHCLOUD_AI_KEY
```

Errors inherit from `HiTechCloudAi::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
