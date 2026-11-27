class Job < ApplicationRecord
  validates :title, :company, :salary, :region, presence: true
  validate :apply_url, presence: true, unless: :apply_email?
  validate :apply_email, presence: true, unless: :apply_url?
end
