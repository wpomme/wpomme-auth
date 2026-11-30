# frozen_string_literal: true

require 'roda'

module Web
  class App < Roda
    route do |r|
      r.root do
        r.redirect '/api/v1/health-check'
      end

      r.on 'api' do
        r.on 'v1' do
          r.get 'health-check' do
            'OK'
          end

          r.post 'login' do
            'login'
          end
        end
      end
    end
  end
end
  .freeze
