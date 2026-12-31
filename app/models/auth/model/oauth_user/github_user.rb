module Auth
  module Model::OauthUser::GithubUser
    extend ActiveSupport::Concern

    included do
      attribute :provider, :string, default: 'github'

      belongs_to :app, class_name: 'Markdown::GithubApp', foreign_key: :appid, primary_key: :client_id
    end

    def assign_info(oauth_params)
      info_params = oauth_params.fetch('info', {})
      cred_params = oauth_params.fetch('credentials', {})
      raw_info = oauth_params.dig('extra', 'raw_info') || {}

      self.name = info_params['name']
      self.avatar_url = raw_info['avatar_url']
      self.access_token = cred_params['token']
    end

    def client
      return @client if defined? @client
      @client = Octokit::Client.new access_token: self.access_token
    end

    def app_state
      app.state
    end

    def issues
    end

  end
end
