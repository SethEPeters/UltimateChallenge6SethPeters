class CustomersController < ApplicationController
  def index
  end

  def create
  end

  def show
    @customers = Customer.all
  end

  def article_params
    params.require(:customer).permit(:full_name, :phone_number, :email_address, :notes, :image)
  end
end
