class ApplicationController < ActionController::API
  rescue_from StandardError, with: :internal_error
  rescue_from ActionController::ParameterMissing, with: :params_missing
  rescue_from ActiveRecord::RecordNotFound, with: :not_found

  private

  def internal_error(exception)
    logger.error(exception.full_message(highlight: false))
    render json: { error: { code: "internal_error", message: "Server error" } },
        status: :internal_server_error
  end

  def params_missing(exception)
    render json: { error: { code: "invalid_input", message: exception.message } },
        status: :bad_request
  end

  def not_found(exception)
    render json: { error: { code: "not_found", message: "#{exception.model} #{exception.id} not found" } },
    status: :not_found
  end

  # Placeholder until the auth lesson: the one user in the database
  def current_user
    @current_user ||= User.first!
  end
end
