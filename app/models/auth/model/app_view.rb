module Auth
  module Model::AppView
    extend ActiveSupport::Concern

    included do
      attribute :session_id, :string, index: true
      attribute :view_at, :datetime, index: true
      attribute :starred, :boolean
      attribute :official, :boolean, default: false
      attribute :position, :integer

      belongs_to :app

      scope :viewed, -> { where(official: false).where.not(view_at: nil) }
      scope :normal, -> { where(official: false) }

      positioned on: [:organ_id, :parent_id]

      before_validation :sync_from_app
    end

    def sync_from_app
      self.official = app.official
    end

  end
end
