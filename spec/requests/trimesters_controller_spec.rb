# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Trimesters', type: :request do
  let!(:trimester) do
    Trimester.create!(
      term: 'Spring',
      year: '2025',
      start_date: '2025-03-01',
      end_date: '2025-05-31',
      application_deadline: '2025-02-15'
    )
  end

  describe 'GET /trimesters' do
    context 'trimesters exist' do
      before do
        (1..2).each do |i|
          Trimester.create!(
            term: "Term #{i}",
            year: '2025',
            start_date: '2025-01-01',
            end_date: '2025-01-01',
            application_deadline: '2025-01-01'
          )
        end
      end

      it 'returns a page containing names of all trimesters' do
        get '/trimesters'
        expect(response.body).to include('Term 1 2025')
        expect(response.body).to include('Term 2 2025')
      end
    end

    context 'trimesters do not exist' do
      before { Trimester.destroy_all }

      it 'returns a page containing title and no names' do
        get '/trimesters'
        expect(response.body).not_to include('Term 1 2025')
        expect(response.body).not_to include('Term 2 2025')
      end
    end
  end

  describe 'GET /trimesters/:id/edit' do
    context 'when trimester exists' do
      it 'returns a page with application deadline label' do
        get "/trimesters/#{trimester.id}/edit"
        expect(response.body).to include('Application deadline')
        expect(response).to have_http_status(:success)
      end
    end

    context 'when trimester does not exist' do
      it 'returns not found' do
        get '/trimesters/999/edit'
        expect(response).to have_http_status(:not_found)
      end
    end
  end

  describe 'PUT /trimesters/:id' do
    context 'when trimester exists and valid date is provided' do
      it 'updates the application deadline' do
        new_date = '2025-03-15'
        put "/trimesters/#{trimester.id}", params: { trimester: { application_deadline: new_date } }

        expect(response).to have_http_status(:found) # redirect
        trimester.reload
        expect(trimester.application_deadline.to_s).to eq(new_date)
      end
    end

    context 'when no application deadline is provided' do
      it 'returns bad request' do
        put "/trimesters/#{trimester.id}", params: { trimester: { application_deadline: '' } }
        expect(response).to have_http_status(:bad_request)
      end

      it 'returns bad request when trimester params are missing' do
        put "/trimesters/#{trimester.id}", params: {}
        expect(response).to have_http_status(:bad_request)
      end
    end

    context 'when invalid date is provided' do
      it 'returns bad request' do
        put "/trimesters/#{trimester.id}", params: { trimester: { application_deadline: 'invalid-date' } }
        expect(response).to have_http_status(:bad_request)
      end
    end

    context 'when trimester does not exist' do
      it 'returns not found' do
        put '/trimesters/999', params: { trimester: { application_deadline: '2025-03-15' } }
        expect(response).to have_http_status(:not_found)
      end
    end
  end
end
