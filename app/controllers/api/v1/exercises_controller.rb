module Api
  module V1
    class ExercisesController < ApplicationController
      def index
        if params[:equipment]
          exercises = Exercise.where(equipment: params[:equipment])
          render json: { data: { exercises: exercises } }
        else
          render json: { data: { exercises: Exercise.all } }
        end
      end

      def show
        exercise = Exercise.find_by(id: params[:id])
        if exercise.nil?
          render json: { error: { code: "not_found", message: "Exercise #{params[:id]} not found" } },
          status: :not_found
        else
          render json: { data: exercise }
        end
      end
    end
  end
end
