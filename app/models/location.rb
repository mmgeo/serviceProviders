class Location < ApplicationRecord
  has_many :service_providers, dependent: :destroy

  validates :name, presence: true
  validates :region, presence: true
end

