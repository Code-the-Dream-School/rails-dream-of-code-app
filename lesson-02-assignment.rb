#QUESTION 1

class_ids = CodingClass.class_ids
class_ids.each {|class_id|
    Course.create(coding_class_id: class_id, trimester_id: '8', max_enrollment: '25')}

#QUESTION 2
Student.create(first_name: "Juno", last_name: "Hoslow", email: "fake@test.com")
Enrollment.create(course_id: '36', student_id: '51')
MentorEnrollmentAssignment.create(mentor_id: '31', enrollment_id: '91')

#QUESTION 3

#I would like to create an app which is similar to iNaturalist. 
#Who are the users of this app?
    #The users of this app are nature enthusiasts hoping to learn more about the flora and
    #fauna around them. There is only 1 type of user account, all with the same roles and
    #features available to them.
#What are the core user scenarios/features of your app?
    #Users can record sightings of plants and animals they have encountered. 
        #Info associated with these records are: Common name, scientific name, images,
        #age(juvenile/adult), sex, place spotted, rarity of specimen.
        #Users may submit/edit/delete records to their own account.
        #Users may comment on postings from other users.


#QUESTION 4

#The tables associated with this application might be:
    #-Species (columns for: Common name, scientific name). 
        #This table is related to: Sightings
    #-Traits  (columns for: sex id, age id, rarity id)
        #This table is related to: Sightings
    #-Locations (columns for: state, city)
        #This table is related to Sightings
    #-Users (columns for: username, email)
        #This table is ralated to Sightings and Comments
    #-Sightings (columns for: user id, species id, traits id, location id)
        #This table is related to Users, Species, Traits, and Locations
    #-Comments (columns for: user id, comment content)
        #This table is related to Users