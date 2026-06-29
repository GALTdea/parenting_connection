require "rails_helper"

RSpec.describe "/setup", type: :request do
  let(:user) { create(:user, :admin) }

  before { sign_in user }

  describe "GET /setup/edit" do
    it "renders the admin sidebar shell" do
      get edit_setup_url

      expect(response).to be_successful
      expect(response.body).to include("drawer-side")
      expect(response.body).to include("Setup")
      expect(response.body).to include("Spaces")
    end
  end
end
