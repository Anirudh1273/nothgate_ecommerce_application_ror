require 'rails_helper'

RSpec.describe LineItem, type: :model do
  it "can belong to a cart (optional)" do
    association = LineItem.reflect_on_association(:cart)
    expect(association.macro).to eq(:belongs_to)
    expect(association.options[:optional]).to be true
  end

  it "can belong to an order (optional)" do
    association = LineItem.reflect_on_association(:order)
    expect(association.macro).to eq(:belongs_to)
    expect(association.options[:optional]).to be true
  end

  it "belongs to a product" do
    association = LineItem.reflect_on_association(:product)
    expect(association.macro).to eq(:belongs_to)
  end
end