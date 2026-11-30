# font = "Play"
font = "Special Elite"

# This code is faintly ugly, but whatever.  Generates a logo in SVG

puts "<!DOCTYPE html>"
puts "<html>"
puts "<body>"

def sin(x)
  Math.sin(x * Math::PI / 180)
end

def cos(x)
  Math.cos(x * Math::PI / 180)
end

def size_factor
  800
end

def size(x)
  x * size_factor / 800.0
end

def line_size(x)
  factor = 800.0 / size_factor
  x / factor <= 1 ? 1 : x / factor
end

width = 400
height = 400

puts "<svg width=\"#{width}\" height=\"#{height}\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 #{size(width)} #{size(height)}\">"

puts "<rect x=\"0\" y=\"0\" width=\"#{size(width)}\" height=\"#{size(height)}\" style=\"fill: #EAE3DD;\" />"

hexSize = height / 5.9
hexOffset = height / 3.02

centerX = width / 2.0
centerY = width / 2.0
line = "#40476D"
fill = "#D5C7BC"
# fill = "#BFB3A9"
points = []
0.upto(5) do |p|
  angle = 60 * p + 20
  points.push("#{((cos(angle + 15) * size(hexSize) + centerX) * 10).to_i/10.0}," +
              "#{((sin(angle + 15) * size(hexSize) + centerY) * 10).to_i/10.0}")
end
puts "<polygon points=\"#{points.join(" ")}\" style=\"stroke:#{line};stroke-width:8;fill:#{fill};\" />"
0.upto(6) do |pp|
  points = []
  a = 60 * pp
  cX = ((centerX + cos(a + 5) * size(hexOffset)) * 10).to_i/10.0
  cY = ((centerY + sin(a + 5) * size(hexOffset)) * 10).to_i/10.0
  0.upto(5) do |p|
    angle = 60 * p + 20
    points.push("#{((cos(angle + 15) * size(hexSize) + cX) * 10).to_i/10.0}," +
                "#{((sin(angle + 15) * size(hexSize) + cY) * 10).to_i/10.0}")
  end
  puts "<polygon points=\"#{points.join(" ")}\" style=\"stroke:#{line};stroke-width:8;fill:#{fill};\" />"
end

arrow = "#BA3B46"
lineOffset = hexOffset * 1.2
centerOffset = hexOffset / 10
arrowSize = hexOffset / 4
points = [
  "M", centerX + cos(125) * size(lineOffset), centerY + sin(125) * size(lineOffset),
  "L", centerX + cos(185) * size(centerOffset), centerY + sin(185) * size(centerOffset),
  "L", centerX + cos(245) * size(lineOffset), centerY + sin(245) * size(lineOffset),
]
puts "<path d=\"#{points.join(" ")}\" style=\"stroke:#{arrow};stroke-width:16;fill:rgba(0,0,0,0);stroke-miterlimit:2;\" />"

tangent = Math.atan2(points[5] - points[8], points[4] - points[7]) / Math::PI * 180
aa = 180 + tangent

points = [
  "M", centerX + cos(245) * size(lineOffset), centerY + sin(245) * size(lineOffset),
  "L", centerX + cos(245) * size(lineOffset) + cos(aa + 150) * arrowSize, centerY + sin(245) * size(lineOffset) + sin(aa + 150) * arrowSize,
  "L", centerX + cos(245) * size(lineOffset) + cos(aa - 150) * arrowSize, centerY + sin(245) * size(lineOffset) + sin(aa - 150) * arrowSize,
  "L", centerX + cos(245) * size(lineOffset), centerY + sin(245) * size(lineOffset),
  "L", centerX + cos(245) * size(lineOffset) + cos(aa + 150) * arrowSize, centerY + sin(245) * size(lineOffset) + sin(aa + 150) * arrowSize,
]
puts "<path d=\"#{points.join(" ")}\" style=\"stroke:#{arrow};stroke-width:20;fill:rgba(0,0,0,0);stroke-miterlimit:4;\" />"


points = [
  "M", centerX + cos(65) * size(lineOffset), centerY + sin(65) * size(lineOffset),
  "L", centerX + cos(5) * size(centerOffset), centerY + sin(5) * size(centerOffset),
  "L", centerX + cos(305) * size(lineOffset), centerY + sin(305) * size(lineOffset),
]
puts "<path d=\"#{points.join(" ")}\" style=\"stroke:#{arrow};stroke-width:16;fill:rgba(0,0,0,0);stroke-miterlimit:2;\" />"

tangent = Math.atan2(points[5] - points[2], points[4] - points[1]) / Math::PI * 180
aa = 180 + tangent

points = [
  "M", centerX + cos(65) * size(lineOffset), centerY + sin(65) * size(lineOffset),
  "L", centerX + cos(65) * size(lineOffset) + cos(aa + 150) * arrowSize, centerY + sin(65) * size(lineOffset) + sin(aa + 150) * arrowSize,
  "L", centerX + cos(65) * size(lineOffset) + cos(aa - 150) * arrowSize, centerY + sin(65) * size(lineOffset) + sin(aa - 150) * arrowSize,
  "L", centerX + cos(65) * size(lineOffset), centerY + sin(65) * size(lineOffset),
  "L", centerX + cos(65) * size(lineOffset) + cos(aa + 150) * arrowSize, centerY + sin(65) * size(lineOffset) + sin(aa + 150) * arrowSize,
]
puts "<path d=\"#{points.join(" ")}\" style=\"stroke:#{arrow};stroke-width:20;fill:rgba(0,0,0,0);stroke-miterlimit:4;\" />"

puts "</svg>"
puts "</body>"
puts "</html>"
