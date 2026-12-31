class CreateDriverTeams < ActiveRecord::Migration[8.1]
  def change
    create_table :driver_teams do |t|
      t.references :driver, null: false, foreign_key: true
      t.references :team, null: false, foreign_key: true
      t.timestamps
    end

    add_index :driver_teams, [ :driver_id, :team_id ], unique: true
  end
end
