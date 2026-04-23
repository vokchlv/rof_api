class UsersController < ApplicationController
  before_action :authorize_request

  def data
    render json: {
      username: if @current_user != nil then @current_user.username else "null" end,
      email: if @current_user != nil then @current_user.email else  "null" end,
      creation_date: if @current_user != nil then @current_user.created_at else "null" end
    }, status: :ok
  end

  def edit_data

  end

end

