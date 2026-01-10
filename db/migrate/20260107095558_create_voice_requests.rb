class CreateVoiceRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :voice_requests do |t|
      t.text :text
      t.string :status
      t.string :audio_url
      t.string :error_message

      t.timestamps
    end
  end
end
