class UserController < ApplicationController
  before_action :authorize_request

  def data
    render json: {
      "username": @user.username
    }, status: :ok
  end
end
