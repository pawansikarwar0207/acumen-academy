module Admin
  class DashboardController < BaseController
    def index
      @page_title = "Dashboard"

      @inquiry_counts = Inquiry.group(:status).count

      @total_inquiries = @inquiry_counts.values.sum

      @total_announcements = Announcement.count

      @published_announcements = Announcement.published.count

      @recent_inquiries = Inquiry.order(
        created_at: :desc
      ).limit(5)

      @recent_announcements = Announcement.order(
        created_at: :desc
      ).limit(5)
    end
  end
end
