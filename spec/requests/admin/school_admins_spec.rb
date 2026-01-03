require 'rails_helper'

RSpec.describe "Admin::SchoolAdmins", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/admin/school_admins/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /new" do
    it "returns http success" do
      get "/admin/school_admins/new"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    it "returns http success" do
      get "/admin/school_admins/create"
      expect(response).to have_http_status(:success)
    end
  end

end
