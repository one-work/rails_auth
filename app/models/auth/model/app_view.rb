module Auth
  module Model::AppView
    extend ActiveSupport::Concern

    included do
      attribute :session_id, :string, index: true
      attribute :view_at, :datetime, index: true
      attribute :starred, :boolean
      attribute :official, :boolean, default: false

      belongs_to :app

      scope :viewed, -> { where(official: false).where.not(view_at: nil) }
      scope :normal, -> { where(official: false) }

      before_validation :sync_from_app
    end

    def sync_from_app
      self.official = app.official
    end

  end
end
