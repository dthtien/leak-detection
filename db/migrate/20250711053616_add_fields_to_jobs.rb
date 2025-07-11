class AddFieldsToJobs < ActiveRecord::Migration[8.0]
  def change
    add_column :jobs, :priority, :string
    add_column :jobs, :description, :text
  end
end
