class CustomersController < ApplicationController
  before_action :authenticate_user!
  def index
    @customers = current_user.customers.order(created_at: :desc)
  end

  def show
    @customer = current_user.customers.find(params[:id])
    @meetings = @customer.meetings.order(met_on: :desc)
  end
  
  def new
    @customer = current_user.customers.build
  end

  def create
    @customer = current_user.customers.build(customer_params)
    if @customer.save
      redirect_to customers_path, notice: "顧客を登録しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def customer_params
    params.require(:customer).permit(:name, :contact_name)
  end
end