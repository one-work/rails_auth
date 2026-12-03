module Auth
  class Panel::AppViewsController < Panel::BaseController
    before_action :set_app

    def index
      @app_views = @app.app_views.order(id: :desc).page(params[:page])
    end

    private
    def set_app
      @app = App.find params[:app_id]
    end

  end
end
