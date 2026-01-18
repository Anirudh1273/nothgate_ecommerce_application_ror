require 'rails_helper'

RSpec.describe "Full Shopping Journey", type: :system do
  before do
    driven_by(:rack_test)
  end

  it "allows a user to sign up, shop, and checkout" do
    # 1. Setup Data
    product = Product.create!(name: "System Test Shirt", price: 25, description: "A cool shirt")
    
    # 2. Go to Home Page
    visit root_path
    expect(page).to have_content("Welcome to Northgate")
    
    # 3. Sign Up
    click_link "Sign In"
    click_link "Sign up now"
    
    fill_in "Email address", with: "newuser@example.com"
    fill_in "Password", with: "securepass123"
    fill_in "Confirm Password", with: "securepass123"
    click_button "Create Account"

    expect(page).to have_content("Welcome! You have signed up successfully")
    
    # 4. Add to Cart
    click_button "Add to Cart"
    expect(page).to have_content("System Test Shirt added to cart!")

    # 5. View Cart
    visit carts_show_path
    expect(page).to have_content("Your Shopping Cart")
    
    click_link "Checkout"

    # 6. Fill Checkout Form
    expect(page).to have_content("Checkout")
    
    fill_in "order_first_name", with: "System"
    fill_in "order_last_name", with: "User"
    fill_in "order_address", with: "123 Ruby Lane"
    
    click_button "Place Order"

    # 7. Verify Order Receipt
    expect(page).to have_content("Order Placed!")
    expect(page).to have_content("#")
    expect(page).to have_content("123 Ruby Lane")
    
    # 8. Verify Order History
    click_link "Orders"
    expect(page).to have_content("Your Orders")
    
    # FIX: Check for the Total Price instead of the Name
    # (Since the history page summary doesn't list individual items)
    expect(page).to have_content("$25.0")
  end
end