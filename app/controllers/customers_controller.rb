class CustomersController < ApplicationController
  def index
    @customers = Customer.all
  end

  def alphabetized
    @customers = Customer.where.not(full_name: nil).order(full_name: :asc).all
  end

  def missing_email
    @customers = Customer.where(email_address: "")
  end

  def article_params
    params.require(:customer).permit(:full_name, :phone_number, :email_address, :notes, :image)
  end
end
