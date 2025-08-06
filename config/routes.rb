Rails.application.routes.draw do
  devise_for :users
  resources :file_uploads , except: [:show]
  get '/f/:token', to: 'file_uploads#public_view', as: :short_file

  root "file_uploads#index"
end
