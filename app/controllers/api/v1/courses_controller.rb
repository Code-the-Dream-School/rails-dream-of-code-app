# frozen_string_literal: true

module Api
  module V1
    class CoursesController < ApplicationController
      def index
        current_trimester = Trimester.where('start_date <= ? AND end_date >= ?', Date.today, Date.today).first

        courses = current_trimester ? Course.where(trimester_id: current_trimester.id) : []

        courses_array = []
        courses.each do |course|
          courses_array << {
            id: course.id,
            title: course.coding_class.title,
            application_deadline: course.trimester.application_deadline,
            start_date: course.trimester.start_date,
            end_date: course.trimester.end_date
          }
        end

        courses_hash = {
          courses: courses_array
        }

        render json: courses_hash, status: :ok
      end
    end
  end
end
