class VoiceGeneration < ApplicationRecord
  enum :status, { queued: 0, processing: 1, completed: 2, failed: 3 }, default: :queued
  validates :text, presence: true
end


