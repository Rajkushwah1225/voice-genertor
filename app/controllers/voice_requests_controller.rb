class VoiceRequestsController < ApplicationController
  # respond_to :html, :json
  protect_from_forgery with: :null_session

  def index
    @voice_requests = VoiceRequest.order(created_at: :desc)

    respond_to do |format|
      format.html
      format.json { render json: @voice_requests }
    end
  end

  def create
    voice_request = VoiceRequest.create!(
      text: params[:text],
      status: :pending
    )

    VoiceGenerationJob.perform_later(voice_request.id)

    render json: { success: true }
  end
end

