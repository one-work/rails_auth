module Auth
  class AppViewsController < BaseController
    before_action :set_app_view, only: [:destroy]

    def index
      session_id = get_session

      @app_views = AppView.includes(app: { logo_attachment: :blob }).where(session_id: session_id).order(view_at: :desc).page(params[:page])
      @star_ids = AppView.where(session_id: get_session, starred: true).pluck(:app_id)
    end

    def destroy
      @app_view.destroy
    end

    private
    def set_app_view
      @app_view = AppView.find params[:id]
    end

  end
end