Rails.application.routes.draw do
  root to: redirect('/index.html')
  post '/voice_generations', to: 'voice_generations#create'
  get '/audio/:filename', to: 'voice_generations#serve_audio', as: :audio
end