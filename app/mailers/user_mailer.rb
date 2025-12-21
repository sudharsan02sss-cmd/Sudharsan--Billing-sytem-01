class UserMailer < ApplicationMailer
	default from: 'no-reply@billingapp.com'

  def invoice_email(purchase)
    @purchase = purchase
    mail(
      to: @purchase.customer_email,
      subject: "Invoice ##{@purchase.id}"
    )
  end
end
