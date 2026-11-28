class Job < ApplicationRecord
  validates :title, :company, :salary, :region, presence: true
  validates :apply_url, presence: true, unless: :apply_email?
  validates :apply_email, presence: true, unless: :apply_url?
end
