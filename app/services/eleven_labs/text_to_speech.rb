module ElevenLabs
  class TextToSpeech
    VOICE_ID = "21m00Tcm4TlvDq8ikWAM"
    API_URL = "https://api.elevenlabs.io/v1/text-to-speech/#{VOICE_ID}"

    def self.call(text)
      uri = URI(API_URL)
      request = Net::HTTP::Post.new(uri)
      request["xi-api-key"] = "sk_85820e593fbec112e836894051eaa81a45ff6190488e56c5"
      request["Content-Type"] = "application/json"
      request["Accept"] = "audio/mpeg"

      request.body = {
        text: text, 
        model_id: "eleven_turbo_v2" 
      }.to_json

      response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
        http.request(request)
      end

      unless response.code.to_i == 200
        Rails.logger.error "ElevenLabs Error: #{response.body}"
        raise "ElevenLabs API error"
      end

      response.body
    end
  end
end

