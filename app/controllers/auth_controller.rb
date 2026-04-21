class AuthController < ApplicationController
    SECRET_KEY = "HeloooWorld"

  def login
    user = User.find_by(email: params[:email])
    puts "Attempting login for email: #{params[:email]}"

    if user&.authenticate(params[:password])
      puts "Authentication successful for user: #{user.id} #{SECRET_KEY}"
       
      token = token = JWT.encode({ user_id: user.id }, SECRET_KEY, 'HS256')
    

      render json: { token: token, user: user }
    else
      render json: { error: "Invalid credentials" }, status: :unauthorized
    end
  end
end
