class Customer < ApplicationRecord
  belongs_to :user
  has_many :meetings, dependent: :destroy

  validates :name, presence: true
end
