get 'login' => 'auth/sessions#new'
get 'join' => 'auth/users#new'

namespace 'auth', defaults: { business: 'auth' } do
  controller :oauth do
    post :apple
  end
  resource :sessions do
    get :password_new
    post :password_create
    get :token_new
    post :token_create
  end
  resources :passwords, param: :token
  resources :users, only: [:new, :create]
  resources :verify_tokens
  resources :apps do
    member do
      post :log
      post :star
      post :unstar
    end
  end
  resources :app_views

  namespace :admin, defaults: { namespace: 'admin' } do
    root 'home#index'
    resources :oauth_users
    resources :user_tags do
      resources :user_taggeds do
        collection do
          delete '' => :destroy
          get :search
        end
      end
    end
  end

  namespace :panel, defaults: { namespace: 'panel' } do
    root 'home#index'
    controller :home do
      get :dashboard
    end
    resources :users do
      collection do
        get :month
        get :invite
      end
      member do
        post :mock
        match :edit_user_tags, via: [:get, :post]
        match :edit_role, via: [:get, :post]
      end
      resources :user_invites
    end
    resources :verify_tokens
    resources :oauth_users do
      collection do
        get :unverified
        get :month
      end
      member do
        delete :prune
      end
    end
    resources :sessions
    resources :apps do
      resources :app_views
    end
    resources :user_tags do
      resources :user_taggeds
    end
  end

  namespace :board, defaults: { namespace: 'board' } do
    root 'home#index'
    resource :user do
      get :avatar
    end
    resources :apps
    resources :accounts, except: [:edit, :update] do
      collection do
        post :confirm
      end
    end
    resources :oauth_users do
      collection do
        get :bind
      end
    end
  end

  namespace :my, defaults: { namespace: 'my' } do
    resources :apps
  end

end

scope :auth, module: 'auth', controller: :oauths, as: 'oauths' do
  match ':provider/callback' => :create, via: [:get, :post]
  match ':provider/failure' => :failure, via: [:get, :post]
end
