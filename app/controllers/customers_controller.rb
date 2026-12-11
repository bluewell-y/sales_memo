class CustomersController < ApplicationController
  before_action :authenticate_user!
  def index
    @customers = current_user.customers.order(created_at: :desc)
  end
end