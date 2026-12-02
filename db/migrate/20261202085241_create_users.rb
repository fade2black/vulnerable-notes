class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :username
      t.string :password
      t.string :email
      t.text :bio
      t.boolean :admin, default: false, null: false

      t.timestamps
    end
    add_index :users, :username, unique: true
  end
end
