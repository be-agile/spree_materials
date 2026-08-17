Spree::Core::Engine.routes.draw do
  namespace :admin, path: Spree.admin_path do
    resources :materials, only: [ :index, :new, :create, :destroy ]
  end
end
