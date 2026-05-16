class AuthenticationController < ApplicationController
  skip_before_action :authorize_request, only: [:signup, :login]

  #sign up user
  def signup
    @user = User.new(user_params)
    if @user.save
      token = JsonWebToken.encode(user_id: @user.id)
      render json: { user: { id: @user.id, name: @user.name, email: @user.email }, token: token }, status: :created
    else
      render json: { error: @user.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end
  end

  #user login
  def login
    @user = User.find_by(email: params[:email])
    if @user&.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: @user.id)
      render json: { token: token, user: { id: @user.id, email: @user.email } }, status: :ok
    else
      render json: { error: 'Invalid email or password' }, status: :unauthorized
    end
  end

  #user logout
  def logout
    render json: { message: 'Logged out successfully. Please discard the token on the client side.' }, status: :ok
  end

  private

  #strong parameter for user signup
  def user_params
    params.require([:name, :email, :password])
    params.permit(:name, :email, :password, :password_confirmation)
  end
end
