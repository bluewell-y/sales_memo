class HomeController < ApplicationController
  before_action :authenticate_user!
  def index
    open_actions = current_user.meetings.open_actions
    @open_count = open_actions.count
    @overdue_count = open_actions.where(next_action_due_on: ...Date.current).count
    @customer_count = current_user.customers.count
  end
end
