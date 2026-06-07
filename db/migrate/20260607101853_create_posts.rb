class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title
      t.text :body
      t.references :creator, null: false, foreign_key: false

      t.timestamps
    end

    add_foreign_key :posts, :users, column: :creator_id
  end
end
