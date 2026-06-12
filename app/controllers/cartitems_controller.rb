class CartitemsController < ApplicationController
  include CurrentCart   # mixin modeule
  before_action(:set_cart)   # set_cart return a @cart object, session[:cart_id] store cart

  before_action :set_cartitem, only: %i[ show edit update destroy ]

  # GET /cartitems or /cartitems.json
  def index
    @cartitems = Cartitem.all
  end

  # GET /cartitems/1 or /cartitems/1.json
  def show 
  end

  # GET /cartitems/new
  def new
    @cartitem = Cartitem.new
  end

  # GET /cartitems/1/edit
  def edit
  end

  # POST /cartitems or /cartitems.json
  # come to here if click "Add to Cart" button
  def create
    # @cartitem = Cartitem.new(cartitem_params)

    product_id = params[:product_id]
    product_obj = Product.find(product_id)
    # cart_id = "check session to get cart_id"
    cart_obj = @cart  # @cart is set by set_cart in CurrentCart module

    # @cartitem = @cart.cartitems.build(product: product_obj)
    @cartitem = @cart.add_cartitem(product_obj.id)

    # re_direct to @carts -> cart/id
    respond_to do |format|
      if @cartitem.save
        format.html { redirect_to shopper_index_path, notice: "Item added to cart." }
        format.json { render :show, status: :created, location: @cartitem }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @cartitem.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /cartitems/1 or /cartitems/1.json
  def update
    if params[:increase]
      @cartitem.quantity += 1
    elsif params[:decrease]
      @cartitem.quantity -= 1
    end

    if @cartitem.quantity < 1
      @cartitem.destroy!
    else
      @cartitem.save
    end

    redirect_to shopper_index_path
  end

  # DELETE /cartitems/1 or /cartitems/1.json
  def destroy
    @cartitem.destroy!
    redirect_to shopper_index_path, notice: "Item removed from cart."
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_cartitem
      @cartitem = Cartitem.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def cartitem_params
      params.expect(cartitem: [ :cart_id, :product_id ])
    end
end
