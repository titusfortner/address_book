Rails.application.routes.draw do
  resources :addresses
  root 'static_pages#home'
  get  '/current_user',    to: 'users#show'
  get  '/up',              to: 'rails/health#show', as: :rails_health_check
end
