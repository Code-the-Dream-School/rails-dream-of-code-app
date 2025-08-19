require 'rails_helper'

RSpec.describe "Mentors", type: :request do
    describe "GET /mentors" do
        context 'mentors do not exist' do
            it 'returns a page with empty list of Mentors' do
                get '/mentors'
                expect(response.body).not_to include('<li>')
            end
        end

        context 'mentors exist' do
            before do
                (1..2).each do |i|
                    Mentor.create!(
                        first_name: "Mentor#{i}",
                        last_name: "Name#{i}",
                        email: "Email#{i}",
                    )
                end
            end

            it 'returns a page containing names of all mentors' do
                get '/mentors'
                expect(response.body).to include('Mentor1')
                expect(response.body).to include('Mentor2')
            end
        end

    end
end