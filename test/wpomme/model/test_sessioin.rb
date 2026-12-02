# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestSession < Minitest::Test
    describe('Model::Session') do
      include AuthHooks

      def setup
        super
        @session = Wpomme::Model::Session
      end

      describe('#find_user') do
        it('引数で受け取ったトークンがDBにあれば、該当ユーザーのメールアドレスを返す') do
          # rubocop:disable-next Layout/LineLength
          valid_param = 'ASVc-Bsqxoa8KD7iGgQfrdfTvjEj2Km6hUeR-v_N_0TKHLmOm7wO6bzyAs2jkITQMDQRquO-Enr3agLHbtykW_DwZjefwtKXNprz1GSC43y-S674MeWSg5QYeqfBPIozvuSCps4NIysh_C1pw3qPdI3M_escT7ZBREGPkwlwPz4UW-WHoTg33KslYq0SSvusLp_oYd1m8neABib1TCzQgdDGi8fCUQGkp8Wpi6aAFToA'

          actual = @session.find_user({ token_digest: valid_param })

          _(actual[:email_address]).must_equal('example@example.com')
        end
      end
    end
  end
end
