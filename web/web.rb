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
            pp self.class.opts[:session]
            "OK\n"
          end

          r.post 'login' do
            user = Wpomme::Controller::User.new
            # User Agent
            # ua = r.user_agent
            response.status = user.authenticated?(r.params['email_address'], r.params['password']) ? 200 : 401
            return "OK\n" if response.status == 200

            'Failed'
          end
        end
      end
    end
  end
end
# .freeze
