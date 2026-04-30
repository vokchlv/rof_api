# frozen_string_literal: true

class AuthenticationController < ApplicationController
  def login
    @user = User.find_by_email(params[:user][:email])

    if @user&.authenticate(params[:user][:password])
      access_token = JsonWebToken.encode(user_id: @user.id)

      while RefreshToken.find_by(user_id: @user.id)
        rt = RefreshToken.find_by(user_id: @user.id)
        if rt
          rt.destroy
        end
      end

      refresh_token = @user.refresh_tokens.create!(
        token: SecureRandom.hex(40),
        expires_at: 30.days.from_now
      )

      render json: {
        headers: {
          'status': "Success",
          'Content-Type': "application/json; charset=UTF-8",
          'Accept': "application/json"
        },
        access_token: access_token,
        refresh_token: refresh_token.token,
        user_id: @user.id
      }, status: :ok
    else
      render json: { error: "Nicht autorisiert" }, status: :unauthorized
    end
  end

  def register
    @user = User.new(user_params)

    if @user.save
      token = JsonWebToken.encode(user_id: @user.id)
      render json: {
        token: token,
        username: @user.username
      }, status: :ok
    else
      render json: { error: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def logout
    rt = RefreshToken.find_by(token: params[:refresh_token])
    if rt
      rt.destroy
      render json: {
        status: "Logged out"
      }, status: :ok
    else
      render json: { error: "RefreshToken doesnt exist." }, status: :conflict
    end
  end

  def refresh
    rt = RefreshToken.find_by(token: params[:refresh_token])
    if rt && rt.expires_at > Time.now
      rt.destroy

      @user = User.find rt.user_id
      new_access_token = JsonWebToken.encode(user_id: rt.user_id)
      new_refresh_token = @user.refresh_tokens.create!(
        token: SecureRandom.hex(40),
        expires_at: 30.days.from_now
      )

      render json: {
        headers: {
          'status': "Success",
          'Content-Type': "application/json; charset=UTF-8",
          'Accept': "application/json"
        },
        access_token: new_access_token,
        refresh_token: new_refresh_token.token,
        user_id: @user.id
      }, status: :ok
    else
      render json: { error: "Session abgelaufen, bitte neu einloggen" }, status: :unauthorized
    end
  end

  def check_token
    authorize_request
    render json: { status: "Authorized" }, status: :ok
  end

  private

  def user_params
    params.require(:user).permit(:username, :email, :password)
  end

end
