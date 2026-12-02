module Auth
  class AppsController < BaseController
    before_action :set_app, only: [:log, :star, :unstar]

    def index
      session_id = get_session
      @app_views = AppView.normal.includes(app: { logo_attachment: :blob }).where(session_id: session_id, starred: true).order(view_at: :desc).limit(4).to_a
      AppView.viewed.includes(app: { logo_attachment: :blob }).where(session_id: session_id).order(view_at: :desc).limit(4).each do |app_view|
        @app_views << app_view unless @app_views.include?(app_view)
      end
      @star_ids = AppView.normal.where(session_id: session_id, starred: true).pluck(:app_id)
      @app_officials = App.official.with_attached_logo

      q_params = {}
      q_params.merge! params.permit('name-like')
      q_params.compact_blank!
      if q_params.present?
        @apps = App.enabled.with_attached_logo.default_where(q_params).page(params[:page])
      else
        @apps = App.none
      end
    end

    def star
      @app_view = @app.app_views.find_or_initialize_by(session_id: get_session)
      @app_view.starred = true
      @app_view.view_at = Time.current
      @app_view.save

      @star_ids = [@app.id]
    end

    def unstar
      @app_view = @app.app_views.find_by(starred: true, session_id: get_session)
      if @app_view.present?
        @app_view.destroy
      end

      @star_ids = []
    end

    def log
      @app_view = @app.app_views.find_or_initialize_by(session_id: get_session)
      @app_view.view_at = Time.current
      @app_view.save
    end

    private
    def set_app
      @app = App.find params[:id]
    end

  end
end