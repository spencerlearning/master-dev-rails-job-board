class SubscriberMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.subscriber_mailer.weekly_summary.subject
  #
  def weekly_summary
    @greeting = "Hi"

    mail to: "to@example.org"
  end
end
