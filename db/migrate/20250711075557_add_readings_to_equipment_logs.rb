class AddReadingsToEquipmentLogs < ActiveRecord::Migration[8.0]
  def change
    add_column :equipment_logs, :readings, :jsonb
  end
end
