class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  # Using `dependent: :nullify` means when user is deleted
  # their jobs are kept but without an associated user.
  # If we use `dependent: :destroy` then when user is deleted
  # all their jobs are also deleted.
  has_many :jobs, dependent: :nullify

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
