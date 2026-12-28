class MeetingsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_customer

  def new
    @meeting = @customer.meetings.build(met_on: Date.current)
  end

  def create
    @meeting = @customer.meetings.build(meeting_params)
    if @meeting.save
      redirect_to customer_path(@customer), notice: "商談メモを登録しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def organize
    @meeting = @customer.meetings.build(meeting_params)
    if @meeting.raw_memo.blank?
      @meeting.errors.add(:base, "メモを入力してから「AIで整理」を押してください。")
    else
      begin
        result = MemoOrganizer.new(@meeting.raw_memo).call
        @meeting.assign_attributes(result)
      rescue MemoOrganizer::Error => e
        @meeting.errors.add(:base, e.message)
      end
    end
    render :new
  end

  def complete
    @meeting = @customer.meetings.find(params[:id])
    @meeting.update(next_action_done: true)
    redirect_to next_actions_path, notice: "「#{@meeting.next_action}」を完了にしました。"
  end

  private

  def set_customer
    @customer = current_user.customers.find(params[:customer_id])
  end

  def meeting_params
    params.require(:meeting).permit(:met_on, :raw_memo, :issue, :proposal, :next_action, :next_action_due_on)
  end
end
