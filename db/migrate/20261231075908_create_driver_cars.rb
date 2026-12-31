class CreateDriverCars < ActiveRecord::Migration[8.1]
  def change
    create_table :driver_cars do |t|
      t.references :driver, null: false, foreign_key: true
      t.references :car, null: false, foreign_key: true
      t.timestamps
    end

    add_index :driver_cars, [ :driver_id, :car_id ], unique: true
  end
end
