class AddAuthorToCards < ActiveRecord::Migration[8.1]
  def change
    add_column :cards, :author, :string
  end
end
