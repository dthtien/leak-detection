class CreatePhotos < ActiveRecord::Migration[8.0]
  def change
    create_table :photos do |t|
      t.references :room, null: false, foreign_key: true
      t.references :test, null: false, foreign_key: true
      t.string :image
      t.jsonb :annotation_json

      t.timestamps
    end
  end
end
