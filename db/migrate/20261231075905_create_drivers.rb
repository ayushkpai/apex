class CreateDrivers < ActiveRecord::Migration[8.1]
  def change
    create_table :drivers do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.string :nationality
      t.text :story
      t.string :photo_url
      t.boolean :published, null: false, default: false
      t.timestamps
    end

    add_index :drivers, :slug, unique: true
    add_index :drivers, :published
  end
end
