module Auth
  module Model::App
    extend ActiveSupport::Concern

    included do
      attribute :name, :string
      attribute :appid, :string, index: true
      attribute :key, :string, default: -> { SecureRandom.alphanumeric(32) }
      attribute :host, :string
      attribute :note, :string
      attribute :enabled, :boolean
      attribute :official, :boolean, default: false

      belongs_to :creator, class_name: 'User', optional: true

      has_many :app_views, dependent: :delete_all

      has_one_attached :logo

      scope :enabled, -> { where(enabled: true) }
      scope :official, -> { where(official: true) }

      validates :host, presence: true

      after_save :sync_to_views, if: -> { saved_change_to_official? }
    end

    def url
      if host.start_with? 'http'
        _host = host
      else
        _host = "https://#{host}"
      end
      URI(_host).to_s
    end

    def sync_to_views
      app_views.update_all(official: official)
    end

  end
end
