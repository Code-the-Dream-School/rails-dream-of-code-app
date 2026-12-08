# Question 1
Trimester.where(year: '2026') # find trimester id

# Loop through all coding classes and create entries in in Course
CodingClass.all.each do |cdc|
    Course.create(coding_class_id: cdc.id, trimester_id: 8, max_enrollment: 25)
end

# Question 2

# create student in database
Student.create(first_name: "Courage", last_name: "Dog", email: "ctcd@test.com") # id 51

# enroll student
Enrollment.create(course_id: 8, student_id: 51) # enrollment id: 91

# find how many mentees per mentor to find mentor with two students or less
MentorEnrollmentAssignment.group(:mentor_id).count #id 31 only has one mentee
MentorEnrollmentAssignment.find_by(id: 31) # mentor id 11

# Assign mentor to our new student
MentorEnrollmentAssignment.create(mentor_id: 11, enrollment_id: 91)

# Question 3 - describing project
# Since I am only using this course to learn Ruby, I doubt that I'll 
# actually go through and create a project (for the sake of time).

# That being said, I do want to work on a personal project at some point,
# and I'm thinking about creating an app where a user logs on, creates
# an account, and maybe embarks on a game-like or text-based adventure?
# Depending on what the rest of this course is like, maybe I'll flesh this
# idea out more!
