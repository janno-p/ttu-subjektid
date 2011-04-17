Subjektid::Application.routes.draw do
  scope '/subjects' do
    resources :people, :except => [:index, :show]
    resources :employees, :except => [:index, :show]
    resources :enterprises, :except => [:index, :show]
  end
  
  match '/site/sign_in' => 'site#sign_in', :as => :sign_in
  
  get 'site/sign_out', :as => :sign_out
  get 'site/index'
  
  root :to => 'site#index'
end
