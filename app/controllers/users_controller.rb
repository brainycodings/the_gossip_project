class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    city_name = params[:user][:city_name].strip.titleize
    city = City.find_or_create_by(name: city_name)
    
    @user = User.new(user_params)
    @user.city = city

    if @user.save
      session[:user_id] = @user.id
      redirect_to home_path
    else
      render :new, status: :unprocessable_entity
    end

  end

  def show
    @user = User.find(params[:id])
  end


  private
  def user_params
    params.expect(user: [:first_name, :last_name, :description, :email, :age, :password, :password_confirmation])
  end
end
