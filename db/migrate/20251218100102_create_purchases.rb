class CreatePurchases < ActiveRecord::Migration[7.2]
  def change
    create_table :purchases do |t|
      t.string :customer_email
      t.float :total_amount
      t.float :paid_amount
      t.float :balance_amount

      t.timestamps
    end
  end
end
