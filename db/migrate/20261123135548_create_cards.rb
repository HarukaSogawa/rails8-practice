class CreateCards < ActiveRecord::Migration[8.1]
  def change
    create_table :cards do |t|
      t.text :title
      t.integer :price
      t.text :publisher
      t.text :memo

      t.timestamps
    end
  end
end
