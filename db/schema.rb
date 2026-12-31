# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_31_075952) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "cars", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.text "story"
    t.string "image_url"
    t.boolean "published", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["published"], name: "index_cars_on_published"
    t.index ["slug"], name: "index_cars_on_slug", unique: true
  end

  create_table "circuits", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.text "story"
    t.boolean "published", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["published"], name: "index_circuits_on_published"
    t.index ["slug"], name: "index_circuits_on_slug", unique: true
  end

  create_table "driver_cars", force: :cascade do |t|
    t.integer "driver_id", null: false
    t.integer "car_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_driver_cars_on_car_id"
    t.index ["driver_id", "car_id"], name: "index_driver_cars_on_driver_id_and_car_id", unique: true
    t.index ["driver_id"], name: "index_driver_cars_on_driver_id"
  end

  create_table "driver_teams", force: :cascade do |t|
    t.integer "driver_id", null: false
    t.integer "team_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["driver_id", "team_id"], name: "index_driver_teams_on_driver_id_and_team_id", unique: true
    t.index ["driver_id"], name: "index_driver_teams_on_driver_id"
    t.index ["team_id"], name: "index_driver_teams_on_team_id"
  end

  create_table "drivers", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.string "nationality"
    t.text "story"
    t.string "photo_url"
    t.boolean "published", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["published"], name: "index_drivers_on_published"
    t.index ["slug"], name: "index_drivers_on_slug", unique: true
  end

  create_table "generations", force: :cascade do |t|
    t.integer "car_id", null: false
    t.string "label", null: false
    t.text "text"
    t.string "image_url"
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id", "position"], name: "index_generations_on_car_id_and_position"
    t.index ["car_id"], name: "index_generations_on_car_id"
  end

  create_table "layouts", force: :cascade do |t|
    t.integer "circuit_id", null: false
    t.string "name", null: false
    t.string "map_url"
    t.text "text"
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["circuit_id", "position"], name: "index_layouts_on_circuit_id_and_position"
    t.index ["circuit_id"], name: "index_layouts_on_circuit_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "team_cars", force: :cascade do |t|
    t.integer "team_id", null: false
    t.integer "car_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["car_id"], name: "index_team_cars_on_car_id"
    t.index ["team_id", "car_id"], name: "index_team_cars_on_team_id_and_car_id", unique: true
    t.index ["team_id"], name: "index_team_cars_on_team_id"
  end

  create_table "teams", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.text "story"
    t.string "image_url"
    t.boolean "published", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["published"], name: "index_teams_on_published"
    t.index ["slug"], name: "index_teams_on_slug", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "driver_cars", "cars"
  add_foreign_key "driver_cars", "drivers"
  add_foreign_key "driver_teams", "drivers"
  add_foreign_key "driver_teams", "teams"
  add_foreign_key "generations", "cars"
  add_foreign_key "layouts", "circuits"
  add_foreign_key "sessions", "users"
  add_foreign_key "team_cars", "cars"
  add_foreign_key "team_cars", "teams"
end
