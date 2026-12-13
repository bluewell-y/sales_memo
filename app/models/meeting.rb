class Meeting < ApplicationRecord
  belongs_to :customer

  validates :met_on, :raw_memo, presence: true

  scope :open_actions, -> { where(next_action_done: false).where.not(next_action: [nil, ""]) }
end
