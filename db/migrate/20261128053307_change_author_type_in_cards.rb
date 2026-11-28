class ChangeAuthorTypeInCards < ActiveRecord::Migration[8.1]
  def up
    change_column :cards, :author, :text
  end

  def down
    change_column :cards, :author, :string
  end
end
