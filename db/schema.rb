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

ActiveRecord::Schema[7.0].define(version: 2024_12_31_182147) do
  create_table "admins", force: :cascade do |t|
    t.string "full_name"
    t.string "family_name", null: false
    t.string "given_name", null: false
    t.string "email", null: false
    t.string "password_digest"
    t.string "address", null: false
    t.string "phonenumber", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "categories", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "favorite_users", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "favorite_user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["favorite_user_id"], name: "index_favorite_users_on_favorite_user_id"
    t.index ["user_id", "favorite_user_id"], name: "index_favorite_users_on_user_id_and_favorite_user_id", unique: true
    t.index ["user_id"], name: "index_favorite_users_on_user_id"
  end

  create_table "items", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "category_id", null: false
    t.string "name", null: false
    t.string "code"
    t.integer "stock", default: 1, null: false
    t.string "description"
    t.boolean "new", null: false
    t.integer "status", default: 1, null: false
    t.integer "price", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_items_on_category_id"
    t.index ["user_id"], name: "index_items_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "full_name"
    t.string "business_name", null: false
    t.string "family_name", null: false
    t.string "given_name", null: false
    t.string "email", null: false
    t.string "password_digest"
    t.string "address", null: false
    t.string "phonenumber", null: false
    t.integer "status", default: 1, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

end
