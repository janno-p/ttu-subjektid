Subjektid::Application.routes.draw do
  scope '/subjects' do
    resources :people, :except => :index
    resources :employees, :except => :index
    resources :enterprises, :except => :index
  end
  
  match '/site/sign_in' => 'site#sign_in', :as => :sign_in
  
  get 'site/sign_out', :as => :sign_out
  get 'site/index'
  
  root :to => 'site#index'
end
