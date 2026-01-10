require 'rails_helper'

RSpec.describe "VoiceRequests index", type: :request do
  it "returns voice request history" do
    create(:voice_request, text: "Test history")

    get "/voice_requests.json"

    json = JSON.parse(response.body)
    expect(json.first["text"]).to eq("Test history")
  end
end
