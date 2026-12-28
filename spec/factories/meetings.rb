FactoryBot.define do
  factory :meeting do
    customer
    met_on { Date.current }
    raw_memo { "配送車が足りない" }
  end
end
