class AdminController < ApplicationController
  before_action :require_login
  before_action :require_admin

  def index
    @users = User.order(:id)
  end

  private

  def require_admin
    redirect_to notes_path, alert: "Admins only." unless current_user.admin?
  end
end
