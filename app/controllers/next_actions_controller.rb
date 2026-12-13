class NextActionsController < ApplicationController
  def index
    @meetings = current_user.meetings
                            .where(next_action_done: false)
                            .where.not(next_action: [nil, ""])
                            .includes(:customer)
                            .order(:next_action_due_on)
  end
end
