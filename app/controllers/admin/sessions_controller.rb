module Admin
  class SessionsController < ApplicationController

    rate_limit to: 8, within: 5.minutes, only: :create

    def new
      @page_title = "Staff Sign In"
    end

    def create
      @page_title = "Staff Sign In"
      admin = AdminUser.authenticate_by(email: params[:email].to_s.strip.downcase, password: params[:password].to_s)
      if admin
        reset_session
        session[:admin_user_id] = admin.id
        redirect_to admin_root_path, status: :see_other
      else
        flash.now[:alert] = "Invalid email or password."
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      reset_session
      redirect_to admin_login_path, status: :see_other
    end
    
  end
end
