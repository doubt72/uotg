# frozen_string_literal: true

module Utility
  class Scenario
    module Units
      class << self
        def lookup_data
          # rubocop: disable-next Style/ClassVars
          @@lu ||= Markers.markers.merge(all)
        end

        def all_factions
          %w[
            red blue
            ussr usa uk fra pol chi
            ger ita jap fin
            un nato
            nk chc wp
          ]
        end

        def faction(index)
          all_factions[index % all_factions.length]
        end

        def all # rubocop: disable Metrics/MethodLength
          lu = {}
          index = 0
          0.upto(1) do # rubocop: disable Metrics/BlockLength
            lu[:"#{faction(index)}_inf"] = {
              f: faction(index), s: "Battalion", n: "2/225 Infantry", x: "225 Infantry",
              xx: "25 Infantry", i: "Infantry", q: 5, fp: 9, mv: 4, mvt: 1,
            }
            lu[:"#{faction(index)}_ab"] = {
              f: faction(index), s: "Battalion", n: "2/502 Parachute", x: "502 Parachute",
              xx: "101 Airborne", i: "Airborne", q: 7, fp: 7, mv: 4, mvt: 1, sn: 1,
            }
            lu[:"#{faction(index)}_cav"] = {
              f: faction(index), s: "Battalion", n: "3/5 Cavalry", x: "5 Cavalry",
              xx: "1 Cavalry", i: "Cavalry", q: 6, fp: 8, mv: 7,
            }
            index += 1
            lu[:"#{faction(index)}_mech"] = {
              f: faction(index), s: "Battalion", n: "2/44 Mechanized", x: "44 Mechanized", sn: 1,
              xx: "4 Mechanized", i: "Mechanized", q: 6, h: 1, fp: 8, sh: 3, mv: 6,
            }
            lu[:"#{faction(index)}_arm"] = {
              f: faction(index), s: "Battalion", n: "1/23 Armored", x: "23 Armored",
              xx: "1 Armored", i: "Armored", q: 6, h: 1, fp: 7, sh: 5, mv: 6,
            }
            lu[:"#{faction(index)}_mob"] = {
              f: faction(index), s: "Battalion", n: "1/56 Mobile", x: "56 Mobile",
              xx: "23 Mobile", i: "Mobile", q: 6, fp: 8, mv: 5, mvt: 1, mvo: 1,
            }
            index += 1
            lu[:"#{faction(index)}_am"] = {
              f: faction(index), s: "Battalion", n: "1/507 Airborne", x: "507 Airborne",
              xx: "82 Airborne", i: "Airmobile", q: 7, fp: 7, mv: 4, mva: 10, mvo: 1,
            }
            lu[:"#{faction(index)}_art"] = {
              f: faction(index), s: "Battalion", n: "1/7 Battery", x: "7 Battery", mvt: 1,
              xx: "25 Infantry", i: "Artillery", q: 1, fp: 1, mv: 1, mvmvt: 1, r: 5, rfp: 2,
            }
            index += 1
            lu[:"#{faction(index)}_spart"] = {
              f: faction(index), s: "Battalion", n: "2/3 Battery", x: "3 Battery",
              xx: "1 Armored", i: "SP Artillery", q: 1, h: 1, fp: 1, mv: 5, r: 5, rfp: 2,
            }
            lu[:"#{faction(index)}_attack"] = {
              f: faction(index), s: "Battalion", n: "12 Squadron", x: "3 Wing", a: 1,
              xx: "", i: "Att Helicopter", q: 0, fp: 0, mv: 0, mva: 12, r: 10, rfp: 2,
            }
            index += 1
            lu[:"#{faction(index)}_fighter"] = {
              f: faction(index), s: "Battalion", n: "22 Squadron", x: "6 Wing", a: 1,
              xx: "", i: "Fighter", q: 0, fp: 0, mv: 0, r: 99, rfp: 4,
            }
            lu[:"#{faction(index)}_hq"] = {
              f: faction(index), s: "Brigade", n: "225 Infantry", x: "225 Infantry",
              xx: "25 Infantry", i: "Headquarters", q: 1, fp: 1, mv: 5, mvt: 1, hqr: 5, hq: 4,
            }
            index += 1
            lu[:"#{faction(index)}_eng"] = {
              f: faction(index), s: "Company", n: "6 Engineer", x: "225 Infantry",
              xx: "25 Infantry", i: "Engineer", q: 1, fp: 1, mv: 4, mvt: 1, eng: 1,
            }
            lu[:"#{faction(index)}_aeng"] = {
              f: faction(index), s: "Company", n: "11 Engineer", x: "23 Armored",
              xx: "1 Armored", i: "Armored Engineer", q: 1, h: 1, fp: 1, mv: 6, eng: 1,
            }
            index += 1
            lu[:"#{faction(index)}_aa"] = {
              f: faction(index), s: "Battalion", n: "5 AA", x: "225 Infantry",
              xx: "25 Infantry", i: "Antiair", q: 1, fp: 1, mv: 1, mvt: 1, aa: 2, aar: 4,
            }
            lu[:"#{faction(index)}_aaa"] = {
              f: faction(index), s: "Battalion", n: "15 AA", x: "23 Armored",
              xx: "1 Armored", i: "Armored Antiair", q: 1, h: 1, fp: 1, mv: 4, aa: 2, aar: 4,
            }
            index += 1
            lu[:"#{faction(index)}_supply"] = {
              f: faction(index), s: "Battalion", n: "Supply Dump", x: "Supply",
              xx: "25 Infantry", i: "Supply", q: 0, fp: 0, mv: 0, sup: 1, supr: 10,
            }
            lu[:"#{faction(index)}_airsupply"] = {
              f: faction(index), s: "Battalion", n: "1/75 Aviation", x: "75 Aviation",
              xx: "25 Infantry", i: "Air Supply", q: 0, fp: 0, mv: 0, sup: 1, supa: 2, supr: 12,
            }
            index += 1
            lu[:"#{faction(index)}_rec"] = {
              f: faction(index), s: "Company", n: "225 Recon", x: "225 Infantry",
              xx: "1 Armored", i: "Armored Recon", q: 1, h: 1, fp: 1, mv: 6, rec: 1,
            }
            lu[:"#{faction(index)}_at"] = {
              f: faction(index), s: "Company", n: "77 Antitank", x: "225 infantry",
              xx: "25 Infantry", i: "Antitank", q: 1, fp: 1, mv: 6, at: 1, sn: 3,
            }
            lu[:"#{faction(index)}_aat"] = {
              f: faction(index), s: "Company", n: "156 Tank Destroyer", x: "23 Armored", sh: 1,
              xx: "1 Armored", i: "Armored Antitank", q: 1, fp: 1, mv: 6, at: 1, sn: 3,
            }
          end
          lu
        end
      end
    end
  end
end
