# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'wpomme/auth'
require 'roda'
require 'roda/session_middleware'
require 'securerandom'

module Web
  class App < Roda
    # 604800 = 7 * 24 * 60 * 60 (7日間)
    use RodaSessionMiddleware, secret: ENV.fetch('SESSION_SECRET'), max_age: 604_800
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
              # トークンを生成する
              token_digest = SecureRandom.hex(32)
              session['token'] = token_digest
              Wpomme::Controller::Session.new.create(user_id, { token_digest: token_digest, ip_address: r.ip || '', user_agent: r.user_agent || '' })
              "OK\n"
            else
              response.status = 401
              "Failed\n"
            end
          end

          r.put 'pre-register' do
            result = Wpomme::Controller::User.new.pre_register(r.params['email_address'])

            if result
              response.status = 202
              { status: 'Accepted' }
            else
              response.status = 409
              { status: 'Conflict', error_message: 'このメールアカウントは既に使用されています。' }
            end
          end

          r.get 'me' do
            ctrl = Wpomme::Controller::Session
            # NOTE: クライアントにプラグインの名前を見せない方がいい
            server_session = r.cookies['roda.session']
            client_session = request.cookies['roda.session']

            if ctrl.equal_two_sessions?(server_session, client_session)
              token = session['token']
              response.status = 200
              user = ctrl.new.find_user({ token_digest: token })
              { status: 'OK', user: user.values }
            else
              response.status = 404
              { status: 'Failed', user: {} }
            end
          end
        end
      end
    end
  end
end
# .freeze
