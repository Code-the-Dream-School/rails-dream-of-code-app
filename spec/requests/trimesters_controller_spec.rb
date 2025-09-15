require 'rails_helper'

RSpec.describe "Trimesters", type: :request do
  describe "GET /trimesters" do

    context 'trimesters do not exist' do
      it 'returns a page with empty list of Trimesters' do
        get '/trimesters'
        expect(response.body).not_to include('<li>')
      end
    end
    
    context 'trimesters exist' do
      before do
        (1..2).each do |i|
          Trimester.create!(
            term: "Term #{i}",
            year: '2025',
            start_date: '2025-01-01',
            end_date: '2025-01-01',
            application_deadline: '2025-01-01',
          )
        end
      end

      it 'returns a page containing names of all trimesters' do
        get '/trimesters'
        expect(response.body).to include('Term 1 2025')
        expect(response.body).to include('Term 2 2025')
      end  
    end
  end
 

  describe "PUT /trimesters/:id" do
    let!(:trimester) do
      Trimester.create!(
        year: 2025,
        term: "Spring",
        start_date: "2026-01-01",
        end_date: "2026-03-31",
        application_deadline: "2025-12-15"
      )
    end

    context 'has valid application deadline date' do
      it 'updates the application deadline date' do
        put "/trimesters/#{trimester.id}", params: {
          trimester: { application_deadline: "2025-12-15" }
        }

        expect(response.body).to include("2025-12-15")
      end
    end

   context 'has no application deadline date' do 
    it 'returns response status 400' do
      put "/trimesters/#{trimester.id}", params: {
        trimester: {application_deadline: ""}
      }
      expect(response).to have_http_status(:bad_request)
    end 
   end

   context 'has an invalid application deadline date' do 
    it 'returns response status 400' do
      put "/trimesters/#{trimester.id}", params: {
        trimester: {application_deadline: "invalid"}
      }
      expect(response).to have_http_status(:bad_request)
    end 
   end

    context 'has invalid trimester id' do
      it 'returns response status 404' do
        put "/trimesters/555", params: {
          trimester: {application_deadline: "2025-08-15"}
        }
        expect(response).to have_http_status(:not_found)
      end
    end

  end
end