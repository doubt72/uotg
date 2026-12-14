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
          units: units,
        }
      rescue NameError
        { id: self::ID, name: "", string: "", player_one: "", player_two: "" }
      end

      def full_record
        record = index_record
        record.delete(:string)
        record.delete(:date)
        record.delete(:layout)
        record.delete(:units)
        record.merge({ metadata: generate })
      end

      def date
        self::DATE
      end

      def layout
        self::LAYOUT
      end

      def units
        self::UNITS
      end
    end
  end
end
