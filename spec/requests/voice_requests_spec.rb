require 'rails_helper'

RSpec.describe "VoiceRequests", type: :request do
  it "creates voice request and enqueues job" do
    expect {
      post "/voice_requests.json",
           params: { text: "Hello RSpec" },
           headers: { "ACCEPT" => "application/json" }
    }.to change(VoiceRequest, :count).by(1)

    voice_request = VoiceRequest.last
    expect(voice_request.text).to eq("Hello RSpec")
    expect(voice_request.status).to eq("pending")
  end
end
