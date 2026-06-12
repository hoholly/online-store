class Cartitem < ApplicationRecord
  belongs_to :cart
  belongs_to :product

  # return the price for this row
  def item_total_price
    # self.product.price * self.quantity
    product.price * quantity
  end
end
