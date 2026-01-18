require 'rails_helper'

RSpec.describe "LineItems", type: :request do
  let!(:user) { User.create(email_address: "shopper@test.com", password: "password") }
  let!(:product) { Product.create(name: "Cool Shirt", price: 20) }

  before do
    post session_path, params: { email_address: user.email_address, password: "password" }
  end

  describe "POST /line_items" do
    it "adds an item to the cart" do
      expect {
        post line_items_path, params: { product_id: product.id }
      }.to change(LineItem, :count).by(1)

      expect(response).to redirect_to(products_path)
      follow_redirect!
      expect(response.body).to include("added to cart")
    end

    it "increments quantity if item exists" do
      # Add once
      post line_items_path, params: { product_id: product.id }
      item = LineItem.last
      expect(item.quantity).to eq(1)

      # Add again
      post line_items_path, params: { product_id: product.id }
      expect(item.reload.quantity).to eq(2)
    end
  end

  describe "PATCH /line_items/:id" do
    it "increases quantity" do
      # Create item manually
      post line_items_path, params: { product_id: product.id }
      item = LineItem.last

      patch line_item_path(item), params: { adjustment: "increase" }
      expect(item.reload.quantity).to eq(2)
    end

    it "decreases quantity" do
      post line_items_path, params: { product_id: product.id } # qty 1
      post line_items_path, params: { product_id: product.id } # qty 2
      item = LineItem.last

      patch line_item_path(item), params: { adjustment: "decrease" }
      expect(item.reload.quantity).to eq(1)
    end
  end

  describe "DELETE /line_items/:id" do
    it "removes the item from the cart" do
      # 1. Add item first
      post line_items_path, params: { product_id: product.id }
      item = LineItem.last
      
      # 2. Delete it
      expect {
        delete line_item_path(item)
      }.to change(LineItem, :count).by(-1)
      
      # 3. Expect redirect back to cart
      # We need to fetch the cart dynamically since the ID changes per test run
      cart = Cart.last
      expect(response).to redirect_to(cart_path(cart))
      follow_redirect!
      expect(response.body).to include("Item removed")
    end
  end
end