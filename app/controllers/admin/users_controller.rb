module Admin
  class UsersController < BaseController
    PER_PAGE = 25

    before_action :load_user, only: %i[show activate deactivate update_role]

    def index
      @page_title = "User Management"
      @query = params[:q].to_s.strip.first(150)
      @status = params[:status].to_s.presence_in(%w[active inactive])
      @role = params[:role].to_s.presence_in(::User::ACCOUNT_ROLES.keys)

      counts = ::User.group(:account_active).count
      @active_users = counts.fetch(true, 0)
      @inactive_users = counts.fetch(false, 0)
      @total_users = @active_users + @inactive_users
      @role_counts = ::User.group(:account_role).count

      scope = ::User.all

      if @query.present?
        search_term = ::User.sanitize_sql_like(@query)
        scope = scope.where("users.email ILIKE ?", "%#{search_term}%")
      end

      case @status
      when "active"
        scope = scope.active_accounts
      when "inactive"
        scope = scope.inactive_accounts
      end

      scope = scope.with_account_role(@role) if @role.present?

      @total = scope.count
      @total_pages = [(@total.to_f / PER_PAGE).ceil, 1].max
      @page = params[:page].to_s.to_i.clamp(1, @total_pages)

      @users = scope.select(:id, :email, :account_active, :account_role, :created_at, :updated_at)
                    .order(created_at: :desc, id: :desc)
                    .limit(PER_PAGE)
                    .offset((@page - 1) * PER_PAGE)
    end

    def show
      @page_title = "User Details"
    end

    def activate
      @user.activate_account!
      redirect_to admin_user_path(@user), notice: "User account activated successfully.", status: :see_other
    rescue ActiveRecord::RecordInvalid
      redirect_to admin_user_path(@user), alert: "Unable to activate the user account.", status: :see_other
    end

    def deactivate
      @user.deactivate_account!
      redirect_to admin_user_path(@user), notice: "User account deactivated successfully.", status: :see_other
    rescue ActiveRecord::RecordInvalid
      redirect_to admin_user_path(@user), alert: "Unable to deactivate the user account.", status: :see_other
    end

    def update_role
      new_role = params[:account_role]

      unless new_role.is_a?(String) && ::User::ACCOUNT_ROLES.key?(new_role)
        return redirect_to admin_user_path(@user), alert: "Please select a valid user role.", status: :see_other
      end

      @user.assign_account_role!(new_role)
      redirect_to admin_user_path(@user), notice: "User role updated successfully.", status: :see_other
    rescue ActiveRecord::RecordInvalid
      redirect_to admin_user_path(@user), alert: "Unable to update the user role.", status: :see_other
    end

    private

    def load_user
      @user = ::User.find(params[:id])
    end
  end
end
