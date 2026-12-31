class CreateCars < ActiveRecord::Migration[8.1]
  def change
    create_table :cars do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :story
      t.string :image_url
      t.boolean :published, null: false, default: false
      t.timestamps
    end

    add_index :cars, :slug, unique: true
    add_index :cars, :published
  end
end
