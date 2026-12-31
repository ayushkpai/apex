class CreateTeamCars < ActiveRecord::Migration[8.1]
  def change
    create_table :team_cars do |t|
      t.references :team, null: false, foreign_key: true
      t.references :car, null: false, foreign_key: true
      t.timestamps
    end

    add_index :team_cars, [ :team_id, :car_id ], unique: true
  end
end
