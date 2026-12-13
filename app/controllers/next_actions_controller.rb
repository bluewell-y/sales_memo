class NextActionsController < ApplicationController
  def index
    @meetings = current_user.meetings
                            .open_actions
                            .includes(:customer)
                            .order(:next_action_due_on)
  end
end
