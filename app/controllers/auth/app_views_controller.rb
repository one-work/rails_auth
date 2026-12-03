module Auth
  class AppViewsController < BaseController

    def index
      @app_views = AppView.includes(app: { logo_attachment: :blob }).where(session_id: session.id.to_s, starred: true).order(view_at: :desc).page(params[:page])
      @star_ids = AppView.where(session_id: session.id.to_s, starred: true).pluck(:app_id)
    end

  end
end