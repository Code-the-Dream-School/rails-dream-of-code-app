#TASK 1
CodingClass.find_by({ title: 'Intro to Programming'})             #yield id: 1
Trimester.find_by(year: '2025', term: 'Spring')                   #yield id: 5
spring_courses = Course.where(trimester_id: 5) 
spring_courses.each { |course| puts course.coding_class.title }   #yield id: 1
Course.where(trimester_id: 5, coding_class_id: 1)                 #yield id: 5
spring_students = Enrollment.where(course_id: 5)
spring_students.each {|student| puts student}
Student.find_by({ id: 41}) 
#student_id: 41, student_email: freeda_shanahan@morissette.test
Student.find_by({ id: 50})
#student_id: 50, student_email: bertram@zieme.example

#TASK 2
CodingClass.find_by({title: 'Intro to Programming'})                #yield id: 1
Trimester.find_by(year: '2025', term: 'Spring')                     #yield id: 5
Course.where(trimester_id: 5, coding_class_id: 1)                   #yield id: 5
missing_grades = Enrollment.where(course_id: 5, final_grade: nil)   #yield ids: 73, 76, 79
MentorEnrollmentAssignment.find_by(enrollment_id: 73)               #yield id: 25
Mentor.find_by(id: 25)  
#mentor_id: 25, mentor_email: cathy@kuhlman-gutmann.example
MentorEnrollmentAssignment.find_by(enrollment_id: 76)               #yield id: 26
Mentor.find_by(id: 26) 
#mentor_id: 26, mentor_email: juan@tromp.test