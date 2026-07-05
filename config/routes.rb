Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      resources :organizations, only: [:index, :show]
      resources :users, only: [:index, :show]
      resources :training_records, only: [:index, :show]
      resources :compliance_items, only: [:index, :show, :update]
    end
  end
end
