class CreateServiceCategories < ActiveRecord::Migration[7.2]
  def change
    create_table :service_categories do |t|
      t.string :name, null: false
      t.text :description

      t.timestamps
    end

    add_index :service_categories, :name, unique: true
  end
end

