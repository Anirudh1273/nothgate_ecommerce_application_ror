class Order < ApplicationRecord
  belongs_to :user
  has_many :line_items, dependent: :destroy

  # Transfer items from cart to order
  def add_line_items_from_cart(cart)
    cart.line_items.each do |item|
      item.cart_id = nil # Remove from cart
      line_items << item # Add to this order
    end
  end
end