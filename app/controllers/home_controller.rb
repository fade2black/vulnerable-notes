class HomeController < ApplicationController
  def index
    redirect_to notes_path if logged_in?
  end
end
