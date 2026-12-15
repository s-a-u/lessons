class CreateCoreTables < ActiveRecord::Migration[8.1]
  def change
    create_table :railway_stations do |t|
      t.string :title, null: false
      t.timestamps
    end
    add_index :railway_stations, :title, unique: true

    create_table :routes do |t|
      t.string :title, null: false
      t.timestamps
    end

    create_table :railway_stations_routes do |t|
      t.references :railway_station, null: false, foreign_key: true
      t.references :route, null: false, foreign_key: true
    end
    add_index :railway_stations_routes, [ :route_id, :railway_station_id ], unique: true

    create_table :trains do |t|
      t.string :number, null: false
      t.references :route, foreign_key: true
      t.references :current_station, foreign_key: { to_table: :railway_stations }
      t.timestamps
    end
    add_index :trains, :number, unique: true

    create_table :cars do |t|
      t.string :type, null: false
      t.integer :number
      t.references :train, foreign_key: true
      t.integer :upper_seats, null: false, default: 0
      t.integer :lower_seats, null: false, default: 0
      t.integer :side_upper_seats, null: false, default: 0
      t.integer :side_lower_seats, null: false, default: 0
      t.integer :bucket_seats, null: false, default: 0
      t.timestamps
    end

    create_table :users do |t|
      t.string :name, null: false
      t.timestamps
    end

    create_table :tickets do |t|
      t.references :train, null: false, foreign_key: true
      t.references :user, foreign_key: true
      t.string :user_name
      t.references :first_station, null: false, foreign_key: { to_table: :railway_stations }
      t.references :latest_station, null: false, foreign_key: { to_table: :railway_stations }
      t.timestamps
    end
  end
end
