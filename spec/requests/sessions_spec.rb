require 'rails_helper'

RSpec.describe "Sessions", type: :request do
  let!(:user) { User.create(email_address: "test@example.com", password: "password123") }

  describe "GET /session/new" do
    it "returns http success" do
      get new_session_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /session" do
    it "logs in with valid credentials" do
      post session_path, params: { email_address: user.email_address, password: "password123" }
      
      # CHANGE THIS LINE:
      expect(response).to redirect_to(root_path) 
      
      follow_redirect!
      expect(response.body).to include("Sign Out")
    end

    it "fails with invalid credentials" do
      post session_path, params: { email_address: user.email_address, password: "wrongpassword" }
      expect(response).to redirect_to(new_session_path)
      follow_redirect!
      expect(response.body).to include("Try another email address")
    end
  end

  describe "DELETE /session" do
    it "logs out the user" do
      # 1. Login first
      post session_path, params: { email_address: user.email_address, password: "password123" }
      
      # 2. Logout
      delete session_path
      expect(response).to redirect_to(new_session_path)
    end
  end
end