require 'rails_helper'

RSpec.describe VoiceRequest, type: :model do
  it "is valid with text" do
    expect(build(:voice_request)).to be_valid
  end

  it "is invalid without text" do
    expect(build(:voice_request, text: nil)).not_to be_valid
  end

  it "defines enum status correctly" do
    expect(VoiceRequest.statuses.keys)
      .to eq(%w[pending processing completed failed])
  end
end
