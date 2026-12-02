class ApplicationController < ActionController::Base
  # VULN #5 (CSRF): forgery protection is switched off for the whole app.
  skip_forgery_protection

  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    redirect_to login_path, alert: "Please log in first." unless logged_in?
  end
end
