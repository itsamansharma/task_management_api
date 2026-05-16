class ApplicationController < ActionController::API
  include Pagy::Backend if defined?(Pagy)

  before_action :authorize_request

  # user auth
  def authorize_request
    header = request.headers['Authorization']
    header = header.split(' ').last if header
    begin
      @decoded = JsonWebToken.decode(header)
      if @decoded
        @current_user = User.find(@decoded[:user_id])
      else
        render json: { error: 'Unauthorized' }, status: :unauthorized
      end
    rescue ActiveRecord::RecordNotFound => e
      render json: { error: 'Unauthorized' }, status: :unauthorized
    rescue JWT::DecodeError => e
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end

  def current_user
    @current_user
  end

  # error handling
  rescue_from ActiveRecord::RecordNotFound do |exception|
    render json: { error: "#{exception.model} not found" }, status: :not_found
  end

  rescue_from ActiveRecord::RecordInvalid do |exception|
    render json: { error: exception.record.errors.full_messages.join(', ') }, status: :unprocessable_entity
  end

  rescue_from ActionController::ParameterMissing do |exception|
    render json: { error: exception.message }, status: :bad_request
  end
end
