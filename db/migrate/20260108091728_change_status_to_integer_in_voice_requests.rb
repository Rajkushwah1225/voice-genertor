class ChangeStatusToIntegerInVoiceRequests < ActiveRecord::Migration[8.0]
  def up
    add_column :voice_requests, :status_tmp, :integer, default: 0

    execute <<-SQL
      UPDATE voice_requests
      SET status_tmp =
        CASE status
          WHEN 'pending' THEN 0
          WHEN 'processing' THEN 1
          WHEN 'completed' THEN 2
          WHEN 'failed' THEN 3
          ELSE 0
        END
    SQL

    remove_column :voice_requests, :status
    rename_column :voice_requests, :status_tmp, :status
  end

  def down
    add_column :voice_requests, :status_tmp, :string

    execute <<-SQL
      UPDATE voice_requests
      SET status_tmp =
        CASE status
          WHEN 0 THEN 'pending'
          WHEN 1 THEN 'processing'
          WHEN 2 THEN 'completed'
          WHEN 3 THEN 'failed'
          ELSE 'pending'
        END
    SQL

    remove_column :voice_requests, :status
    rename_column :voice_requests, :status_tmp, :status
  end
end
