class VoiceGenerationsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create]

  def create
    voice = VoiceGeneration.create!(text: params[:text])
    VoiceGenerationJob.perform_later(voice.id)
    
    render json: { 
      audio_url: voice.audio_url.present? ? audio_path(voice.audio_url) : nil,
      status: voice.status 
    }
  end

  def serve_audio
    filename = params[:filename]
    if filename.blank?
      return head :bad_request
    end

    file_path = Rails.root.join('public', 'audio', filename)
    
    if File.exist?(file_path)
      send_file file_path, disposition: 'inline'
    else
      head :not_found
    end
  end
end