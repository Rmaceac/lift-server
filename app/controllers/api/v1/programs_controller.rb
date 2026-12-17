module Api
  module V1
    class ProgramsController < ApplicationController
      def index
        programs = current_user.programs.order(:id)
        render json: { data: { programs: programs.map { |program| ProgramSerializer.new(program).summary } } }
      end

      def show
        program = current_user.programs.order(:id)
        render json: { data: ProgramSerializer.new(program.full) }
      end
    end
  end
end
