require 'rails_helper'

RSpec.describe "Api::V1::Students", type: :request do
  describe "POST /api/v1/students" do
    let(:valid_attributes) do
      {
        student: {
          first_name: Faker::Name.first_name,
          last_name: Faker::Name.last_name,
          email: 'validstudent@example.com'
        }
      }
    end

    it "creates a new student" do
      expect {
        post '/api/v1/students', params: valid_attributes
      }.to change(Student, :count).by(1)

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)['student']['email']).to eq("validstudent@example.com")
    end

    # NEW TEST FOR INVALID PARAMETERS
    context "with invalid parameters" do
      let(:invalid_attributes) do
        {
          student: {
            first_name: '',
            last_name: '',
            email: ''
          }
        }
      end

      it "does not create a new student" do
        expect {
          post '/api/v1/students', params: invalid_attributes
        }.to change(Student, :count).by(0)
      end

      it "returns unprocessable entity status" do
        post '/api/v1/students', params: invalid_attributes
        expect(response).to have_http_status(:unprocessable_entity)
      end

      it "does not create student with duplicate email" do
        Student.create!(valid_attributes[:student])

        expect {
          post '/api/v1/students', params: valid_attributes
        }.to change(Student, :count).by(0)

        expect(response).to have_http_status(:unprocessable_entity)
      end

      it "returns error messages" do
        post '/api/v1/students', params: invalid_attributes
        expect(JSON.parse(response.body)['errors']).to be_present
        expect(JSON.parse(response.body)['errors']).to be_an(Array)
      end
    end
  end
end
