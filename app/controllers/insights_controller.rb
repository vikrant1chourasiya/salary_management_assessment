class InsightsController < ApplicationController
  def country
    render json: SalaryInsightsService.country_stats(params[:country])
  end

  def job_title
    avg = SalaryInsightsService.job_title_avg(params[:country], params[:job_title])
    render json: { average_salary: avg }
  end
end
