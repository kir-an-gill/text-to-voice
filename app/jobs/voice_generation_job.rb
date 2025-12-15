class VoiceGenerationJob < ApplicationJob
  queue_as :default

  def perform(voice_generation_id)
    voice = VoiceGeneration.find(voice_generation_id)
    voice.update!(status: :processing)

    begin
      # Generate a unique filename
      filename = "#{SecureRandom.uuid}.mp3"
      public_dir = Rails.root.join('public', 'audio')
      file_path = File.join(public_dir, filename)
      
      # Ensure the directory exists
      FileUtils.mkdir_p(public_dir)
      
      # Generate speech using espeak
      # You might need to install: sudo apt-get install espeak
      system("espeak -v en -s 150 -w #{file_path} \"#{voice.text}\"")
      
      # Convert to mp3 (install: sudo apt-get install ffmpeg)
      mp3_path = file_path.gsub(/\.\w+$/, '.mp3')
      system("ffmpeg -i #{file_path} -codec:a libmp3lame -qscale:a 2 #{mp3_path}")
      
      # Update the record
      voice.update!(
        audio_url: filename,
        status: :completed
      )
    rescue => e
      voice.update!(status: :failed, audio_url: nil)
      Rails.logger.error "Voice generation failed: #{e.message}"
    end
  end
end