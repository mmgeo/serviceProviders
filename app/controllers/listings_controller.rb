class ListingsController < ApplicationController
  def index
    @locations = Location.includes(service_providers: :service_category).order(:name)
    @service_categories = ServiceCategory.order(:name)
  end
end

