class SessionsController < ApplicationController
  def new
  end

  def create
    # VULN #1 (SQL Injection): user input is interpolated straight into SQL.
    user = User.where(
      "username = '#{params[:username]}' AND password = '#{params[:password]}'"
    ).first

    if user
      session[:user_id] = user.id
      redirect_to notes_path, notice: "Welcome back, #{user.username}!"
    else
      flash.now[:alert] = "Invalid username or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "Logged out."
  end
end
