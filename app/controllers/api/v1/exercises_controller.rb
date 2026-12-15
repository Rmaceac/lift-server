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

      def batch
        exercises = batch_params.map { |attrs| Exercise.new(attrs) }
        invalid = exercises.reject { |exercise| exercise.valid? }
        return render_batch_invalid(exercises) if invalid.any?
        Exercise.transaction do
          exercises.each { |exercise| exercise.save! }
        end
        render json: { data: { exercises: exercises } }, status: :created
      rescue ActiveRecord::RecordInvalid
        render_batch_invalid(exercises)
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

      def render_batch_invalid(exercises)
        details = exercises.each_with_index.flat_map do |exercise, index|
          exercise.errors.map do |error|
            { index: index, field: error.attribute, message: error.full_message }
          end
        end
        render json: { error: { code: "invalid_input", message: "Some exercises are invalid", details: details } },
        status: :bad_request
      end

      def params_missing
        render json: { error: { code: "invalid_input", message: "param is missing or the value is empty or invalid: exercise" } },
        status: :bad_request
      end

      def exercise_params
        params.expect(exercise: [ :name, :equipment, :notes ])
      end

      def batch_params
        params.expect(exercises: [ [ :name, :equipment, :notes ] ])
      end
    end
  end
end
