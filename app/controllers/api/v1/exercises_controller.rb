module Api
  module V1
    class ExercisesController < ApplicationController
      rescue_from ActionController::ParameterMissing, with: :params_missing
      before_action :set_exercise, only: [ :show, :update, :destroy ]

      def index
        if params[:equipment]
          exercises = Exercise.where(equipment: params[:equipment])
          render json: { data: { exercises: exercises } }
        else
          render json: { data: { exercises: Exercise.all } }
        end
      end

      def show
        render json: { data: @exercise }
      end

      def create
        exercise = Exercise.new(exercise_params)

        if exercise.save
          render json: { data: exercise }, status: :created
        else
          render_invalid(exercise)
        end
      end

      def update
        if @exercise.update(exercise_params)
          render json: { data: @exercise }, status: :ok
        else
          render_invalid(@exercise)
        end
      end

      def destroy
        @exercise.destroy
        render json: { data: { deleted: true } }
      end

      private

      def set_exercise
        @exercise = Exercise.find_by(id: params[:id])
        render_not_found if @exercise.nil?
      end

      def render_not_found
        render json: { error: { code: "not_found", message: "Exercise #{params[:id]} not found" } },
        status: :not_found
      end

      def render_invalid(record)
        details = record.errors.map do |error|
          { field: error.attribute, message: error.full_message }
        end
        render json: { error: { code: "invalid_input", message: "Exercise is invalid", details: details } },
          status: :bad_request
      end

      def params_missing
        render json: { error: { code: "invalid_input", message: "param is missing or the value is empty or invalid: exercise" } },
        status: :bad_request
      end

      def exercise_params
        params.expect(exercise: [ :name, :equipment, :notes ])
      end
    end
  end
end
