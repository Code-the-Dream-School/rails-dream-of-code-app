# frozen_string_literal: true

module Api
  module V1
    class EnrollmentsController < ApplicationController
      def index
        # Get the course from the params
        course = Course.find(params[:course_id])

        # Get all enrollments for this course
        enrollments = Enrollment.where(course_id: course.id).includes(:student)

        # Build the enrollments array by looping through each enrollment
        enrollments_array = []
        enrollments.each do |enrollment|
          enrollments_array << {
            id: enrollment.student.id,
            first_name: enrollment.student.first_name,
            last_name: enrollment.student.last_name,
            email: enrollment.student.email
          }
        end

        # Build the response hash
        enrollments_hash = {
          enrollments: enrollments_array
        }

        render json: enrollments_hash, status: :ok
      end
    end
  end
end
