class CreateServiceProviders < ActiveRecord::Migration[7.2]
  def change
    create_table :service_providers do |t|
      t.string :name, null: false
      t.string :contact_number, null: false
      t.string :service_area
      t.references :location, null: false, foreign_key: true
      t.references :service_category, null: false, foreign_key: true

      t.timestamps
    end

    add_index :service_providers, :contact_number
  end
end

