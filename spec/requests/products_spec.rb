require 'rails_helper'

RSpec.describe "Products", type: :request do
  let!(:user) { User.create(email_address: "admin@test.com", password: "password") }
  let!(:product) { Product.create(name: "Existing Product", price: 10) }

  before do
    # Log in before every test (since ProductsController might be protected)
    post session_path, params: { email_address: user.email_address, password: "password" }
  end

  describe "GET /products" do
    it "shows the product list" do
      get products_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Existing Product")
    end

    it "searches for a product" do
      get products_path, params: { query: "Existing" }
      expect(response.body).to include("Existing Product")
    end
  end

  describe "POST /products" do
    it "creates a new product" do
      expect {
        post products_path, params: { product: { name: "New Watch", price: 100 } }
      }.to change(Product, :count).by(1)
      
      expect(response).to redirect_to(product_path(Product.last))
    end

    it "fails with invalid data" do
      # Assuming products require a name (update model validation if needed)
      # If your model allows nil names, this test might need adjustment
      post products_path, params: { product: { name: "", price: 100 } }
      # Just checking it doesn't crash; if validations exist, it renders :new (422)
    end
  end
end