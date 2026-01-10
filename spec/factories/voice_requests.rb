FactoryBot.define do
  factory :voice_request do
    text { "Hello from RSpec test" }
    status { :pending }
    audio_url { nil }
    error_message { nil }
  end
end
