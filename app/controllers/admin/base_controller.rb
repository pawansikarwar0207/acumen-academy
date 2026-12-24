module Admin
  class BaseController < ApplicationController
    layout "admin"

    helper_method :current_admin

    before_action :require_admin

    private

    def require_admin
      redirect_to admin_login_path, alert: "Please sign in.", status: :see_other unless current_admin
    end
  end
end