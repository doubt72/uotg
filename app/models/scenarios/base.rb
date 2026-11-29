# frozen_string_literal: true

module Scenarios
  class Base
    ID = ""
    STATUS = ""
    VERSION = "0.1"

    class << self
      def index_record
        {
          id: self::ID,
          name: self::NAME,
          status: self::STATUS,
          version: self::VERSION,
          string: self::NAME.downcase,
          player_one: self::PLAYER_ONE,
          player_two: self::PLAYER_TWO,
          date: self::DATE,
          layout: self::LAYOUT,
          player_one_units: self::PLAYER_ONE_UNITS,
          player_two_units: self::PLAYER_TWO_UNITS,
        }
      rescue NameError
        { id: name, name: "", string: "", player_one: [], player_two: [] }
      end

      def full_record
        record = index_record
        record.delete(:string)
        record.delete(:date)
        record.delete(:layout)
        record.delete(:player_one_units)
        record.delete(:player_two_units)
        record.merge({ metadata: generate })
      end

      def date
        self::DATE
      end

      def layout
        self::LAYOUT
      end

      def player_one_units
        self::PLAYER_ONE_UNITS
      end

      def player_two_units
        self::PLAYER_TWO_UNITS
      end
    end
  end
end
