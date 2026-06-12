class OrdersController < ApplicationController
  include CurrentCart
  before_action(:set_cart)
  before_action :require_login  # guests cannot access order page, they have to login / sign up
  before_action :set_order, only: %i[ show edit update destroy ]

  # GET /orders or /orders.json
  def index
    if current_user.admin
      @orders = Order.all
    else
      @orders = current_user.orders
    end
  end

  # GET /orders/1 or /orders/1.json
  def show
    # block direct URL access if the order doesn't belong to the user and they're not admin
    if @order.user != current_user && !current_user.admin
      redirect_to shopper_index_path, alert: "You are not authorized to view that order." and return
    end
  end

  # GET /orders/new
  def new
    if @cart.cartitems.empty?
      redirect_to shopper_index_path, notice: "Your cart is empty!"
      return
    end
    @order = Order.new
  end

  # GET /orders/1/edit
  def edit
  end

  # POST /orders or /orders.json
  def create
    @order = Order.new(order_params)
    @order.user = current_user    # link order with the user

    respond_to do |format|
      if @order.save
        @order.add_order_id_to_cartitem_table(@cart)
        @cart.destroy
        session[:cart_id] = nil
        format.html { redirect_to shopper_index_path, notice: "Order placed successfully. Thank you :D" }
        format.json { render :show, status: :created, location: @order }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @order.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /orders/1 or /orders/1.json
  def update
    respond_to do |format|
      if @order.update(order_params)
        format.html { redirect_to @order, notice: "Order was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @order }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @order.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /orders/1 or /orders/1.json
  def destroy
    @order.destroy!

    respond_to do |format|
      format.html { redirect_to orders_path, notice: "Order was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_order
      @order = Order.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def order_params
      params.expect(order: [ :name, :address, :email, :paytype ])
    end
end
