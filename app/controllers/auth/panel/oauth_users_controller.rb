module Auth
  class Panel::OauthUsersController < Panel::BaseController

    def index
      q_params = {}
      q_params.merge! params.permit(:id, :type, :identity, :uid, :unionid, :appid, :name, :user_id)

      @oauth_users = OauthUser.includes(:user).default_where(q_params).order(id: :desc).page(params[:page])
    end

    def month
      q_params = {
        created_at: Time.current.last_month.beginning_of_day..
      }
      x = Arel.sql("date_trunc('day', created_at, '#{Time.zone.tzinfo.identifier}')")
      r = OauthUser.where(q_params).group(x).order(x).count

      result = []
      r.each do |key, v|
        result << { title: key.in_time_zone.to_fs(:date), value: v }
      end

      render json: result
    end

    def prune
      @account.class.transaction do
        @account.destroy!
        @account.oauth_users.map(&:destroy!)
      end
    end

    private
    def filter_columns
      {
        'type' => { type: 'dropdown', default: true },
        'name-like' => { type: 'search', default: true },
        'identity' => { type: 'search', default: true },
        'uid' => { type: 'search', default: true },
        'appid' => { type: 'search' },
        'id' => { type: 'search' },
        'user_id' => { type: 'search' }
      }
    end

    def oauth_user_params
      params.fetch(:oauth_user, {}).permit(
        :name,
        :remark,
        :confirmed
      )
    end

  end
end
