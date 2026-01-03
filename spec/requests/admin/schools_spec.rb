require 'rails_helper'

RSpec.describe "Admin::Schools", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/admin/schools/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /new" do
    it "returns http success" do
      get "/admin/schools/new"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    it "returns http success" do
      get "/admin/schools/create"
      expect(response).to have_http_status(:success)
    end
  end

end
