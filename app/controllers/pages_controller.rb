class PagesController < ApplicationController
  
  PAGES = %w[about admissions academics elementary-school middle-school high-school child-programs islamic-studies arabic-language student-life summer-programs family-portal].freeze
  
  def home
    @page_title = "Home"
  end
  
  def show
    slug = params[:slug]
    raise ActionController::RoutingError, "Not Found" unless PAGES.include?(slug)
    @page_title = slug.tr("-", " ").titleize
    render "pages/#{slug.tr('-', '_')}"
  end
  
  def news
    @page_title = "News & Events"
    @news = Announcement.published.news.order(created_at: :desc).limit(30)
    @events = Announcement.published.events.where(event_date: Date.current..).order(:event_date).limit(30)
  end
  
  def calendar
    @page_title = "Academic Calendar"
    @events = Announcement.published.events.where(event_date: Date.current..).order(:event_date).limit(100)
  end
end
