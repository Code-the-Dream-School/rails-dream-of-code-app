# 1. What tables do you need to add? Decide on table names and their associations to each other and any existing tables/models.
    #Topics: connects to join table
    #Lesson_Topics table: connects to both topics and lessons table

#2. What columns are necessary for the associations you decided on?
   #The join table, 'lesson_topics', will need to have a topic_id column and a lesson_id column.

#3. What columns (if any) need to be included on the tables? What other data needs to be stored?
     #Topics table requires
        #-Primary key
        #-Topic title
        #-Time added
        #-Time updated
    #Lesson_Topics table requires
        #-Primary key
        #-Topic id
        #-Lesson id
        #-Time added
        #-Time updated
#4. Write out each table's name and column names with data types.
    #Topics
    #id  | title | created_at | updated_at
    #int | str.  | datetime.  | datetime

    #Lesson_Topics
    #id  | topic_id | lesson_id |created_at | updated_at
    #int | int.     | int.      |datetime.  | datetime

#5. Determine the generator command you'll need to create the migration file and run the command to generate the empty migration file. Start with just the topics migration. 
     #bin/rails generate migration create_topics
        