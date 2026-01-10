class VoiceGenerationJob < ApplicationJob
  queue_as :default
  require 'httparty'

  def perform(voice_request_id)
    voice_request = VoiceRequest.find(voice_request_id)
    voice_request.update!(status: :processing)

    audio_data = ElevenLabs::TextToSpeech.call(voice_request.text)
    uploaded_url = upload_to_cloudinary(audio_data)

    voice_request.update!(
      status: :completed,
      audio_url: uploaded_url
    )
  rescue => e
    voice_request&.update!(
      status: :failed,
      error_message: e.message
    )
    Rails.logger.error(e.message)
  end

  private

  def upload_to_cloudinary(audio_data)
    Cloudinary::Uploader.upload(
      StringIO.new(audio_data),
      resource_type: :video,
      format: 'mp3'
    )['secure_url']
  end
end
