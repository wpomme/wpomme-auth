# frozen_string_literal: true

module Wpomme
  module Model
    class Session < Sequel::Model(Wpomme::DB[:sessions])
    end
  end
end
