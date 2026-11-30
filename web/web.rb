# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'wpomme/auth'
require 'roda'

module Web
  class App < Roda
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
