require 'rails_helper'

RSpec.describe User, type: :model do
  # 1. Validation Tests
  it "is valid with a valid email and password" do
    user = User.new(email_address: "test@example.com", password: "password123")
    expect(user).to be_valid
  end

  it "is invalid without a password" do
    user = User.new(email_address: "test@example.com", password: nil)
    expect(user).not_to be_valid
    expect(user.errors[:password]).to be_present
  end

  # 2. Business Logic (Normalization)
  it "normalizes the email address to lowercase and strips whitespace" do
    user = User.create(email_address: "  Anirudh@GMAIL.com  ", password: "password123")
    expect(user.reload.email_address).to eq("anirudh@gmail.com")
  end

  # 3. Association Tests
  it "can have many orders" do
    # We use 'reflect_on_association' to check relationships without creating data
    association = User.reflect_on_association(:orders)
    expect(association.macro).to eq(:has_many)
  end

  it "deletes associated orders when user is deleted" do
    user = User.create(email_address: "delete@test.com", password: "password")
    user.orders.create # Create an order for this user
    
    expect { user.destroy }.to change { Order.count }.by(-1)
  end
end