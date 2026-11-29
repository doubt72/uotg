# frozen_string_literal: true

module Utility
  class Scenario
    module Filter
      def filter(scenarios, options)
        filter_string(scenarios, options["string"])
        filter_status(scenarios, options["status"])
      end

      def filter_string(scenarios, string)
        return unless string

        scenarios.filter! do |s|
          s[:string].include?(string.downcase) || s[:id].include?(string) ||
            s[:allies].map { |c| code_to_search(c) }.join(" ").downcase.include?(string.downcase) ||
            s[:axis].map { |c| code_to_search(c) }.join(" ").downcase.include?(string.downcase)
        end
      end

      def filter_status(scenarios, status)
        return if status == "p*"

        if status == "*"
          scenarios.filter! do |s|
            s[:status] != "p"
          end
        elsif status
          scenarios.filter! { |s| s[:status] == status }
        else
          scenarios.filter! do |s|
            !%w[a b p].include?(s[:status])
          end
        end
      end
    end
  end
end
