# frozen_string_literal: true

class TrimestersController < ApplicationController
  before_action :set_trimester, only: %i[show edit update]

  def index
    @trimesters = Trimester.all
  end

  def show; end

  def edit; end

  def update
    respond_to do |format|
      if params[:trimester].blank? || params[:trimester][:application_deadline].blank?
        format.html { head :bad_request }
        format.json { head :bad_request }
      elsif @trimester.update(trimester_params)
        format.html { redirect_to @trimester, notice: 'Trimester application deadline was successfully updated.' }
        format.json { render :show, status: :ok, location: @trimester }
      else
        format.html { render :edit, status: :bad_request }
        format.json { render json: @trimester.errors, status: :bad_request }
      end
    end
  rescue ArgumentError
    # Handle invalid date format
    respond_to do |format|
      format.html { head :bad_request }
      format.json { head :bad_request }
    end
  end

  private

  def set_trimester
    @trimester = Trimester.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    respond_to do |format|
      format.html { head :not_found }
      format.json { head :not_found }
    end
  end

  def trimester_params
    params.require(:trimester).permit(:application_deadline)
  end
end
