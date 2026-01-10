require 'rails_helper'

RSpec.describe VoiceGenerationJob, type: :job do
  let(:voice_request) { create(:voice_request) }

  before do
    allow(Faraday).to receive(:post).and_return(
      double(status: 403, body: '{"detail":"detected_unusual_activity"}')
    )
  end

  it "marks request as failed" do
    described_class.perform_now(voice_request.id)

    voice_request.reload
    expect(voice_request).to be_failed
    expect(voice_request.error_message).to be_present
  end
end
