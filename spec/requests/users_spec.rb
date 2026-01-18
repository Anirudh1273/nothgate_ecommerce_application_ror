require 'rails_helper'

RSpec.describe "Users", type: :request do
  describe "POST /users" do
    it "fails to create account with invalid data" do
      # Attempt to sign up with an empty email
      post users_path, params: { user: { email_address: "", password: "password" } }
      
      # Expect the app to refuse (422 Unprocessable Content)
      # We use :unprocessable_content to fix the deprecation warning
      expect(response).to have_http_status(:unprocessable_content) 
    end
  end
end