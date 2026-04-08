require 'rails_helper'

RSpec.describe "Insights API", type: :request do
  before do
    Employee.create!(first_name: "A", last_name: "B", job_title: "Engineer", country: "India", salary: 30000)
    Employee.create!(first_name: "C", last_name: "D", job_title: "Engineer", country: "India", salary: 70000)
  end

  describe "GET /insights/country" do
    it "returns salary stats for a country" do
      get "/insights/country", params: { country: "India" }

      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)

      expect(data["min"].to_i).to eq(30000)
      expect(data["max"].to_i).to eq(70000)
    end
  end

  describe "GET /insights/job_title" do
    it "returns avg salary for job title" do
      get "/insights/job_title", params: {
        country: "India",
        job_title: "Engineer"
      }

      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)

      expect(data["average_salary"].to_f).to eq(50000.0)
    end
  end
end