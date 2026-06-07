class FixPostCreatorForeignKey < ActiveRecord::Migration[8.1]
  def up
    remove_foreign_key :posts, column: :creator_id if foreign_key_exists?(:posts, column: :creator_id)
    add_foreign_key :posts, :users, column: :creator_id
  end

  def down
    remove_foreign_key :posts, column: :creator_id if foreign_key_exists?(:posts, column: :creator_id)
    add_foreign_key :posts, :creators, column: :creator_id
  end
end
