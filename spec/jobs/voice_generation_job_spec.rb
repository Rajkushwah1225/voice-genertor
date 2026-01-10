require 'rails_helper'

RSpec.describe VoiceGenerationJob, type: :job do
  let(:voice_request) { VoiceRequest.create!(text: "Hello from RSpec test", status: :pending) }

  before do
    # Mock ElevenLabs API call
    allow(ElevenLabs::TextToSpeech).to receive(:call).and_return("FAKE_AUDIO_DATA")

    # Mock Cloudinary upload
    allow_any_instance_of(VoiceGenerationJob).to receive(:upload_to_cloudinary)
      .and_return("https://fake.cloudinary.com/audio.mp3")
  end

  it "marks voice request as completed" do
    # Perform the job inline
    VoiceGenerationJob.perform_now(voice_request.id)

    # Reload to get updated attributes
    voice_request.reload

    expect(voice_request.status).to eq("completed")
    expect(voice_request.audio_url).to eq("https://fake.cloudinary.com/audio.mp3")
  end
end
