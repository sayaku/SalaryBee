class CreateEmployees < ActiveRecord::Migration[8.1]
  def change
    create_table :employees do |t|
      t.references :company, null: false, foreign_key: true
      t.string :name, null: false
      t.string :employee_number
      t.decimal :basic_salary, precision: 10, scale: 2, default: 0

      t.timestamps
    end
    add_index :employees, [ :company_id, :employee_number ]
  end
end
