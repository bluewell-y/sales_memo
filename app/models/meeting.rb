class Meeting < ApplicationRecord
  belongs_to :customer

  validates :met_on, :raw_memo, presence: true
end
