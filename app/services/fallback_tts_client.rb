class FallbackTTSClient
  def synthesize(text)
    file_path = Rails.root.join("tmp", "#{SecureRandom.uuid}.mp3")
    system("espeak -w #{file_path} '#{text}'")  # Make sure espeak is installed
    file_path.to_s
  end
end
