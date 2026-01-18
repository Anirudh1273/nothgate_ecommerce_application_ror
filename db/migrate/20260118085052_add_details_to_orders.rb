class AddDetailsToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :first_name, :string
    add_column :orders, :last_name, :string
    add_column :orders, :address, :string
    add_column :orders, :delivery_date, :date
    add_column :orders, :comments, :text
  end
end
