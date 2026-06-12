class AllowNullCartIdInCartitems < ActiveRecord::Migration[8.1]
  def change
    change_column :cartitems, :cart_id, :integer, null: true
  end
end
