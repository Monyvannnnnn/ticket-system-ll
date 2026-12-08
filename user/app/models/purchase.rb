class Purchase < ApplicationRecord
  belongs_to :ticket
  validates :quantity, numericality: { greater_than: 0 }
end
