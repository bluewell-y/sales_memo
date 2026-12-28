FactoryBot.define do
  factory :customer do
    user
    name { "サンプル運送株式会社" }
    contact_name { "田中" }
  end
end
