# frozen_string_literal: true

class SubmissionsController < ApplicationController
  # GET /courses/:course_id/submissions/new
  def new
    @course = Course.find(params[:course_id])
    @submission = Submission.new

    # Only enrollments for this specific course
    @enrollments = @course.enrollments.includes(:student)

    # Only lessons for this specific course
    @lessons = @course.lessons.order(:lesson_number)
  end

  def create
    @course = Course.find(params[:course_id])
    @submission = Submission.new(submission_params)

    if @submission.save
      redirect_to course_path(@course), notice: 'Submission was successfully created.'
    else
      # Re-populate the dropdowns in case of validation errors
      @enrollments = @course.enrollments.includes(:student)
      @lessons = @course.lessons.order(:lesson_number)
      render :new
    end
  end

  # GET /submissions/1/edit
  def edit; end

  # PATCH/PUT /submissions/1 or /submissions/1.json
  def update; end

  private

  # Only allow a list of trusted parameters through.
  def submission_params
    params.require(:submission).permit(:lesson_id, :enrollment_id, :mentor_id, :review_result, :reviewed_at,
                                       :pull_request_url)
  end
end
