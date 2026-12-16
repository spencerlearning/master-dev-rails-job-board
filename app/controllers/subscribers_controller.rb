class SubscribersController < ApplicationController
  allow_unauthenticated_access

  def create
    # first_or_create performs a conditional database operation:
    # it first searches for a record matching the where conditions,
    # and if found, returns that existing record. If no matching
    # record exists, it creates a new record with those attributes.
    #  This is useful for ensuring only one record exists with
    #  specific attributes, such as preventing duplicate emails.

    Subscriber.where(subscriber_params).first_or_create
  end

  private

  def subscriber_params
    params.expect(subscriber: [ :email ])
  end
end
