class CreateGenerations < ActiveRecord::Migration[8.1]
  def change
    create_table :generations do |t|
      t.references :car, null: false, foreign_key: true
      t.string :label, null: false
      t.text :text
      t.string :image_url
      t.integer :position, null: false, default: 0
      t.timestamps
    end

    add_index :generations, [ :car_id, :position ]
  end
end
