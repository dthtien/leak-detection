class CreateEquipmentLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :equipment_logs do |t|
      t.references :job, null: false, foreign_key: true
      t.string :equipment_type
      t.string :reason
      t.datetime :used_at

      t.timestamps
    end
  end
end
