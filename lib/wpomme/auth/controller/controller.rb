# frozen_string_literal: true

module Wpomme
  module Controller
    def self.to_plain(hashed_password)
      BCrypt::Password.new(hashed_password)
    end

    def self.to_hash(input_password)
      BCrypt::Password.create(input_password)
    end

    def self.cond_decides_auth?(cond, bool, message)
      return false unless cond == bool

      Logger.new($stdout).info(message)
      true
    end
  end
end
