module Admin
  class AccessController < ApplicationController
    def show
      if current_admin
        redirect_to admin_root_path

      elsif user_signed_in?
        redirect_back(
          fallback_location: root_path,
          allow_other_host: false,
          alert: "Access denied. Only authorized administrators can access the admin dashboard.",
          status: :see_other
        )

      else
        redirect_to admin_login_path
      end
    end
  end
end
