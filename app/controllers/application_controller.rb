class ApplicationController < ActionController::Base

  helper_method :current_admin

  private
  
  def current_admin
    @current_admin ||= AdminUser.find_by(id: session[:admin_user_id]) if session[:admin_user_id]
  end
end
