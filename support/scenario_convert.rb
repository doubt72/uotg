# frozen_string_literal: true

require "json"

json = File.read(ARGV[0])
data = JSON.parse(json)

metadata = data["metadata"]
mapdata = metadata["map_data"]

# rubocop:disable Layout/HeredocIndentation
# rubocop:disable Metrics/MethodLength
# rubocop:disable Metrics/BlockLength
# rubocop:disable Metrics/AbcSize

def formation(form)
  form.each do |top|
    puts "            {"
    puts "              name: \"#{top['name']}\","
    puts "              color: \"#{top['color']}\"," if top["color"]
    puts "              stroke: \"#{top['stroke']}\"," if top["stroke"]
    puts "              iconColor: \"#{top['iconColor']}\"," if top["iconColor"]
    puts "              iconStroke: \"#{top['iconStroke']}\"," if top["iconStroke"]
    puts "              children: ["
    top["children"].each do |parent|
      puts "                {"
      puts "                  name: \"#{parent['name']}\","
      puts "                  color: \"#{parent['color']}\"," if parent["color"]
      puts "                  stroke: \"#{parent['stroke']}\"," if parent["stroke"]
      puts "                  iconColor: \"#{parent['iconColor']}\"," if parent["iconColor"]
      puts "                  iconStroke: \"#{parent['iconStroke']}\"," if parent["iconStroke"]
      puts "                  children: ["
      parent["children"].each do |child|
        puts "                    {"
        puts "                      name: \"#{child['name']}\","
        puts "                      color: \"#{child['color']}\"," if child["color"]
        puts "                      stroke: \"#{child['stroke']}\"," if child["stroke"]
        puts "                      iconColor: \"#{child['iconColor']}\"," if child["iconColor"]
        puts "                      iconStroke: \"#{child['iconStroke']}\"," if child["iconStroke"]
        puts "                      children: [],"
        puts "                    },"
      end
    end
    puts "                  ],"
    puts "                },"
    puts "              ],"
    puts "            },"
  end
end

def units(units)
  units.each do |unit|
    u = unit["unit"]
    puts "          {"
    puts "            turn: #{unit['turn']}, x: #{unit['x']}, y: #{unit['y']},"
    puts "            unit: {"
    puts "              id: \"#{u['id']}\", n: \"#{u['n']}\", i: \"#{u['i']}\","
    puts "              s: \"#{u['s']}\", f: \"#{u['f']}\", x: \"#{u['x']}\", q: \"#{u['q']}\","
    u = u.except('id', 'n', 'i', 's', 'f', 'x', 'q')
    puts "              #{u.to_a.map { |e| "#{e[0]}: \"#{e[1]}\"" }.join(", ")},"
    puts "            },"
    puts "          },"
  end
end

def hex(hex)
  out = ""
  if hex.keys.length < 3
    out = "            #{hex},"
  else
    out += "            {\n"
    out += "              t: \"#{hex['t']}\","
    out += "#{ hex['h'] ? " h: #{hex['h']}," : '' }#{ hex['vp'] ? " vp: #{hex['vp']}," : '' }\n"
    ["r", "sr", "br", "rr", "b", "u", "n"].each do |key|
      out += "              #{key}: #{hex[key]},\n" if hex[key]
    end
    out += "            },\n"
  end
  puts out.gsub(/"([A-Za-z]*)" =>/, '\1:').gsub("{","{ ").gsub("}"," }").gsub("{ \n","{\n").gsub("  }"," }")
end

puts <<SCENARIO
# frozen_string_literal: true

module Scenarios
  class Scenario#{data['id']} < Base
    ID = "#{data['id']}"
    NAME = "#{data['name']}"
    STATUS = "#{data['status']}"
    VERSION = "#{data['version']}"
    PLAYER_ONE = \"#{data['player_one']}\"
    PLAYER_TWO = \"#{data['player_two']}\"

    DATE = #{metadata['date']}.freeze
    LAYOUT = #{mapdata['layout']}.freeze

    class << self
      def generate
        {
          author: "#{metadata['author']}",
          description:,
          date:,
          location: "#{metadata['location']}",
          turns: #{metadata['turns']},
          first_action: #{metadata['first_action']},
          transport: [
            { pool: #{metadata['transport'][0]['pool']}, range: #{metadata['transport'][0]['range']} },
            { pool: #{metadata['transport'][1]['pool']}, range: #{metadata['transport'][1]['range']} },
          ],
          player_one_formations: [
SCENARIO
formation(metadata['player_one_formations'])
puts <<SCENARIO
          ],
          player_two_formations: [
SCENARIO
formation(metadata['player_two_formations'])
puts <<SCENARIO
          ],
          map_data:,
        }
      end

      def description
        [
SCENARIO

metadata["description"].each do |para|
  puts "          \"#{para}\","
end

puts <<SCENARIO
        ].freeze
      end

      def map_data
        {
          layout:,
          hexes:,
          units:,
          base_terrain: "#{mapdata['base_terrain']}",
        }
      end

      def units
        [
SCENARIO

units(mapdata["units"])

puts <<SCENARIO
        ]
      end

      def hexes
        [
SCENARIO

mapdata["hexes"].each do |row|
  puts "          ["
  row.each do |h|
    hex(h)
  end
  puts "          ],"
end

puts <<SCENARIO
        ]
      end
    end
  end
end
SCENARIO
# rubocop:enable Metrics/AbcSize
# rubocop:enable Metrics/BlockLength
# rubocop:enable Metrics/MethodLength
# rubocop:enable Layout/HeredocIndentation
