#  ------------------------------------------------------------------------------------------
#  Angel Cruz 
#  Ruby on Rails Course: Lesson 1 Assignment 
#  Note: Please let me know if there are any shortcuts or any feedback on 
#        code! Even though it is simple, I would appreciate any improvements!
#  ------------------------------------------------------------------------------------------

#  Question 1: Collect emails for students in current Intro course
#  Answer: 41, juliana.mitchell@moore.example
#          42, jordan@vandervort.test

puts "\nQuestion 1: "

intro_25_students = Enrollment.where(course_id: 5)

intro_25_students.limit(2).each do |enrollment|
  puts "#{enrollment.student.id}, #{enrollment.student.email}"
end


#  ------------------------------------------------------------------------------------------

#  Question 2: Email all mentors who have not assigned a final grade
#  Answer: 25, deeann@schinner.test
#          26, bryon@botsford-quigley.example

puts "\nQuestion 2: "

incomplete_students = Enrollment.where(course_id: 5, final_grade: nil)

incomplete_mentors = MentorEnrollmentAssignment.where(Enrollment_id: incomplete_students)

incomplete_mentors.limit(2).each do |mentor_enrollment_assignments|
  puts "#{mentor_enrollment_assignments.mentor.id}, #{mentor_enrollment_assignments.mentor.email}"
end

puts "\n"


#  ------------------------------------------------------------------------------------------