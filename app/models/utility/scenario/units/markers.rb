# frozen_string_literal: true

module Utility
  class Scenario
    module Units
      module Markers
        class << self
          # rubocop:disable Metrics/MethodLength
          def markers
            initiative.merge(generic_markers)
          end

          def generic_markers
            {
              turn_blue_red: { mk: 1, t: "Turn", v: "blue", v2: "red" },

              turn_nato_wp: { mk: 1, t: "Turn", v: "nato", v2: "wp" },

              turn_ussr_ger: { mk: 1, t: "Turn", v: "ussr", v2: "ger" },
              turn_ussr_fin: { mk: 1, t: "Turn", v: "ussr", v2: "fin" },
              turn_usa_ger: { mk: 1, t: "Turn", v: "usa", v2: "ger" },
              turn_usa_jap: { mk: 1, t: "Turn", v: "usa", v2: "jap" },
              turn_uk_ger: { mk: 1, t: "Turn", v: "uk", v2: "ger" },
              turn_uk_ita: { mk: 1, t: "Turn", v: "uk", v2: "ita" },
              turn_fra_ger: { mk: 1, t: "Turn", v: "fra", v2: "ger" },
              turn_pol_ger: { mk: 1, t: "Turn", v: "pol", v2: "ger" },
              turn_chi_jap: { mk: 1, t: "Turn", v: "chi", v2: "jap" },

              turn_chi_chc: { mk: 1, t: "Turn", v: "chi", v2: "chc" },

              turn_un_nk: { mk: 1, t: "Turn", v: "un", v2: "nk" },
              turn_un_chc: { mk: 1, t: "Turn", v: "un", v2: "chc" },

              weather: { mk: 1, t: "Weather" },

              conditions_clear: { mk: 1, t: "Conditions", v: "Clear", v2: "Dry" },
              conditions_rain: { mk: 1, t: "Conditions", v: "Rain", v2: "Dry" },
              conditions_clear_mud: { mk: 1, t: "Conditions", v: "Clear", v2: "Mud" },
              conditions_rain_mud: { mk: 1, t: "Conditions", v: "Rain", v2: "Mud" },
              conditions_snow: { mk: 1, t: "Conditions", v: "Snow", v2: "Dry" },
              conditions_clear_snow: { mk: 1, t: "Conditions", v: "Clear", v2: "Snow" },
              conditions_snow_snow: { mk: 1, t: "Conditions", v: "Snow", v2: "Snow" },

              command_bonus1: { mk: 1, t: "Command Bonus", i: "command", v: 1 },
              command_bonus2: { mk: 1, t: "Command Bonus", i: "command", v: 2 },
              spare_supply1: { mk: 1, t: "Spare Supply", i: "supply", v: 1 },
              spare_supply2: { mk: 1, t: "Spare Supply", i: "supply", v: 2 },
              fatigue1: { mk: 1, t: "Fatigue", i: "fatigue", v: 1 },
              fatigue2: { mk: 1, t: "Fatigue", i: "fatigue", v: 2 },
              fatigue5: { mk: 1, t: "Fatigue", i: "fatigue", v: 5 },
              fatigue10: { mk: 1, t: "Fatigue", i: "fatigue", v: 10 },
            }
          end

          def initiative
            lu = {}
            Units.all_factions.each do |nation|
              lu[:"#{nation}_initiative"] = {
                mk: 1, t: "Initiative", i: nation, v: nation,
              }
            end
            lu
          end
          # rubocop:enable Metrics/MethodLength
        end
      end
    end
  end
end
