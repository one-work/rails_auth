module Auth
  class AppViewsController < BaseController

    def index
      session_id = get_session

      @app_views = AppView.includes(app: { logo_attachment: :blob }).where(session_id: session_id, starred: true).order(view_at: :desc).page(params[:page])
      @star_ids = AppView.where(session_id: get_session, starred: true).pluck(:app_id)
    end

  end
end