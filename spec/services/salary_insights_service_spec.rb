require 'rails_helper'

RSpec.describe SalaryInsightsService do
  describe ".country_stats" do
    before do
      Employee.create!(first_name: "A", last_name: "B", job_title: "Engineer", country: "India", salary: 30000)
      Employee.create!(first_name: "C", last_name: "D", job_title: "Engineer", country: "India", salary: 50000)
      Employee.create!(first_name: "E", last_name: "F", job_title: "Manager", country: "India", salary: 70000)
    end

    it "returns min, max, and avg salary for a country" do
      result = SalaryInsightsService.country_stats("India")

      expect(result[:min]).to eq(30000)
      expect(result[:max]).to eq(70000)
      expect(result[:avg].to_f).to eq(50000.0)
    end
  end

  describe ".job_title_avg" do
    before do
      Employee.create!(first_name: "A", last_name: "B", job_title: "Engineer", country: "India", salary: 40000)
      Employee.create!(first_name: "C", last_name: "D", job_title: "Engineer", country: "India", salary: 60000)
    end

    it "returns average salary for given job title and country" do
      avg = SalaryInsightsService.job_title_avg("India", "Engineer")

      expect(avg.to_f).to eq(50000.0)
    end
  end
end