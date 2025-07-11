class CreateTests < ActiveRecord::Migration[8.0]
  def change
    create_table :tests do |t|
      t.references :room, null: false, foreign_key: true
      t.string :test_type
      t.string :result
      t.jsonb :metadata

      t.timestamps
    end
  end
end
