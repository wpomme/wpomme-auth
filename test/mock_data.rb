# frozen_string_literal: true

module Wpomme
  module Test
    USERS = [
      {
        account_name: 'taro',
        email_address: 'example@example.com',
        password: 'password1',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        account_name: 'hanako',
        email_address: 'example2@example.com',
        password: 'password2',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        account_name: 'yamada',
        email_address: 'example3@example.com',
        password: 'password3',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        account_name: 'suzuki',
        email_address: 'example4@example.com',
        password: 'passwd33',
        created_at: 'DATE',
        updated_at: 'DATE'
      }
    ].freeze
    SESSIONS = [
      {
        token_digest: 'ASVc-Bsqxoa8KD7iGgQfrdfTvjEj2Km6hUeR-v_N_0TKHLmOm7wO6bzyAs2jkITQMDQRquO-Enr3agLHbtykW_DwZjefwtKXNprz1GSC43y-S674MeWSg5QYeqfBPIozvuSCps4NIysh_C1pw3qPdI3M_escT7ZBREGPkwlwPz4UW-WHoTg33KslYq0SSvusLp_oYd1m8neABib1TCzQgdDGi8fCUQGkp8Wpi6aAFToA',
        ip_address: '192:168:11:2',
        user_agent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:161.0) Gecko/20100101 Firefox/161.0'
      },
      {
        token_digest: 'AdlM7cZBRIQFajvig7tbYyFY05H2fXaSYfc-3SmriJ8xsT43Ivv_dpd-M876dbnDNdlZBz2BZJCkH6Mi_bUY8pZlNUg79WmvZG4EUyS2vJuyhXmpJwdd5dqdITVxtYTtHQnCeeMrk7gait5Hn9Kk4inFjNldO76N-Cp5fhBkkv3nfsezPDY2HRrVUdsPp_wlF_aEXs3MNaRFdw3d2onc5Vx5y0IbolTpwSuUqeKXmOBJ',
        ip_address: '::1',
        user_agent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'
      },
      {
        token_digest: 'AZ55sDi1jx9Mc6YDUCtamrlq71H9J3D_ec8jjejGJQEgGK4jpeJMyQMDe2JN999RCcWjHNUW9sFPg_v_LNzvQFi9i7gdNDT_1PMTq04k8oRDbIEUIzmIFiL4mi0F7hdyl9HPW16Ms0qT0gfiuz2R9fmOCGi7NsF-50nFlYuZs3DrbQsZEi09DzaIP_x-Y4ckuAg0a1EM7sYBFsMs8K6Nyvno7P24nKPFwmnUYLcGj_oL',
        ip_address: '192:168:11:3',
        user_agent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'
      },
      {
        token_digest: 'ARcgE13bdLWp229WJ_zjQkhI5-7EgmLpe0IwppTkbyWMyyVAwuv5lEo8e02AA0pcG0yqxZW5OSUthMvYEdTqvW2YQ7ph5tyrQIwywBEupmFWCWAJgTvxmj3KdAr068HpSrSjB0K9cpSc2ils7th2Tu16N5bdMC3_rFFR4BRymaJmE-Pf7QYGeusarqlqTT_tkt8VE-Sy9CdsMwS46b7wVg47W0ascQbN6UaK5lx9EBwa',
        ip_address: '::1',
        user_agent: 'curl/8.7.1'
      }
    ].freeze
  end
end
