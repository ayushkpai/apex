class CreateCircuits < ActiveRecord::Migration[8.1]
  def change
    create_table :circuits do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :story
      t.boolean :published, null: false, default: false
      t.timestamps
    end

    add_index :circuits, :slug, unique: true
    add_index :circuits, :published
  end
end
