class CreateTeams < ActiveRecord::Migration[8.1]
  def change
    create_table :teams do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :story
      t.string :image_url
      t.boolean :published, null: false, default: false
      t.timestamps
    end

    add_index :teams, :slug, unique: true
    add_index :teams, :published
  end
end
