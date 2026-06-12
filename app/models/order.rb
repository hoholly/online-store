class Order < ApplicationRecord
  has_many :cartitems
  belongs_to :user
  
  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :address, presence: true
  validates :paytype, presence: true

  # link each cart item to this order
  def add_order_id_to_cartitem_table(cart)
    cart.cartitems.each do |item|
      item.update(order_id: self.id)
    end
  end
end
