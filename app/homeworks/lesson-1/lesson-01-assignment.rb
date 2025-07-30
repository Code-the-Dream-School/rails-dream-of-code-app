##### Task 1: Collect emails for students in the current Intro course

Student.joins(enrollments: { course: %i[coding_class trimester] })
       .where(
         coding_classes: { title: 'Intro to Programming' },
         trimesters: { term: 'Spring', year: 2025 }
       )
       .limit(2)
       .distinct
       .pluck(:id, :email)

# Result
# => [[41, "sherly@beer-bechtelar.test"], [42, "vilma_watsica@kuhic.example"]]

##### Task 2: Email all mentors who have not assigned a final grade

course = Course.joins(:coding_class, :trimester)
               .where(coding_classes: { title: 'Intro to Programming' })
               .where(trimesters: { term: 'Spring', year: 2025 })
               .first

mentors = Mentor
          .where(
            id: MentorEnrollmentAssignment
              .joins(:enrollment)
              .where(enrollments: { course_id: course.id, final_grade: nil })
              .select(:mentor_id)
              .limit(2)
              .distinct
          )
          .pluck(:id, :email)

if mentors.any?
  mentors.each { |id, email| puts "#{id}, #{email}" }
else
  puts 'All mentors have assigned final grades'
end
# Result
# 25, ezra_bashirian@gorczany.example
# 26, maxwell@ziemann-donnelly.test
# => [[25, "ezra_bashirian@gorczany.example"], [26, "maxwell@ziemann-donnelly.test"]]

###### The GradeReminder module, given the parameters (title, term, year),
###### locates the course and returns a JSON list of mentors (name and email)
###### who haven’t submitted a final grade;
###### if the parameters are invalid, it returns a JSON error response.

class Course < ApplicationRecord
  has_many :enrollments
  belongs_to :coding_class
  belongs_to :trimester

  scope :by_title_and_term, lambda { |title, term, year|
    joins(:coding_class, :trimester)
      .where(coding_classes: { title: title }, trimesters: { term: term, year: year })
  }
end

class Mentor < ApplicationRecord
  has_many :mentor_enrollment_assignments
end

class MentorEnrollmentAssignment < ApplicationRecord
  belongs_to :mentor
  belongs_to :enrollment
end

class Enrollment < ApplicationRecord
  belongs_to :course
  has_many :mentor_enrollment_assignments
end

module GradeReminder
  class << self
    def list_mentors_without_grades(course_title:, term:, year:)
      validate_parameters(course_title, term, year)

      course = find_course(course_title, term, year)
      return error_response('Course not found') unless course

      mentors = find_ungraded_mentors(course)
      success_response(mentors, course)
    rescue StandardError => e
      error_response(e.message)
    end

    private

    def validate_parameters(title, term, year)
      raise ArgumentError, 'Course title is required' if title.blank?
      raise ArgumentError, 'Term is required' if term.blank?
      raise ArgumentError, 'Year is required' if year.blank?
    end

    def find_course(title, term, year)
      Course.by_title_and_term(title, term, year).first
    end

    def find_ungraded_mentors(course)
      Mentor.joins(mentor_enrollment_assignments: { enrollment: :course })
            .where(enrollments: { course_id: course.id, final_grade: nil })
            .distinct
            .select(:id, :first_name, :last_name, :email)
    end

    def success_response(mentors, course)
      JSON.generate(
        {
          course_info: {
            title: course.coding_class.title,
            term: course.trimester.term,
            year: course.trimester.year
          },
          mentors: mentors.map do |m|
            {
              full_name: "#{m.first_name} #{m.last_name}",
              email: m.email
            }
          end,
          status: 'success'
        }
      )
    end

    def error_response(message)
      JSON.generate(
        {
          error: {
            message: message,
            details: 'Verify course parameters'
          },
          status: 'error'
        }
      )
    end
  end
end

if __FILE__ == $0
  # Example usage:

  result = GradeReminder.list_mentors_without_grades(
    course_title: 'Intro to Programming',
    term: 'Spring',
    year: '2025'
  )
  puts result
  result_error = GradeReminder.list_mentors_without_grades(
    course_title: '',
    term: 'Spring',
    year: '2025'
  )
  puts result_error
end

#  Results
# {"course_info":{"title":"Intro to Programming","term":"Spring","year":"2025"},"mentors":[{"full_name":"Taylor Gusikowski","email":"ezra_bashirian@gorczany.example"},{"full_name":"Randy Jenkins","email":"maxwell@ziemann-donnelly.test"},{"full_name":"Eduardo Roberts","email":"milo@kovacek.example"}],"status":"success"}
# {"error":{"message":"Course title is required","details":"Verify course parameters"},"status":"error"}
