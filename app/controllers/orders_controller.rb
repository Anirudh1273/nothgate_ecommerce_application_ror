class OrdersController < ApplicationController
  # Ensure only logged-in users can checkout
  # (If your ApplicationController is secure-by-default, this line isn't strictly needed)
  
  def index
    @orders = current_user.orders.order(created_at: :desc)
  end

  # 1. ADDED THIS METHOD: Finds the order so the Receipt page can show it
  def show
    @order = Order.find(params[:id])
  end

  def new
    @order = Order.new
  end

  def create
    @order = current_user.orders.new(order_params)
    
    # Calculate Total Price from Cart
    if current_cart.line_items.any?
      cart_total = current_cart.line_items.sum { |item| item.product.price * item.quantity }
      @order.total_price = cart_total
    else
      @order.total_price = 0 # Fallback safety
    end

    # Generate Random Delivery Date
    @order.delivery_date = Date.today + rand(1..7).days

    if @order.save
      # Empty the cart after successful order
      current_cart.line_items.destroy_all
      
      redirect_to order_path(@order), notice: "Order placed successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def order_params
      params.require(:order).permit(:first_name, :last_name, :address, :delivery_date, :comments)
    end
end