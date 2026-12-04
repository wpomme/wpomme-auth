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
    plugin :all_verbs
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
            user_id = Wpomme::Controller::User.new(email_address: r.params['email_address'], password: r.params['password']).login
            if user_id
              response.status = 200
              # トークンを生成する
              new_session = Wpomme::Controller::Session.new(ip_address: r.ip, user_agent: r.user_agent)
              new_session.create(user_id)
              session['token'] = new_session.to_h[:token_digest]
              "OK\n"
            else
              response.status = 401
              "Failed\n"
            end
          end

          r.get 'me' do
            ctrl = Wpomme::Controller::Session
            # NOTE: クライアントにプラグインの名前を見せない方がいい
            if ctrl.equal_two_sessions?(r.cookies['roda.session'], request.cookies['roda.session'])
              response.status = 200
              user = ctrl.new(token_digest: session['token']).find_user
              { status: 'OK', user: user.values }
            else
              response.status = 404
              { status: 'Failed', user: {} }
            end
          end

          r.put 'pre-register' do
            auth_code = SecureRandom.random_number(900_000) + 100_000
            result = Wpomme::Controller::User.new(email_address: r.params['email_address']).pre_register(auth_code)

            if result
              response.status = 202
              session['auth_code'] = auth_code
              session['email_address'] = r.params['email_address']
              { status: 'Accepted' }
            else
              response.status = 409
              { status: 'Conflict', error_message: 'このメールアカウントは既に使用されています。' }
            end
          end

          r.put 'register' do
            result = Wpomme::Controller::User
              .new(email_address: session['email_address'], account_name: r.params['account_name'], password: r.params['password'])
              .register(session['auth_code'], r.params['auth_code'], r.ip, r.user_agent)

            if result
              response.status = 202
              session['token'] = result[:token_digest]
              { status: 'Accepted' }
            else
              response.status = 409
              { status: 'Conflict', error_message: '認証番号が違います。' }
            end
          end
        end
      end
    end
  end
end
# .freeze
