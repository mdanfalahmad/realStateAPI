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

  def register
    user = User.new(user_params)
    puts "Attempting to register user with email: #{user.email}"

    if user.save
      render json: { message: "User created successfully", user: user }, status: :created
    else
      render json: { error: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def find_user
    @user = User.find_by(email: params[:email])
    if @user
      render json: @user 
    else
      render json: { error: "User not found" }, status: :not_found
    end
  end

  def reset_password
    @user = User.find_by(email: params[:email])
    @user.password = params[:password]
    @user.password_confirmation = params[:password_confirmation]
    if @user.save
      render json: { message: "Password reset successfully" }
    else
      render json: { error: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end 

  private
  def user_params
    params.permit(:name, :email, :password, :password_confirmation)
  end
end


