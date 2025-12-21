class PurchasesController < ApplicationController
  def index
    @purchases = Purchase.where(customer_email: params[:email]).order(created_at: :desc)
  end

  def show
    @purchase = Purchase.includes(purchase_items: :product).find(params[:id])
  end
end
