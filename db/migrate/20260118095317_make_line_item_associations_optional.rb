class MakeLineItemAssociationsOptional < ActiveRecord::Migration[8.1]
  def change
    # Allow order_id to be null (when item is in the cart)
    change_column_null :line_items, :order_id, true
    
    # Allow cart_id to be null (when item has been moved to an order)
    change_column_null :line_items, :cart_id, true
  end
end
