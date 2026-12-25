class ApplicationController < ActionController::Base
  helper_method :current_admin

  private

  def current_admin
    @current_admin ||= AdminUser.find_by(id: session[:admin_user_id]) if session[:admin_user_id]
  end

  def require_account_role!(*allowed_roles)
    authenticate_user!
    return if performed?
    return if current_user&.active_for_authentication? && current_user.has_account_role?(*allowed_roles)

    redirect_to root_path, alert: "Access denied. You do not have permission to access this page.", status: :see_other
  end
end
