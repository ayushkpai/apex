class CreateLayouts < ActiveRecord::Migration[8.1]
  def change
    create_table :layouts do |t|
      t.references :circuit, null: false, foreign_key: true
      t.string :name, null: false
      t.string :map_url
      t.text :text
      t.integer :position, null: false, default: 0
      t.timestamps
    end

    add_index :layouts, [ :circuit_id, :position ]
  end
end
