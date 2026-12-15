class ApplicationController < ActionController::API
  rescue_from StandardError, with: :internal_error
  rescue_from ActionController::ParameterMissing, with: :params_missing

  private

  def internal_error(exception)
    logger.error(exception.full_message(highlight: false))
    render json: { error: { code: "internal_error", message: "Server error" } },
        status: :internal_server_error
  end

  def params_missing(exception)
    # logger.error(exception.full_message(highlight: false))
    render json: { error: { code: "invalid_input", message: exception.message } },
        status: :bad_request
  end
end
