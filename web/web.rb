# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'wpomme/auth'
require 'roda'
require 'roda/session_middleware'
require 'securerandom'
require 'dotenv'

module Web
  class App < Roda
    Dotenv.load('.env.development')

    use RodaSessionMiddleware, secret: ENV.fetch('SESSION_SECRET')
    plugin :json
    plugin :json_parser

    route do |r|
      r.root do
        r.redirect '/api/v1/health-check'
      end

      r.on 'api' do
        r.on 'v1' do
          r.get 'health-check' do
            "OK\n"
          end

          r.post 'login' do
            user = Wpomme::Controller::User.new
            # User Agent
            # ua = r.user_agent
            email_address = r.params['email_address']
            response.status = user.authenticated?(email_address, r.params['password']) ? 200 : 401
            if response.status == 200
              user_by_email = user.find_by_email(email_address)
              user_id = user_by_email[:id]
              ip_address = r.ip || ''
              user_agent = r.user_agent || ''
              # TODO: セッションの有効期限などもDBに保存すること
              session_id = Wpomme::Controller::Session.new.create(user_id, ip_address, user_agent)
              session['session_id'] = session_id
              return "OK\n"
            end

            'Failed'
          end
        end
      end
    end
  end
end
# .freeze
