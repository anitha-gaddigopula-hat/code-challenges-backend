module Api
  module V1
    class ChallengesController < ApplicationController
      before_action :set_challenge, only: %i[show update destroy]
      def index
        @challenge=Challenge.all
        render json: @challenge
      end

      def create
        @challenge=Challenge.new(challenge_params)
        if @challenge.save
          render json: { message: "challenge created successfully", data: @challenge }
        else
          render json: { message: "challenge not created", data: @challenge.errors }
        end
      end

      def show
        # @challenge=Challenge.find(params[:id])
        if @challenge
          render json: { message: "challenge found", data: @challenge }
        else
          render json: { message: "challenge not found", data: @challenge.errors }
        end
      end

      def update
        # @challenge=Challenge.find(params[:id])
        if @challenge.update(challenge_params)
          render json: { message: "challenge updated successfully", data: @challenge }
        else
          render json: { message: "challenge not updated", data: @challenge.errors }
        end
      end

      def destroy
        if @challenge.destroy
          render json: { message: "challenge deleted successfully", data: @challenge }
        else
          render json: { message: "challenge not deleted", data: @challenge.errors }
        end
      end

      private

      def set_challenge
        @challenge=Challenge.find(params[:id])
      end

      def challenge_params
        params.require(:challenge).permit(:title, :description, :start_date, :end_date)
      end
    end
  end
end
