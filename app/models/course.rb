# frozen_string_literal: true

class Course < ApplicationRecord
  belongs_to :coding_class
  belongs_to :trimester
  has_many :enrollments
  has_many :lessons # Add this missing association

  delegate :title, to: :coding_class

  def student_name_list
    names_list = []
    enrollments.each do |enrollment|
      names_list << "#{enrollment.student.first_name} #{enrollment.student.last_name}"
    end
    names_list
  end

  def student_email_list
    email_list = []
    enrollments.each do |enrollment|
      email_list << enrollment.student.email.to_s
    end
    email_list
  end
end
