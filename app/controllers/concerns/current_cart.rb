module CurrentCart
    extend ActiveSupport::Concern

    def set_cart
        if session[:user_id]
            # logged-in user --> find or create their own cart
            @cart = Cart.find_or_create_by(user_id: session[:user_id])
            session[:cart_id] = @cart.id
        else
            # guest --> use session-based cart
            begin
                @cart = Cart.find(session[:cart_id])
            rescue ActiveRecord::RecordNotFound
                @cart = Cart.create
                session[:cart_id] = @cart.id
            end
        end
    end
end
