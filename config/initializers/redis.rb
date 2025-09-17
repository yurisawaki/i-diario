if Rails.env.production? || Rails.env.staging?
  if Rails.application.secrets[:REDIS_MODE] == 'sentinel'
    config_redis = {
      url: "#{Rails.application.secrets[:REDIS_URL]}#{Rails.application.secrets[:REDIS_DB_SIDEKIQ]}",
      role: "master",
      sentinels: Rails.application.secrets[:REDIS_SENTINELS].split(";").map { |host| { host: host,  port: 26379 } }
    }
  else
    config_redis = {
      url: "#{Rails.application.secrets[:REDIS_URL]}#{Rails.application.secrets[:REDIS_DB_SIDEKIQ]}"
    }
  end
else
  config_redis = {
    url: ENV.fetch("REDIS_URL", "redis://idiario-redis:6380/0")
  }
end

$REDIS_DB = Redis.new(config_redis)

Sidekiq.configure_server do |config|
  config.redis = config_redis
end

Sidekiq.configure_client do |config|
  config.redis = config_redis
end
