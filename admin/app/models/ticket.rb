class Ticket < ApplicationRecord
  belongs_to :event
  has_many :purchases, dependent: :destroy
end
