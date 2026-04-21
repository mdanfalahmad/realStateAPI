# app/controllers/users_controller.rb
class UsersController < ApplicationController
  def index
    render json: User.all
  end
end