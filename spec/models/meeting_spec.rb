require "rails_helper"

RSpec.describe Meeting, type: :model do
  describe "バリデーション" do
    it "訪問日とメモがあれば有効" do
      meeting = build(:meeting)
      expect(meeting).to be_valid
    end

    it "訪問日が空なら無効" do
      meeting = build(:meeting, met_on: nil)
      expect(meeting).not_to be_valid
      expect(meeting.errors[:met_on]).to include("を入力してください")
    end

    it "メモが空なら無効" do
      meeting = build(:meeting, raw_memo: "")
      expect(meeting).not_to be_valid
      expect(meeting.errors[:raw_memo]).to include("を入力してください")
    end

    it "完了フラグは最初は false" do
      meeting = build(:meeting)
      expect(meeting.next_action_done).to eq false
    end
  end

  describe ".open_actions" do
    let(:customer) { create(:customer) }

    it "未完了で、次の行動が入っているものだけを返す" do
      open_meeting = create(:meeting, customer: customer, next_action: "見積もりを送る")
      done_meeting = create(:meeting, customer: customer, next_action: "電話する", next_action_done: true)
      no_action_meeting = create(:meeting, customer: customer, next_action: "")

      expect(Meeting.open_actions).to contain_exactly(open_meeting)
    end
  end
end