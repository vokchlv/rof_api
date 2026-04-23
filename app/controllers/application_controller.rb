class ApplicationController < ActionController::API
  def authorize_request
    header = request.headers["Authorization"]
    token = header.split(" ").last if header

    begin
      @decoded = JsonWebToken.decode(token)
      @current_user = User.find(@decoded[:user_id]) if @decoded
    rescue ActiveRecord::RecordNotFound, ::JWT::DecodeError
      @current_user = nil
    end
    if @current_user.nil?
      render json: { errors: "Not Authorized" }, status: :unauthorized and nil
    end
  end
end
