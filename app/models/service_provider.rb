class ServiceProvider < ApplicationRecord
  belongs_to :location
  belongs_to :service_category

  validates :name, presence: true
  validates :contact_number, presence: true
end

