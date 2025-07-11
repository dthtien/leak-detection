class AddFieldsToTests < ActiveRecord::Migration[8.0]
  def change
    add_column :tests, :tested_at, :datetime
    add_column :tests, :notes, :text
  end
end
