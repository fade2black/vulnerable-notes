class UsersController < ApplicationController
  before_action :require_login, only: %i[show edit update]

  def new
    @user = User.new
  end

  def create
    @user = User.new(params.require(:user).permit(:username, :password, :email))
    if @user.save
      session[:user_id] = @user.id
      redirect_to notes_path, notice: "Account created. Welcome!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @user = current_user
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    # VULN #4 (Mass Assignment): permit! accepts every attribute, including `admin`.
    if @user.update(params.require(:user).permit!)
      redirect_to profile_path, notice: "Profile updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end
end
