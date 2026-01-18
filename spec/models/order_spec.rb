require 'rails_helper'

RSpec.describe Order, type: :model do
  # Setup mock data
  let(:user) { User.create(email_address: "order@test.com", password: "password") }
  let(:cart) { Cart.create }
  # FIX: Create a product so line items can be valid
  let(:product) { Product.create(name: "Test Item", price: 10) } 
  
  # 1. Association Test
  it "belongs to a user" do
    association = Order.reflect_on_association(:user)
    expect(association.macro).to eq(:belongs_to)
  end

  # 2. Custom Method Test: add_line_items_from_cart
  describe "#add_line_items_from_cart" do
    it "moves items from cart to order" do
      # FIX: Include the 'product' here so the LineItem actually saves
      line_item = LineItem.create(cart: cart, product: product)
      
      # Ensure it actually saved before moving on
      expect(line_item.persisted?).to be true 
      
      order = Order.create(user: user)

      # Action: Run the method
      order.add_line_items_from_cart(cart)
      order.save

      # Verification: Reload item to check new status
      line_item.reload

      # It should NOT have a cart_id anymore
      expect(line_item.cart_id).to be_nil
      
      # It SHOULD have the order_id now
      expect(line_item.order_id).to eq(order.id)
    end
  end
end