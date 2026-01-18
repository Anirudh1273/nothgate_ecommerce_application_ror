class ApplicationController < ActionController::Base
  include Authentication
  
  # Make these methods available to your HTML views
  helper_method :current_cart
  helper_method :current_user

  allow_browser versions: :modern
  
  private

  def current_cart
    # 1. Try to find an existing cart using the session ID
    # 2. If it doesn't exist (e.g., first visit), create a new Cart
    # 3. Store that new Cart's ID in the session
    @current_cart ||= Cart.find_by(id: session[:cart_id]) || create_cart
  end

  def create_cart
    cart = Cart.create
    session[:cart_id] = cart.id
    cart
  end

  def current_user
    # This logic safely finds the user. 
    # It checks the Rails 8 "Current" object first, then falls back to the session.
    if defined?(Current) && Current.respond_to?(:user)
      Current.user
    else
      @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
    end
  end
end