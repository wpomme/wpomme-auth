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
            user = Wpomme::Controller::User.new
            email_address = r.params['email_address']
            found = user.login(email_address, r.params['password'])
            if found
              response.status = 200
              session_id = Wpomme::Controller::Session.new.create(found[:id], r.ip || '', r.user_agent || '')
              session['session_id'] = session_id
              return "OK\n"
            else
              response.status = 401
              'Failed'
            end
          end
        end
      end
    end
  end
end
# .freeze
