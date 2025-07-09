Rails.application.routes.draw do
  devise_for :users
  devise_scope :user do
  get '/users/sign_out', to: redirect('/')
end

  get "pages/index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
  root "pages#index"
  get "/dashboard", to: "pages#index"
  get 'tasks/select_category', to: 'tasks#select_category', as: :select_task_category
  get 'tasks/redirect_to_new_task', to: 'tasks#redirect_to_new_task', as: :redirect_to_new_task
  


  resources :users, only: [] do
    get 'priority_tasks', to: 'tasks#priority_task', on: :member
    get 'all_tasks', to: 'tasks#all', on: :member
    resources :categories do
      resources :tasks 
    end
  end
  # Error Handling
  get "/404", to: "errors#not_found", as: "errors_not_found"
  get 'not_found', to: 'errors#not_found', as: :not_found
  get 'internal_server_error', to: 'errors#internal_server_error', as: :internal_server_error

  match "*unmatched", to: "errors#not_found", via: :all

end
