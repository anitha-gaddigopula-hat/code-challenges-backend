# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  include RackSessionFix
  respond_to :json

  # before_action :authenticate_user!, only: [ :destroy ]

  # def destroy
  #   user = current_user

  #   if user
  #     user.destroy
  #     render json: {
  #       message: "Account deleted successfully."
  #     }, status: :ok
  #   else
  #     render json: {
  #       message: "Unauthorized."
  #     }, status: :unauthorized
  #   end
  # end


  private

  def respond_with(resource, _opts = {})
  puts "RRRRRRRRRR"
  puts request.method
  puts "RRRRRRRRRRR"
    if request.method == "POST" && resource.persisted?
      render json: {
        message: "Signed up sucessfully.",
        data: resource
      }, status: :ok
    elsif request.method == "DELETE"
      render json: {
        message: "Account deleted successfully."
      }, status: :ok
    else
      render json: {
        message: "User couldn't be created successfully.",
        error: resource.errors.full_messages.to_sentence
      }, status: :unprocessable_entity
    end
  end
end
