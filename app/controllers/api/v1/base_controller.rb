class Api::V1::BaseController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :authenticate_user_from_token!

  private

  def authenticate_user_from_token!
    # Simple token-based auth for demonstration or session-based for now
    # Since we are using Devise, we can use simple_token_authentication gem or manual check
    # For this assignment, we'll assume basic auth or session if logged in
    authenticate_user!
  end
end
