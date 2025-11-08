Rails.application.routes.draw do
  root "top#index"
  resources :friends, except:[:show]

end
