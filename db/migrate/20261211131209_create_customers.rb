class CreateCustomers < ActiveRecord::Migration[7.1]
  def change
    create_table :customers do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.string :contact_name

      t.timestamps
    end
  end
end
