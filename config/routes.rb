Rails.application.routes.draw do
  # Root path - points to login page
  root 'authentication#new'
  
  # Authentication routes
  get 'login', to: 'authentication#new'
  post 'login', to: 'authentication#create'
  delete 'logout', to: 'authentication#destroy'
  
  # Signup routes
  get 'signup', to: 'users#new'
  post 'signup', to: 'users#create'
  
  # Home/Dashboard route
  get 'home', to: 'home#index'
  
  # Pending approval page
  get 'pending', to: 'authentication#pending'
end
