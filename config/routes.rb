# Rails.application.routes.draw do
#   post '/generate_voice', to: 'voice_requests#create'
#   root 'voice_requests#index'
# end
Rails.application.routes.draw do
  root "voice_requests#index"

  resources :voice_requests, only: [:index, :create]
end
