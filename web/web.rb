# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'wpomme/auth'
require 'roda'
require 'roda/session_middleware'
require 'securerandom'

module Web
  class App < Roda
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
            user_id = Wpomme::Controller::User.new.login(r.params['email_address'], r.params['password'])
            if user_id
              response.status = 200
              session['session_id'] = Wpomme::Controller::Session.new.create(user_id, { ip_address: r.ip || '', user_agent: r.user_agent || '' })
              "OK\n"
            else
              response.status = 401
              "Failed\n"
            end
          end
        end
      end
    end
  end
end
# .freeze
