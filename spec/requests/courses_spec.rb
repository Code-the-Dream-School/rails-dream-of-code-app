require 'rails_helper'

RSpec.describe 'Courses', type: :request do
  describe 'GET /courses/:id' do
    before do
        coding_class_test = CodingClass.create!(
            title: "Intro to Programming",
            description: "Learn the basics of web development, including HTML, CSS and Javascript."
        )
        student_test = Student.create!(
            first_name: "Jane",
            last_name: "Smith",
            email: "jane@test.com"
        )
    end

    it 'returns a 200 OK status' do
      get "/courses"

      expect(response).to have_http_status(:ok)
    end

     it 'displays the course name' do
       get "/courses/:id"
       expect(response.body).to include("Intro to Programming")
    end

    it 'displays student name' do
        get "/courses/:id"
        expect(response.body).to include("Jane Smith")
    end
  end
end

