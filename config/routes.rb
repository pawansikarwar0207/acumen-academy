Rails.application.routes.draw do
  devise_for :users
  
  root "pages#home"

  %w[about admissions academics elementary-school middle-school high-school child-programs islamic-studies arabic-language student-life summer-programs family-portal].each do |slug|
    get "/#{slug}", to: "pages#show", defaults: { slug: slug }, as: slug.tr("-", "_")
  end

  get "/news-events", to: "pages#news", as: :news_events

  get "/academic-calendar", to: "pages#calendar", as: :academic_calendar

  { "apply" => "admission", "request-info" => "information", "schedule-tour" => "tour", "contact" => "contact", "careers" => "career", "donate" => "donation" }.each do |path, kind|
    get "/#{path}", to: "inquiries#new", defaults: { kind: kind }, as: path.tr("-", "_")
  end
  
  post "/inquiries", to: "inquiries#create", as: :inquiries
  
  namespace :admin do
    root "dashboard#index"

    get "access", to: "access#show"

    get "login", to: "sessions#new"
    post "login", to: "sessions#create"
    delete "logout", to: "sessions#destroy"

    resources :inquiries, only: %i[index show update]

    resources :announcements, except: %i[show destroy]

    resources :users, only: %i[index show] do
      member do
        patch :activate
        patch :deactivate
        patch :update_role
      end
    end
  end
  
  get "/up", to: "rails/health#show", as: :rails_health_check
end
