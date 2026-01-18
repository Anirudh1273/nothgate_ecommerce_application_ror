require "rails_helper"

RSpec.describe PasswordsMailer, type: :mailer do
  describe "reset" do
    let(:user) { User.create(email_address: "mailer@test.com", password: "password") }
    let(:mail) { PasswordsMailer.reset(user) }

    it "renders the headers" do
      expect(mail.subject).to eq("Reset your password")
      expect(mail.to).to eq(["mailer@test.com"])
    end

    it "renders the body" do
      expect(mail.body.encoded).to match("reset your password")
    end
  end
end