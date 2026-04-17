# frozen_string_literal: true
class AuthenticationController < ApplicationController
  def login
    @user = User.find_by_email(params[:user][:email])

    if @user&.authenticate(params[:user][:password])
      access_token = JsonWebToken.encode(user_id: @user.id)

      refresh_token = @user.refresh_tokens.create!(
        token: SecureRandom.hex(40),
        expires_at: 30.days.from_now
      )

      render json: {
        access_token: access_token,
        refresh_token: refresh_token.token,
        username: @user.username
      }, status: :ok
    else
      render json: { error: 'Nicht autorisiert' }, status: :unauthorized
    end
  end

  def register
    @user = User.new(user_params)

    if @user.save
      token = JsonWebToken.encode(user_id: @user.id)
      render json: { token: token, username: @user.username}, status: :ok
    else
      render json: { error: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def refresh
    rt = RefreshToken.find_by(token: params[:refresh_token])

    if rt && rt.expires_at > Time.now
      rt.destroy

      new_access_token = JsonWebToken.encode(user_id: rt.user_id)
      new_refresh_token = rt.user_id.refresh_tokens.create!(
        token: SecureRandom.hex(40),
        expires_at: 30.days.from_now
      )

      render json: {
        access_token: new_access_token,
        refresh_token: new_refresh_token.token
      }
    else
      render json: { error: 'Session abgelaufen, bitte neu einloggen' }, status: :unauthorized
    end
  end

  private

  def user_params
    params.require(:user).permit(:username, :email, :password)
  end

end
