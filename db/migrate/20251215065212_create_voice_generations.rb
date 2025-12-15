class CreateVoiceGenerations < ActiveRecord::Migration[8.1]
  def change
    create_table :voice_generations do |t|
      t.text :text, null: false
      t.string :audio_url
      t.integer :status, default: 0
      t.timestamps
    end
  end
end
