class ServiceCategory < ApplicationRecord
  has_many :service_providers, dependent: :nullify

  validates :name, presence: true, uniqueness: true
end

