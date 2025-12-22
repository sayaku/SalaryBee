class Employee < ApplicationRecord
  belongs_to :company

  validates :name, presence: true
  validates :company, presence: true
  validates :basic_salary, numericality: { greater_than_or_equal_to: 0 }
  validates :employee_number, uniqueness: { scope: :company_id }, allow_blank: true
end
