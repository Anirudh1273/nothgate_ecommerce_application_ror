require 'rails_helper'

RSpec.describe "Carts", type: :request do
  let!(:user) { User.create(email_address: "cart@test.com", password: "password") }
  let!(:product) { Product.create(name: "Test Item", price: 50) }

  before do
    post session_path, params: { email_address: user.email_address, password: "password" }
  end

  describe "GET /carts/show" do
    it "shows the user's cart" do
      # 1. Add item to create a cart
      post line_items_path, params: { product_id: product.id }
      cart_id = session[:cart_id] # This might not be accessible in request specs directly
      
      # Instead, we just assume the controller finds the cart correctly via current_cart
      # We just hit the 'show' route. Since current_cart logic is in controller, 
      # we need to know the ID.
      # For test simplicity, let's grab the Cart from the database
      cart = Cart.last
      
      get cart_path(cart)
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Test Item")
    end
  end

  describe "DELETE /carts/:id" do
    it "empties the cart" do
      post line_items_path, params: { product_id: product.id }
      cart = Cart.last

      delete cart_path(cart)
      expect(Cart.exists?(cart.id)).to be_falsey # It should be deleted
      expect(response).to redirect_to(products_path)
    end
  end
end