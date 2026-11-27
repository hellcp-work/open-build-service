class AddDiffFileNameToComment < ActiveRecord::Migration[8.1]
  def change
    add_column :comments, :diff_file_name, :string
  end
end
