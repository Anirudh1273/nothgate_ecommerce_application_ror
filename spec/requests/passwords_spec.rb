require 'rails_helper'

RSpec.describe "Passwords", type: :request do
  let!(:user) { User.create(email_address: "forgot@test.com", password: "password") }

  describe "GET /passwords/new" do
    it "shows the forgot password page" do
      get new_password_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /passwords" do
    it "sends a reset email if user exists" do
      post passwords_path, params: { email_address: user.email_address }
      expect(response).to redirect_to(new_session_path)
      expect(flash[:notice]).to include("Password reset instructions sent")
    end

    it "redirects safely even if user does not exist" do
      post passwords_path, params: { email_address: "nobody@test.com" }
      expect(response).to redirect_to(new_session_path)
    end
  end

  describe "GET /passwords/:token/edit" do
    it "shows reset form for valid token" do
      # Generate a valid token manually for the test
      token = user.password_reset_token
      get edit_password_path(token)
      expect(response).to have_http_status(:success)
    end

    it "redirects for invalid token" do
      get edit_password_path("fake_token")
      expect(response).to redirect_to(new_password_path)
      expect(flash[:alert]).to include("invalid or has expired")
    end
  end

  describe "PATCH /passwords/:token" do
    let(:token) { user.password_reset_token }

    it "updates password with valid matching passwords" do
      patch password_path(token), params: { password: "newpassword", password_confirmation: "newpassword" }
      expect(response).to redirect_to(new_session_path)
      expect(flash[:notice]).to include("Password has been reset")
      
      # Verify the database actually updated
      expect(user.reload.authenticate("newpassword")).to be_truthy
    end

    it "fails if passwords do not match" do
      patch password_path(token), params: { password: "newpassword", password_confirmation: "mismatch" }
      expect(response).to redirect_to(edit_password_path(token))
      expect(flash[:alert]).to include("Passwords did not match")
    end
  end
end