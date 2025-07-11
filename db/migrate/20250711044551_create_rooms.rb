class CreateRooms < ActiveRecord::Migration[8.0]
  def change
    create_table :rooms do |t|
      t.references :job, null: false, foreign_key: true
      t.string :name

      t.timestamps
    end
  end
end
