class ShopperController < ApplicationController
  include CurrentCart
  # set_cart is a instance methid if ShopperController class
  # it is called by instance of ShopperController
  before_action(:set_cart)

  def index   #view name is index.html.erb
    @allproducts = Product.all
  end

  def show
    product_id = params[:id]
    @product = Product.find(product_id)

    # prepare review form for the product show page
    @review = Review.new(product_id: @product.id)
  end
end
