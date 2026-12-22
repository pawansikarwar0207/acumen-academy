module Admin
  class AnnouncementsController < BaseController
    before_action :load_announcement, only: %i[edit update]

    def index
      @page_title = "News & Calendar"
      @announcements = Announcement.order(created_at: :desc).limit(200)
    end

    def new
      @page_title = "New Announcement"
      @announcement = Announcement.new
    end

    def create
      @page_title = "New Announcement"
      @announcement = Announcement.new(announcement_params)
      if @announcement.save
        redirect_to admin_announcements_path, notice: "Announcement saved.", status: :see_other
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @page_title = "Edit Announcement"
    end

    def update
      @page_title = "Edit Announcement"
      if @announcement.update(announcement_params)
        redirect_to admin_announcements_path, notice: "Announcement updated.", status: :see_other
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def load_announcement
      @announcement = Announcement.find(params[:id])
    end

    def announcement_params
      params.require(:announcement).permit(:kind, :title, :body, :event_date, :published)
    end
    
  end
end
