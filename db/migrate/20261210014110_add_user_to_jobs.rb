class AddUserToJobs < ActiveRecord::Migration[8.1]
  def change
    # Changed default `null: false` to true
    add_reference :jobs, :user, null: true, foreign_key: true
  end
end
