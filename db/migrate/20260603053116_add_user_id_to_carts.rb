class AddUserIdToCarts < ActiveRecord::Migration[8.1]
  def change
    add_column :carts, :user_id, :integer
  end
end
