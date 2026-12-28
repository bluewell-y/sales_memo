require "rails_helper"

RSpec.describe Customer, type: :model do
  describe "バリデーション" do
    it "会社名があれば有効" do
      customer = build(:customer)
      expect(customer).to be_valid
    end

    it "会社名が空なら無効" do
      customer = build(:customer, name: "")
      expect(customer).not_to be_valid
      expect(customer.errors[:name]).to include("を入力してください")
    end

    it "ユーザーがいなければ無効" do
      customer = build(:customer, user: nil)
      expect(customer).not_to be_valid
    end
  end
end
