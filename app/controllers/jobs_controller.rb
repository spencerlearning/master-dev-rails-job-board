class JobsController < ApplicationController
  def index
    @jobs = Job.all
  end

  def show
    @job = Job.find(params[:id])
  end

  def new
    @job = Job.new
  end

  def create
    @job = Job.new(job_params)
    if @job.save
      redirect_to @job, notice: "Your job was posted successfully"
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def job_params
    # Strong parameters
    allowed_attributes = [
      :title, :company, :salary, :region, :apply_url, :apply_email
    ]
    # allowed_attributes += [] if Current.user&.admin?
    params.expect(job: allowed_attributes)
  end
end
