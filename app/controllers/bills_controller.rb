class BillsController < ApplicationController
  def new
    @denominations = Denomination.order(value: :desc)
    @products = Product.order(:product_code)
  end

  def create
    ActiveRecord::Base.transaction do
      total_without_tax = 0
      total_tax = 0
      items_data = []

      params[:products].each do |item|
        next if item[:product_code].blank?

        product = Product.find_by!(product_code: item[:product_code])
        quantity = item[:quantity].to_i

        raise ActiveRecord::Rollback, "Insufficient stock" if product.stock < quantity

        purchase_price = product.price * quantity
        tax_amount = (purchase_price * product.tax_percentage) / 100
        total_price = purchase_price + tax_amount

        product.update!(stock: product.stock - quantity)

        total_without_tax += purchase_price
        total_tax += tax_amount

        items_data << {
          product: product,
          quantity: quantity,
          purchase_price: purchase_price,
          tax_amount: tax_amount,
          total_price: total_price
        }
      end

      net_total = total_without_tax + total_tax
      rounded_total = net_total.floor
      paid_amount = params[:paid_amount].to_f
      if paid_amount < net_total
        raise ActiveRecord::Rollback, "Paid amount is less than bill total"
      end
      balance_amount = paid_amount - rounded_total

      purchase = Purchase.create!(customer_email: params[:customer_email], total_amount: net_total, paid_amount: paid_amount, balance_amount: balance_amount)

      items_data.each do |item|
        PurchaseItem.create!(purchase: purchase, product: item[:product], quantity: item[:quantity],
          price_per_unit: item[:product].price, tax_amount: item[:tax_amount], total_price: item[:total_price])
      end

      UserMailer.invoice_email(purchase).deliver_now
      redirect_to bill_path(purchase)
    end
  end

  def show
    @purchase = Purchase.includes(purchase_items: :product).find(params[:id])
    @change = calculate_balance_denominations(@purchase.balance_amount)
  end

  private

  def calculate_balance_denominations(balance)
    remaining = balance.to_i
    result = {}

    Denomination.order(value: :desc).each do |d|
      count = remaining / d.value
      next if count.zero?

      result[d.value] = count
      remaining -= d.value * count
    end

    result
  end
end
