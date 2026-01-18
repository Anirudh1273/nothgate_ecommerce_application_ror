class LineItemsController < ApplicationController
  def create
    product = Product.find(params[:product_id])
    @line_item = current_cart.line_items.find_or_initialize_by(product: product)
    
    # Increase quantity if item is already in cart, else set to 1
    @line_item.quantity = (@line_item.quantity || 0) + 1

    if @line_item.save
      redirect_to products_path, notice: "#{product.name} added to cart!"
    else
      redirect_to products_path, alert: "Could not add item."
    end
  end
  
  def update
    @line_item = LineItem.find(params[:id])
    if params[:adjustment] == "increase"
      @line_item.quantity += 1
    elsif params[:adjustment] == "decrease" && @line_item.quantity > 1
      @line_item.quantity -= 1
    end
    @line_item.save
    redirect_to cart_path(current_cart)
  end

  # Remove item from cart
  def destroy
    @line_item = LineItem.find(params[:id])
    @line_item.destroy
    redirect_to cart_path(current_cart), notice: "Item removed from cart."
  end
end