require 'rails_helper'

RSpec.describe "Employees API", type: :request do
  let!(:employee) do
    Employee.create!(
      first_name: "John",
      last_name: "Doe",
      job_title: "Engineer",
      country: "India",
      salary: 50000
    )
  end

  describe "GET /employees" do
    it "returns all employees" do
      get "/employees"

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).length).to eq(1)
    end
  end

  describe "GET /employees/:id" do
    it "returns a single employee" do
      get "/employees/#{employee.id}"

      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)

      expect(data["first_name"]).to eq("John")
    end
  end

  describe "POST /employees" do
    it "creates a new employee" do
      params = {
        employee: {
          first_name: "Jane",
          last_name: "Smith",
          job_title: "Manager",
          country: "USA",
          salary: 80000
        }
      }

      post "/employees", params: params

      expect(response).to have_http_status(:ok)
      expect(Employee.count).to eq(2)
    end
  end

  describe "PUT /employees/:id" do
    it "updates an employee" do
      put "/employees/#{employee.id}", params: {
        employee: { salary: 60000 }
      }

      expect(response).to have_http_status(:ok)
      expect(employee.reload.salary).to eq(60000)
    end
  end

  describe "DELETE /employees/:id" do
    it "deletes the employee" do
      delete "/employees/#{employee.id}"

      expect(response).to have_http_status(:no_content)
      expect(Employee.count).to eq(0)
    end
  end
end