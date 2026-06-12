class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email])
    # if suer exists, call authenticate; otherwise return nil
    # = if user && user.authenticate(params[:password])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      session[:cart_id] = nil  # clear guest cart so user's own cart loads
      if user.admin
        redirect_to products_path, notice: "Welcome Admin: #{user.name}!"
      else
        redirect_to shopper_path, notice: "Welcome back, #{user.name}!"
      end
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    session[:user_id] = nil
    session[:cart_id] = nil
    redirect_to login_path, notice: "You have successfully logged out."
  end
end
