class Subscriber < ApplicationRecord
  validates :email, presence: true

  generates_token_for :unsubscribe
end
