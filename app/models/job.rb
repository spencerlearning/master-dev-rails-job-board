class Job < ApplicationRecord
  # The `optional: true` allows a job to be valid
  # without an associated user. We need it because of
  # the `has_many :jobs, dependent: :nullify` in User model
  belongs_to :user, optional: true

  has_rich_text :description

  scope :weekly_summary, -> { where(created_at: 1.week.ago..) }

  after_create_commit -> { broadcast_action_later_to :jobs, action: :prepend, target: :jobs }
  after_update_commit -> { broadcast_replace_later }
  after_destroy_commit -> { broadcast_remove }

  validates :title, :company, :salary, :region, presence: true
  # validates :apply_url, presence: true, unless: :apply_email?
  # validates :apply_email, presence: true, unless: :apply_url?
  validate :has_apply_method

  def has_apply_method
    unless apply_url? || apply_email?
      errors.add(:base, "Please provide an apply URL or email")
    end
  end

  def to_param
    [ id, title, "at", company ].join("-").parameterize
  end

  def owner?
    user_id? && user == Current.user
  end
end
