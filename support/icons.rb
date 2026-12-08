header = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100">'
footer = '</svg>'

def scale_path(path, xoffset, yoffset, scale)
  path.map do |section|
    if ["M", "L"].include?(section[0])
      [section[0], section[1]*scale + xoffset, section[2]*scale + yoffset]
    else
      section.map do |segment|
        if segment == "C"
          "C"
        else
          [segment[0]*scale + xoffset, segment[1]*scale + yoffset]
        end
      end
    end
  end
end

def write_circle(cx, cy, radius, file, fill=true, color="#000", width=3)
  string = "<circle cx=\"#{cx}\" cy=\"#{cy}\" r=\"#{radius}\""
  if fill
    file.puts string + " style=\"fill:#{color};\" />"
  else
    file.puts string + " style=\"fill:rgba(0,0,0,0);stroke-width:#{width};stroke:#{color};\" />"
  end
end

def write_path(path, file, fill=true, line=3, color = "#000")
  string = '<path d="'
  string += path.map do |section|
    section.map do |segment|
      if segment.is_a? Array
        segment.map { |n| n.to_s }.join(',')
      else
        segment
      end
    end.join(' ')
  end.join(' ')
  if fill
    file.puts string + "\" style=\"fill:#{color};\" />"
  else
    file.puts string + '" style="fill:rgba(0,0,0,0);stroke-width:' + line.to_s +
      ";stroke:#{color};\" />"
  end
end

File.open('pol.svg', 'w') do |file|
  file.puts header
  write_path([
    ["M", 15, 15], ["L", 15, 50], ["L", 50, 50], ["L", 50, 15], ["L", 15, 15],
    ["M", 85, 85], ["L", 85, 50], ["L", 50, 50], ["L", 50, 85], ["L", 85, 85],
  ], file, true, 3, "#FFF")
  write_path([
    ["M", 15, 85], ["L", 15, 50], ["L", 50, 50], ["L", 50, 85], ["L", 15, 85],
    ["M", 85, 15], ["L", 85, 50], ["L", 50, 50], ["L", 50, 15], ["L", 85, 15],
  ], file, true, 3, "#D00")
  write_path([
    ["M", 22, 22], ["L", 22, 50], ["L", 50, 50], ["L", 50, 22], ["L", 22, 22],
    ["M", 78, 78], ["L", 78, 50], ["L", 50, 50], ["L", 50, 78], ["L", 78, 78],
  ], file, true, 3, "#D00")
  write_path([
    ["M", 22, 78], ["L", 22, 50], ["L", 50, 50], ["L", 50, 78], ["L", 22, 78],
    ["M", 78, 22], ["L", 78, 50], ["L", 50, 50], ["L", 50, 22], ["L", 78, 22],
  ], file, true, 3, "#FFF")
  file.puts footer
end

File.open('gre.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#33D")
  write_circle(50, 50, 26.7, file, true, "#FFF")
  write_circle(50, 50, 13.3, file, true, "#33D")
  file.puts footer
end

File.open('nor.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#D00")
  x1 = Math.sin(10/180.0 * Math::PI) * 40
  y1 = Math.cos(10/180.0 * Math::PI) * 40
  x2 = Math.sin(20/180.0 * Math::PI) * 40
  y2 = Math.cos(20/180.0 * Math::PI) * 40
  write_path([
    ["M", 50 - x2, 50 - y2], ["A", 40, 40, 1, 0, 1, 50 + x2, 50 - y2], ["L", 50 + x2, 50 + y2],
    ["A", 40, 40, 1, 0, 1, 50 - x2, 50 + y2], ["L", 50 - x2, 50 - y2],
  ], file, true, 0, "#FFF")
  write_path([
    ["M", 50 - x1, 50 - y1], ["A", 40, 40, 1, 0, 1, 50 + x1, 50 - y1], ["L", 50 + x1, 50 + y1],
    ["A", 40, 40, 1, 0, 1, 50 - x1, 50 + y1], ["L", 50 - x1, 50 - y1],
  ], file, true, 0, "#007")
  file.puts footer
end

File.open('bel.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#D00")
  write_circle(50, 50, 26.7, file, true, "#ED0")
  write_circle(50, 50, 13.3, file, true, "#000")
  file.puts footer
end

File.open('dut.svg', 'w') do |file|
  file.puts header
  path = []
  0.upto(4) do |n|
    x = Math.sin(n * 120.0 / 180 * Math::PI) * 36 + 50
    y = Math.cos(n * 120.0 / 180 * Math::PI) * 36 + 42
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#E80")
  path = []
  0.upto(4) do |n|
    x = Math.sin(n * 120.0 / 180 * Math::PI) * 36 + 50
    y = Math.cos(n * 120.0 / 180 * Math::PI) * 36 + 42
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, false, 8, "#000")
  file.puts footer
end

File.open('slv.svg', 'w') do |file|
  file.puts header
  inner = 4.5
  outer = 7
  upper = 37.5
  lower = 60
  write_path([
    ["M", 50 - outer, 12], ["L", 50 + outer, 12], ["A", 100, 100, 1, 0, 0, 50 + inner, upper - inner],
    ["L", 50 + inner, 88], ["L", 50 - inner, 88], ["L", 50 - inner, upper - inner],
    ["A", 100, 100, 1, 0, 0, 50 - outer, 12],
  ], file, true, 3, "#000")
  write_path([
    ["M", 25, upper - outer], ["A", 100, 100, 1, 0, 0, 50 - inner, upper - inner],
    ["L", 50 + inner, upper - inner], ["A", 100, 100, 1, 0, 0, 75, upper - outer],
    ["L", 75, upper + outer], ["A", 100, 100, 1, 0, 0, 50 + inner, upper + inner],
    ["L", 50 - inner, upper + inner], ["A", 100, 100, 1, 0, 0, 25, upper + outer],
    ["L", 25, upper - outer]
  ], file, true, 3, "#000")
  write_path([
    ["M", 20, lower - outer], ["A", 100, 100, 1, 0, 0, 50 - inner, lower - inner],
    ["L", 50 + inner, lower - inner], ["A", 100, 100, 1, 0, 0, 80, lower - outer],
    ["L", 80, lower + outer], ["A", 100, 100, 1, 0, 0, 50 + inner, lower + inner],
    ["L", 50 - inner, lower + inner], ["A", 100, 100, 1, 0, 0, 20, lower + outer],
    ["L", 20, lower - outer]
  ], file, true, 3, "#000")
  file.puts footer
end

File.open('cro.svg', 'w') do |file|
  file.puts header
  0.upto(4) do |x|
    0.upto(4) do |y|
      x1 = x * 64.0 / 5 + 18
      y1 = y * 64.0 / 5 + 18
      x2 = x1 + 64.0 / 5
      y2 = y1 + 64.0 / 5
      color = (x + y) % 2 == 0 ? "#FFF" : "#D00"
      write_path([
        ["M", x1, y1], ["L", x2, y1], ["L", x2, y2], ["L", x1, y2], ["L", x1, y1],
      ], file, true, 3, color)
    end
  end
  file.puts footer
end

File.open('hun.svg', 'w') do |file|
  file.puts header
  size1 = 18
  size2 = 24
  write_path([
    ["M", size1, size1], ["L", 100 - size1, size1], ["L", 100 - size1, 100 - size1],
    ["L", size1, 100 - size1], ["L", size1, size1], ["L", 100 - size1, size1],
  ], file, false, 6, "#000")
  write_path([
    ["M", size1, size1], ["L", 100 - size1, size1], ["L", 100 - size1, 100 - size1],
    ["L", size1, 100 - size1], ["L", size1, size1], ["L", 100 - size1, size1],
  ], file, true, 0, "#FFF")
  [[-1, -1], [1, 1], [-1, 1], [1, -1]].each do |pair|
    sizeX = 50 - (50 - size1) * pair[0]
    sizeY = 50 - (50 - size1) * pair[1]
    write_path([
      ["M", sizeX, sizeY], ["L", sizeX + size2 * pair[0], sizeY],
      ["L", sizeX + size2 * pair[0], sizeY + size2 * pair[1]],
      ["L", sizeX, sizeY + size2 * pair[1]],
    ], file, true, 0, "#000")
  end
  file.puts footer
end

File.open('bul.svg', 'w') do |file|
  file.puts header
  size1 = 16
  size1b = 20
  size2 = 2
  size3 = 16
  write_path([
    ["M", size1, size1b], ["L", 100 - size1, size1b], ["L", 100 - size1, 100 - size1b],
    ["L", size1, 100 - size1b], ["L", size1, size1b], ["L", 100 - size1, size1b],
  ], file, false, 6, "#000")
  write_path([
    ["M", size1, size1b], ["L", 100 - size1, size1b], ["L", 100 - size1, 100 - size1b],
    ["L", size1, 100 - size1b], ["L", size1, size1b], ["L", 100 - size1, size1b],
  ], file, true, 0, "#FFF")
  write_path([
    ["M", size1 + size2, size1b + size2], ["L", size1 + size3, size1b + size2],
    ["L", 100 - size1 - size2, 100 - size1b - size2], ["L", 100 - size1b - size3, 100 - size1b - size2],
    ["L", size1 + size2, size1b + size2],
  ], file, true, 0, "#000")
  write_path([
    ["M", 100 - size1 - size2, size1b + size2], ["L", 100 - size1 - size3, size1b + size2],
    ["L", size1 + size2, 100 - size1b - size2], ["L", size1 + size3, 100 - size1b - size2],
    ["L", 100 - size1 - size2, size1b + size2],
  ], file, true, 0, "#000")
  file.puts footer
end

File.open('rom.svg', 'w') do |file|
  file.puts header
  path = [
    ["M", 78, 50], ["L", 88, 40], ["L", 60, 40], ["L", 60, 12], ["L", 50, 22],
    ["L", 40, 12], ["L", 40, 40], ["L", 12, 40], ["L", 22, 50], ["L", 12, 60],
    ["L", 40, 60], ["L", 40, 88], ["L", 50, 78], ["L", 60, 88], ["L", 60, 60],
    ["L", 88, 60], ["L", 78, 50], ["L", 88, 40]
  ]
  write_path(path, file, true, 0, "#000")
  write_path(path, file, false, 4, "#FFF")
  file.puts footer
end

File.open('yug.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 36, file, true, "#D00")
  write_circle(50, 50, 30.5, file, true, "#FFF")
  write_circle(50, 50, 25, file, true, "#007")
  path = []
  0.upto(4) do |n|
    x1 = Math.sin((n * 90.0 - 15) / 180 * Math::PI) * 40 + 50
    y1 = Math.cos((n * 90.0 - 15) / 180 * Math::PI) * 40 + 50
    x2 = Math.sin((n * 90.0 + 15) / 180 * Math::PI) * 40 + 50
    y2 = Math.cos((n * 90.0 + 15) / 180 * Math::PI) * 40 + 50
    x3 = Math.sin((n * 90.0 + 32) / 180 * Math::PI) * 12 + 50
    y3 = Math.cos((n * 90.0 + 32) / 180 * Math::PI) * 12 + 50
    x4 = Math.sin((n * 90.0 + 58) / 180 * Math::PI) * 12 + 50
    y4 = Math.cos((n * 90.0 + 58) / 180 * Math::PI) * 12 + 50
    if (n < 1)
      path.push(["M", x3, y3])
      path.push(["A", 12, 12, 1, 0, 0, x4, y4])
    else
      path.push(["L", x1, y1])
      path.push(["A", 40, 40, 1, 0, 0, x2, y2])
      path.push(["L", x3, y3])
      path.push(["A", 12, 12, 1, 0, 0, x4, y4])
    end
  end
  write_path(path, file, true, 2, "#FFF")
  write_path(path, file, false, 3, "#007")
  file.puts footer
end

File.open('chi.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#007")
  path = []
  0.upto(12) do |n|
    x = Math.sin(n * 30.0 / 180 * Math::PI) * 38 + 50
    y = Math.cos(n * 30.0 / 180 * Math::PI) * 38 + 50
    path.push([n == 0 ? "M" : "L", x, y])
    x = Math.sin((n + 0.5) * 30.0 / 180 * Math::PI) * 20 + 50
    y = Math.cos((n + 0.5) * 30.0 / 180 * Math::PI) * 20 + 50
    path.push(["L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  write_circle(50, 50, 22, file, true, "#007")
  write_circle(50, 50, 19, file, true, "#FFF")
  file.puts footer
end

File.open('kuo.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#007")
  path = []
  0.upto(12) do |n|
    x = Math.sin(n * 30.0 / 180 * Math::PI) * 38 + 50
    y = Math.cos(n * 30.0 / 180 * Math::PI) * 38 + 50
    path.push([n == 0 ? "M" : "L", x, y])
    x = Math.sin((n + 0.5) * 30.0 / 180 * Math::PI) * 20 + 50
    y = Math.cos((n + 0.5) * 30.0 / 180 * Math::PI) * 20 + 50
    path.push(["L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  write_circle(50, 50, 22, file, true, "#007")
  write_circle(50, 50, 19, file, true, "#FFF")
  file.puts footer
end

File.open('chg.svg', 'w') do |file|
  file.puts header
  factor = 0.8
  outside = 40 * factor
  outside_in = 38 * factor
  inside = 20 * factor
  inside_in = 19 * factor
  inside_out = 22 * factor
  write_circle(50, 50, 40, file, true, "#D00")
  write_circle(50, 50, outside, file, true, "#007")
  path = []
  0.upto(12) do |n|
    x = Math.sin(n * 30.0 / 180 * Math::PI) * outside_in + 50
    y = Math.cos(n * 30.0 / 180 * Math::PI) * outside_in + 50
    path.push([n == 0 ? "M" : "L", x, y])
    x = Math.sin((n + 0.5) * 30.0 / 180 * Math::PI) * inside + 50
    y = Math.cos((n + 0.5) * 30.0 / 180 * Math::PI) * inside + 50
    path.push(["L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  write_circle(50, 50, inside_out, file, true, "#007")
  write_circle(50, 50, inside_in, file, true, "#FFF")
  file.puts footer
end

File.open('fin.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#FFF")
  write_circle(50, 50, 26.7, file, true, "#77D")
  write_circle(50, 50, 13.3, file, true, "#FFF")
  file.puts footer
end

File.open('fra.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#D00")
  write_circle(50, 50, 26.7, file, true, "#FFF")
  write_circle(50, 50, 13.3, file, true, "#007")
  file.puts footer
end

File.open('frf.svg', 'w') do |file|
  file.puts header
  top = 32
  topLength = 15
  bottomLength = 25
  bottom = 50
  width = 4
  write_path([
    ["M", 5, 50], ["L", 50, 5], ["L", 95, 50], ["L", 50, 95], ["L", 5, 50],
  ], file, true, 3, "#FFF")
  write_path([
    ["M", 50 - width, 17.5], ["L", 50 + width, 17.5], ["L", 50 + width, 82.5], ["L", 50 - width, 82.5],
    ["L", 50 - width, 17.5],
  ], file, true, 3, "#D00")
  write_path([
    ["M", 50 - topLength, top - width], ["L", 50 + topLength, top - width],
    ["L", 50 + topLength, top + width], ["L", 50 - topLength, top + width],
    ["L", 50 - topLength, top - width],
  ], file, true, 3, "#D00")
  write_path([
    ["M", 50 - bottomLength, bottom - width], ["L", 50 + bottomLength, bottom - width],
    ["L", 50 + bottomLength, bottom + width], ["L", 50 - bottomLength, bottom + width],
    ["L", 50 - bottomLength, bottom - width],
  ], file, true, 3, "#D00")
  file.puts footer
end

File.open('ger.svg', 'w') do |file|
  file.puts header
  write_path(scale_path([
    ["M", 40, 15], ["L", 60, 15], ["L", 60, 40], ["L", 85, 40], ["L", 85, 60],
    ["L", 60, 60], ["L", 60, 85], ["L", 40, 85], ["L", 40, 60], ["L", 15, 60],
    ["L", 15, 40], ["L", 40, 40], ["L", 40, 15],
  ], -5, -5, 1.1), file, true, 3, "#000")
  [[-1, -1], [1, 1], [-1, 1], [1, -1]].each do |pair|
    x = pair[0]
    y = pair[1]
    write_path(scale_path([
      ["M", 50 + 35*x, 50 + 8*y], ["L", 50 + 8*x, 50 + 8*y], ["L", 50 + 8*x, 50 + 35*y],
      ["L", 50 + 16*x, 50 + 35*y], ["L", 50 + 16*x, 50 + 16*y],
      ["L", 50 + 35*x, 50 + 16*y], ["L", 50 + 35*x, 50 + 8*y],
    ], -5, -5, 1.1), file, true, 3, "#FFF")
    write_path(scale_path([
      ["M", 50 + 35*x, 50 + 16*y], ["L", 50 + 16*x, 50 + 16*y], ["L", 50 + 16*x, 50 + 35*y],
    ], -5, -5, 1.1), file, false, 2.5, "#000")
  end
  file.puts footer
end

File.open('ita.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#FFF")
  write_circle(50, 50, 40, file, false, "#000")
  -1.upto(1) do |n|
    x = n*16
    write_path([
      ["M", 49+x, 17], ["L", 51+x, 17], ["L", 51+x, 19], ["L", 53+x, 19], ["L", 53+x, 81],
      ["L", 51+x, 81], ["L", 51+x, 83], ["L", 49+x, 83], ["L", 49+x, 81], ["L", 47+x, 81],
      ["L", 47+x, 19], ["L", 49+x, 19], ["L", 49+x, 17],
    ], file, true, 3, "#000")
    write_path([
      ["M", 53+x, 60], ["L", 61+x, 60], ["L", 61+x, 55], ["A", [10, 10], 0, [0, 0], [59+x, 50]],
      ["L", 57+x, 50.5], ["A", [10, 10], 0, [0, 1], [58+x, 55]], ["A", [2, 2], 0, [0, 1], [56+x, 57]],
      ["L", 53+x, 57]
    ], file, true, 3, "#000")
    write_path([
      ["M", 54.5+x, 81], ["L", 54.5+x, 61.5]
    ], file, false, 1, "#000")
  end
  file.puts footer
end

File.open('jap.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 39, file, true, "#FFF")
  write_circle(50, 50, 36, file, true, "#D00")
  file.puts footer
end

File.open('uk.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#007")
  write_circle(50, 50, 26.7, file, true, "#FFF")
  write_circle(50, 50, 13.3, file, true, "#D00")
  file.puts footer
end

File.open('can.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#007")
  write_circle(50, 50, 26.7, file, true, "#FFF")

  path = "m 300.1996,124.30004 28.4309,53.05784
  c 3.2267,5.7664 9.0097,5.23244 14.791,2.01172
  l 20.5879,-10.66602 -15.3438,81.49414
  c -3.2267,14.88855 7.1253,14.88873 12.2344,8.45118
  l 35.9297,-40.23633 5.8301,20.43359
  c 0.6726,2.68329 3.6314,5.50122 8.0683,4.83008
  l 45.4317,-9.55469 -11.9317,43.39844
  c -2.5545,9.65697 -4.5479,13.65613 2.5782,16.20313
  l 16.1933,7.61328 -78.207,63.55078
  c -3.0955,2.40288 -4.6626,6.72735 -3.5606,10.64258
  l 6.8457,22.4707
  c -26.9284,-3.10519 -51.056,-7.77715 -77.998,-10.6543 -2.3784,-0.25399 -6.36,3.67241 -6.3437,6.42969
  l 3.5736,82.32415 -14.2196,0 3.5737,-82.32415
  c 0.016,-2.75728 -3.9653,-6.68368 -6.3438,-6.42969 -26.942,2.87715 -51.0696,7.54911 -77.998,10.6543
  l 6.8457,-22.4707
  c 1.102,-3.91523 -0.465,-8.2397 -3.5606,-10.64258
  L 137.4,301.3364
  l 16.1934,-7.61328
  c 7.1261,-2.547 5.1327,-6.54616 2.5781,-16.20313
  l -11.9316,-43.39844 45.4316,9.55469
  c 4.4369,0.67114 7.3957,-2.14679 8.0684,-4.83008
  l 5.83,-20.43359 35.9297,40.23633
  c 5.1092,6.43755 15.4611,6.43737 12.2344,-8.45118
  l -15.3438,-81.49414 20.5879,10.66602
  c 5.7814,3.22072 11.5643,3.75468 14.7911,-2.01172 z"
  file.puts "<path d=\"#{path}\" style=\"fill: #D00;\" transform=\"translate(11, 11) scale(0.13, 0.13)\" />"

  file.puts footer
end

File.open('aus.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#007")
  write_circle(50, 50, 24, file, true, "#FFF")
  file.puts footer
end

File.open('nz.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#007")
  write_circle(50, 50, 20, file, true, "#FFF")
  write_circle(50, 50, 16, file, true, "#007")
  file.puts footer
end

File.open('ind.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#007")
  write_circle(50, 50, 22, file, true, "#99F")
  file.puts footer
end

File.open('sa.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#007")
  write_circle(50, 50, 26.7, file, true, "#FFF")
  write_circle(50, 50, 13.3, file, true, "#F70")
  file.puts footer
end

File.open('usa.svg', 'w') do |file|
  file.puts header
  starsize = -28
  write_circle(50, 50, 45, file, true, "#570")
  write_circle(50, 50, starsize * -1.3, file, true, "#FFF")
  write_circle(50, 50, starsize * -1.1, file, true, "#570")
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 144.0 / 180 * Math::PI) * starsize + 50
    y = Math.cos(n * 144.0 / 180 * Math::PI) * starsize + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  file.puts footer
end

File.open('bra.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 45, file, true, "#570")
  starsize = -28
  0.upto(3) do |n|
    x1 = Math.sin((n * 90.0 + 5.0) / 180 * Math::PI) * starsize * -1.3 + 50
    y1 = Math.cos((n * 90.0 + 5.0) / 180 * Math::PI) * starsize * -1.3 + 50
    x2 = Math.sin((n * 90.0 + 85.0) / 180 * Math::PI) * starsize * -1.3 + 50
    y2 = Math.cos((n * 90.0 + 85.0) / 180 * Math::PI) * starsize * -1.3 + 50
    x3 = Math.sin((n * 90.0 + 84.5) / 180 * Math::PI) * starsize * -1.1 + 50
    y3 = Math.cos((n * 90.0 + 84.5) / 180 * Math::PI) * starsize * -1.1 + 50
    x4 = Math.sin((n * 90.0 + 5.5) / 180 * Math::PI) * starsize * -1.1 + 50
    y4 = Math.cos((n * 90.0 + 5.5) / 180 * Math::PI) * starsize * -1.1 + 50
    path = "M #{x1} #{y1} A #{starsize * -1.3} #{starsize * -1.3} 1 0 0 #{x2} #{y2}"
    path += "L #{x3} #{y3} A #{starsize * -1.1} #{starsize * -1.1} 1 0 1 #{x4} #{y4}"
    file.puts("<path d=\"#{path}\" stroke=\"#000\" stroke-width=\"#{0}\" fill=\"#FFF\" />")
  end
  path = []
  smallstar = -7.5
  centerDist = 21
  centerAngle = 22.5
  cx = Math.sin(centerAngle / 180 * Math::PI) * centerDist
  cy = Math.cos(centerAngle / 180 * Math::PI) * centerDist
  0.upto(6) do |n|
    x = Math.sin((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar + cx + 50
    y = Math.cos((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar + cy + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  smallstar = -6.5
  0.upto(6) do |n|
    x = Math.sin((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar - cx + 50
    y = Math.cos((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar - cy + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  0.upto(6) do |n|
    x = Math.sin((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar + 32
    y = Math.cos((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  smallstar = -5.5
  0.upto(6) do |n|
    x = Math.sin((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar + 62
    y = Math.cos((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar + 37
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  smallstar = -4
  0.upto(6) do |n|
    x = Math.sin((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar + 57
    y = Math.cos((n * 144.0 + 22.5) / 180 * Math::PI) * smallstar + 51
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  file.puts footer
end

File.open('ussr.svg', 'w') do |file|
  file.puts header
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 144.0 / 180 * Math::PI) * -40 + 50
    y = Math.cos(n * 144.0 / 180 * Math::PI) * -40 + 52
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, false, 4, "#FFF")
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 144.0 / 180 * Math::PI) * -40 + 50
    y = Math.cos(n * 144.0 / 180 * Math::PI) * -40 + 52
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#D00")
  file.puts footer
end

File.open('chc.svg', 'w') do |file|
  file.puts header
  # write_circle(50, 50, 42, file, true, "#FF0")
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 144.0 / 180 * Math::PI) * -40 + 50
    y = Math.cos(n * 144.0 / 180 * Math::PI) * -40 + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, false, 4, "#FF0")
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 144.0 / 180 * Math::PI) * -35 + 50
    y = Math.cos(n * 144.0 / 180 * Math::PI) * -35 + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#D00")
  file.puts footer
end

File.open('vie.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 42, file, true, "#D00")
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 72.0 / 180 * Math::PI) * -35 + 50
    y = Math.cos(n * 72.0 / 180 * Math::PI) * -35 + 50
    path.push([n == 0 ? "M" : "L", x, y])
    x = Math.sin((36.0 + n * 72.0) / 180 * Math::PI) * -17.5 + 50
    y = Math.cos((36.0 + n * 72.0) / 180 * Math::PI) * -17.5 + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#FF0")
  file.puts footer
end

File.open('chb.svg', 'w') do |file|
  file.puts header
  colors = [
    "#DE2119", "#FFC500", "#08639C", "#FFF", "#000"
  ]
  0.upto(4) do |n|
    path = []
    x = Math.sin(n * 72.0 / 180 * Math::PI) * -44 + 50
    y = Math.cos(n * 72.0 / 180 * Math::PI) * -44 + 52
    path.push(["M", x, y])
    x = Math.sin((36.0 + n * 72.0) / 180 * Math::PI) * -17 + 50
    y = Math.cos((36.0 + n * 72.0) / 180 * Math::PI) * -17 + 52
    path.push(["L", x, y])
    path.push(["L", 50, 50])
    x = Math.sin((-36.0 + n * 72.0) / 180 * Math::PI) * -17 + 50
    y = Math.cos((-36.0 + n * 72.0) / 180 * Math::PI) * -17 + 52
    path.push(["L", x, y])
    write_path(path, file, true, 1, colors[n])
  end
  0.upto(4) do |n|
    path = []
    x = Math.sin(n * 72.0 / 180 * Math::PI) * -44 + 50
    y = Math.cos(n * 72.0 / 180 * Math::PI) * -44 + 52
    path.push(["M", x, y])
    x = Math.sin((36.0 + n * 72.0) / 180 * Math::PI) * -17 + 50
    y = Math.cos((36.0 + n * 72.0) / 180 * Math::PI) * -17 + 52
    path.push(["L", x, y])
    path.push(["L", 50, 50])
    x = Math.sin((-36.0 + n * 72.0) / 180 * Math::PI) * -17 + 50
    y = Math.cos((-36.0 + n * 72.0) / 180 * Math::PI) * -17 + 52
    path.push(["L", x, y])
    x = Math.sin(n * 72.0 / 180 * Math::PI) * -44 + 50
    y = Math.cos(n * 72.0 / 180 * Math::PI) * -44 + 52
    path.push(["L", x, y])
    write_path(path, file, false, 2, "#000")
  end
  file.puts footer
end

File.open('nk.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 42, file, true, "#ED1C27")
  write_circle(50, 50, 37, file, true, "#FFF")
  write_circle(50, 50, 35, file, true, "#024fA2")
  write_circle(50, 50, 30, file, true, "#FFF")
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 144.0 / 180 * Math::PI) * -30 + 50
    y = Math.cos(n * 144.0 / 180 * Math::PI) * -30 + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#ED1C27")
  file.puts footer
end

File.open('rsp.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#C60B1E")
  write_circle(50, 50, 26.7, file, true, "#FFC400")
  write_circle(50, 50, 13.3, file, true, "#5D0080")
  file.puts footer
end

File.open('nsp.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#C60B1E")
  write_circle(50, 50, 26.7, file, true, "#FFC400")
  write_circle(50, 50, 8, file, true, "#C60B1E")
  file.puts footer
end

File.open('eth.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#006C3F")
  write_circle(50, 50, 32, file, true, "#FACE00")
  write_circle(50, 50, 24, file, true, "#D40000")
  path = []
  0.upto(3) do |n|
    x = Math.sin(n * 120.0 / 180 * Math::PI) * -24 + 50
    y = Math.cos(n * 120.0 / 180 * Math::PI) * -24 + 50
    path.push([n == 0 ? "M" : "L", x, y])
    x = Math.sin((60 + n * 120.0) / 180 * Math::PI) * -8 + 50
    y = Math.cos((60 + n * 120.0) / 180 * Math::PI) * -8 + 50
    path.push(["L", x, y])
  end
  write_path(path, file, true, 3, "#FACE00")
  path = []
  0.upto(3) do |n|
    x = Math.sin(n * 120.0 / 180 * Math::PI) * -6 + 50
    y = Math.cos(n * 120.0 / 180 * Math::PI) * -6 + 50
    path.push([n == 0 ? "M" : "L", x, y])
    x = Math.sin((60 + n * 120.0) / 180 * Math::PI) * -18 + 50
    y = Math.cos((60 + n * 120.0) / 180 * Math::PI) * -18 + 50
    path.push(["L", x, y])
  end
  write_path(path, file, true, 3, "#FACE00")
  file.puts footer
end

File.open('par.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#D52B1E")
  write_circle(50, 50, 26.7, file, true, "#FFF")
  write_circle(50, 50, 13.3, file, true, "#0038A8")
  file.puts footer
end

File.open('bol.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#D52B1E")
  write_circle(50, 50, 26.7, file, true, "#f9E300")
  write_circle(50, 50, 13.3, file, true, "#007934")
  file.puts footer
end

File.open('doi.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#F15B25")
  write_circle(50, 50, 26.7, file, true, "#FFF")
  write_circle(50, 50, 13.3, file, true, "#006934")
  file.puts footer
end

File.open('pak.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#01411c")
  write_circle(50, 50, 20, file, true, "#FFF")
  file.puts footer
end

File.open('syr.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#007A3D")
  write_circle(50, 50, 26.7, file, true, "#FFF")
  write_circle(50, 50, 13.3, file, true, "#000")
  0.upto(2) do |i|
    path = []
    0.upto(6) do |n|
      x = Math.sin(n * 144.0 / 180 * Math::PI) * -6 + 50 + Math.sin(i * 120.0 / 180 * Math::PI) * 19.5
      y = Math.cos(n * 144.0 / 180 * Math::PI) * -6 + 50 - Math.cos(i * 120.0 / 180 * Math::PI) * 19.5
      path.push([n == 0 ? "M" : "L", x, y])
    end
    write_path(path, file, true, 2, "#CE1126")
  end
  file.puts footer
end

File.open('jor.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#000")
  write_circle(50, 50, 26.7, file, true, "#FFF")
  write_circle(50, 50, 13.3, file, true, "#008D46")
  write_path([
    ["M", 50, 50],
    ["L", Math.sin(135.0 / 180 * Math::PI) * 40 + 50, Math.cos(135.0 / 180 * Math::PI) * 40 + 50],
    ["A", [40, 40], 90, [0, 0],
     [Math.sin(225.0 / 180 * Math::PI) * 40 + 50, Math.cos(225.0 / 180 * Math::PI) * 40 + 50]],
    ["L", 50, 50],
  ], file, true, 2, "#CE1126")
  path = []
  0.upto(8) do |n|
    x = Math.sin(n * 51.4286 / 180 * Math::PI) * -10 + 50
    y = Math.cos(n * 51.4286 / 180 * Math::PI) * -10 + 26
    path.push([n == 0 ? "M" : "L", x, y])
    x = Math.sin((21.7143 + n * 51.4286) / 180 * Math::PI) * -5 + 50
    y = Math.cos((21.7143 + n * 51.4286) / 180 * Math::PI) * -5 + 26
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 2, "#FFF")
  file.puts footer
end

File.open('egy.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#00672B")
  write_circle(50, 50, 26.7, file, true, "#FFF")
  write_circle(50, 50, 13.3, file, true, "#00672B")
  write_circle(50, 50, 10, file, true, "#FFF")
  write_circle(52, 50, 8.5, file, true, "#00672B")
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 144.0 / 180 * Math::PI) * -2.5 + 50
    y = Math.cos(n * 144.0 / 180 * Math::PI) * -2.5 + 45.5
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 1, "#FFF")
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 144.0 / 180 * Math::PI) * -2.5 + 50
    y = Math.cos(n * 144.0 / 180 * Math::PI) * 2.5 + 54.5
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 1, "#FFF")
  path = []
  0.upto(6) do |n|
    y = Math.sin(n * 144.0 / 180 * Math::PI) * -2.5 + 50
    x = Math.cos(n * 144.0 / 180 * Math::PI) * 2.5 + 57.25
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 1, "#FFF")
  file.puts footer
end

File.open('isr.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#FFF")
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 120.0 / 180 * Math::PI) * -30 + 50
    y = Math.cos(n * 120.0 / 180 * Math::PI) * -30 + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, false, 5.5, "#29499D")
  path = []
  0.upto(6) do |n|
    x = Math.sin((180 + n * 120.0) / 180 * Math::PI) * -30 + 50
    y = Math.cos((180 + n * 120.0) / 180 * Math::PI) * -30 + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, false, 5.5, "#29499D")
  file.puts footer
end

File.open('sk.svg', 'w') do |file|
  file.puts header
  write_path([
    ["M", 50, 50],
    ["A", [10.5, 10.5], 180, [0, 1],
     [-Math.sin(135.0 / 180 * Math::PI) * 42 + 50, Math.cos(125.0 / 180 * Math::PI) * 42 + 50]],
    ["A", [21, 21], 180, [0, 1],
     [Math.sin(135.0 / 180 * Math::PI) * 42 + 50, -Math.cos(125.0 / 180 * Math::PI) * 42 + 50]],
    ["A", [10.5, 10.5], 180, [0, 0], [50, 50]],
  ], file, true, 2, "#CD2E3A")
  write_path([
    ["M", 50, 50],
    ["A", [10.5, 10.5], 180, [0, 1],
     [-Math.sin(135.0 / 180 * Math::PI) * 42 + 50, Math.cos(125.0 / 180 * Math::PI) * 42 + 50]],
    ["A", [21, 21], 180, [0, 0],
     [Math.sin(135.0 / 180 * Math::PI) * 42 + 50, -Math.cos(125.0 / 180 * Math::PI) * 42 + 50]],
    ["A", [10.5, 10.5], 180, [0, 0], [50, 50]],
  ], file, true, 2, "#0047a0")
  file.puts footer
end

File.open('cze.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#333")
  write_circle(50, 50, 36, file, true, "#FFF")
  write_path([
    ["M", 50, 50],
    ["L", Math.sin(210.0 / 180 * Math::PI) * 36 + 50, Math.cos(210.0 / 180 * Math::PI) * 36 + 50],
    ["A", [36, 36], 90, [0, 0],
     [Math.sin(330.0 / 180 * Math::PI) * 36 + 50, Math.cos(330.0 / 180 * Math::PI) * 36 + 50]],
    ["L", 50, 50],
  ], file, true, 2, "#11457E")
  write_path([
    ["M", 50, 50],
    ["L", Math.sin(330.0 / 180 * Math::PI) * 36 + 50, Math.cos(330.0 / 180 * Math::PI) * 36 + 50],
    ["A", [36, 36], 90, [0, 0],
     [Math.sin(450.0 / 180 * Math::PI) * 36 + 50, Math.cos(450.0 / 180 * Math::PI) * 36 + 50]],
    ["L", 50, 50],
  ], file, true, 2, "#D7141A")
  file.puts footer
end

File.open('un.svg', 'w') do |file|
  file.puts <<EOF
<svg viewBox="0 0 470 400" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" fill="#FFF">
<circle cx="235" cy="200" r="204" fill="#009EDB"/>
<g transform="scale(0.8) translate(58.75 58.75)">
<path id="branch" d="m121 336c-19-16-22-39-30-59-5-13-14-24-23-35 12 34 5 58 34 82-5-2-10-6-14-9-23-19-57-22-71-53 4 23 22 43 41 56 19 12 43 11 63 18m50 12c3-1 7-1 11-2-14-2-27-7-37-16-15-14-28-28-44-39 17 34 23 48 51 54 0 0-8-1-12-2-30-6-66 2-88-23 9 16 26 29 42 35 26 8 53-1 77-7m40-2c-48 0-73 42-120 14 23 28 60 30 90 11 12-8 23-19 38-19 23 0 48 24 69 46 4-3 7-6 10-9-22-21-54-43-87-43m-135-47s-6-11-8-18c-7-27-3-60-15-86 2 15-4 28-5 42-2 19 5 32 10 41 0 0-7-9-10-14-14-22-43-37-45-64-4 59 37 75 73 99m-14-175c4-8 6-18 8-27-2 4-4 8-7 11-19 16-30 25-35 50l2-22c2-22-10-46 3-65-13 14-20 32-20 50 0 24 14 41 15 64 4-24 24-41 34-61m-7-44c9-8 20-15 28-25 9-12 17-26 29-37-16 7-34 13-45 30-6 10-7 22-12 32m-20 48c4-8 11-16 18-22 18-13 36-30 37-52-10 24-41 28-48 53 0 0 4-15 5-18 5-17 4-37 21-48-33 7-35 43-33 70 0 6 1 11 0 17m5 116s-2-19 1-27c8-24 16-50 15-75-8 30-33 40-22 81-4-8-5-17-8-25-6-22-23-41-18-67-8 23-8 41 0 65 5 18 23 31 32 48"/>
<use transform="matrix(-1,0,0,1,470,0)" xlink:href="#branch"/>
<g id="grid" stroke="#FFF" stroke-width="4" fill="none">
<circle cx="235" cy="167" r="163"/>
<circle cx="235" cy="167" r="129"/>
<circle cx="235" cy="167" r="98"/>
<circle cx="235" cy="167" r="64"/>
<circle cx="235" cy="167" r="33"/>
<path d="m235 4v130m0 66v130m-115-278 92 92m46 46 92 92m-278-115h130m66 0h130m-278 115 92-92m46-46 92-92"/>
</g>
<g id="map" transform="matrix(.1 0 0 .1 211 140)">
<path d="m161 672c4-8 12-40 22-30s16 0 16 0 5 5 2 15c-2 10-5 20-11 22-6 1-11 5-19 6-6 1-10-13-10-13zm82-13c2-2 5 8 10 6 5-1 7 9 2 9s-5 6-5 9 0 9-4 13-7 1-12-1c-5-3-7-3-14-3-6 0-1 10-1 10s-26-1-21-5 10-5 6-8 0-5 0-10 12-3 9-6c-4-4 0-18 6-10l4-9c-4-4-1-5-9-8-7-3-1-18-1-18l1-10c2-13 27-14 29-3 1 11 0 19 0 19l7 3s-1 8-7 8 0 4-4 8zm921-608c-7 7-22 10-22 10l-5 19-8 7s2 5 0 17-17 19-17 19l-7 8s-40 2-45 0c-15-7-5-27 5-25s-2-29-2-29l13-2s2-30 7-30-2-10-8-15c-7-5-15-22-22-20s-33 0-33 0l-5 10-18 3s2 13-2 17c-10 12-48 37-32-5l5-10v-15l-30-2s-15-5-15-12-2-15-2-15l-35-39-42-5-3-8-25-3c-30-15-57-2-52 24 5 25 13 35-3 35-17 0-20-13-20-13s-13-5-13 2-5 20 0 27-7 17-12 12-18-20-15-25-23-37 3-42c27-5-2-20 8-24l13-7h13l8-7-22-3-13-2-25-2c-25 17-30 37-30 37-13 25-45-10-33-24s-37-2-45 5-33 3-33 3c-5 15-28-2-22-12 7-10 7-17 7-17l-8-2-10 19c-23 0-30 13-25 22 5 8-7-2-10 10s2 12 12 17-5 5 2 13 27 0 15 12-35 7-35 7c-2 15-33 12-37 7-3-5-28-35-28-35l-32-2c-3-24 15-12 22-30 7-19 10-49 10-49s-27-2-28 7c-2 8-18 14-18 14s-13 5-8 12-10 10-10 10 3 11-2 15c-13 14-47 2-52-3l-20-8-20-13-23 10-7 7h-25l-2 20 45 5 3 42-18-6h-12l-5-10-10-2v37l10 8 8 8 17 2 3 20 42 2 5 8 25 2 48 49-3 15-8 5c3 12-22 5-22 5v10l12 2 12 7 17-29c18-12 27 5 28 15 2 10-8 8-8 8v24l10 3c17 20-7 32-7 32l-5 17c-5 15-23 12-23 12l-7 10-20 5 39 5c4-14 14-17 19-10s5 19 5 19l10 2-2 19 10 3v54l12 13c20-8 20 5 10 12s-3 37-3 37l-8 8v14l-10 7v19c-17-8-37-5-42 0-15-10-47-7-47 2 10 13-12 17-12 17l-12 13c8 17-8 19-8 19v32l-20 19 2 44c0 12 25 13 30 7 5-7 25 14 25 14h15l3-30-10-5v-49l17-19c20-7 13 44 13 49 2 19 10 17 18 13 17-7 3 19-10 17s-5 17-5 17l8 3-15 12-13 15-17-5-20-2-7-12-12-2-2 24-8 10-20 20c27 0-3 19-10 19 15 5-2 20-40 8v12l-13 2 12 13 13 2-5 29c0 22-55 7-60 2l-2 30-10 2 2 20-2 29 18-3v12l45 2 65-69 38-8c3-17 20 3 20 3 17-2 20 10 20 10l22 3c18 5 7 7 8 14 2 10 10 7 10 7l3-22 10 2-10-12-18-8-20-8c-13-19 3-15 17-13h22s25 34 25 42 12 10 12 10l15-2 5 12h15l5 10h30l2-15-28-5-2-17-20-5c-7-29 5-37 13-24l10 2-3-25 12-3-3-35-10-3v-12l42 2c-3-22 2-32 2-32h12l2 8 51 5 36-41c-2-3 4-5 0-9-5-5-12 0-20-5s0-34-2-40c-2-7 28-17 23-2s0 22 0 22c22-20 40 2 38 7s12 10 20 5 18 15 15 25-33 8-35-2-7-7-10-2-18 8-27 3c-2-1-2-2-3-3l-36 41h2c20 12 10 27 3 30s-18 3-18 3l-3 7-43 3-3 17c-22-3-30 20-25 32s0 22 0 22l18 8 23-7c3-17 18-20 32-30 13-10 35 19 28 32s-7 19-7 19l2 15-17 7-13 7-2 8h-45l-8 8-22 2-7 10-15 2s-25 12-15 25c10 14-42 12-53-7-3 17-22 2-22 2l-18-5-2-25c-3-17-35-17-33-5s-60 5-60 5l-20 10-18 11-2 8-30 3-13 7-5-10h-13l-13 19c-35 2-68 22-65 30s-13 17-13 17l-15 5-10 15-20 7-3 35-10 7v15l-12 3v8l-17 2 10 25 13 7c23 3 13 32 13 32l13 2 7 19 13 27c5 20 20 15 27 14 7-2 13 20 13 20l66 2s-3 7 8 10c12 3 88 7 91 2-3-15 42-19 60-5 18 13 43 5 43 5l25 30 17 37 28 8 20 5 7 29 15 2 5 19c18 13-5 42-5 42v37l13 7-2 14 22 22 25 2 63 67 50 15 8 27 13-2 10-8 40-2 20-19 22-3 185-157-17-10v-37c30-22 32-61 3-64-21-3-12-25 8-29l12-5v-15l38-35v-27l-83-69c-37-13 0-94 25-93 25 2-2-125-2-125l-13-7 3-41h-18l-30 39-8 27c-3 35-106 29-111 24s-40-20-40-20-27-22-32-15-28-8-28-3-22-12-22-12l-33-12 25-5-5-20 43 22c5 7 27 5 27 5l7 8s13-2 22 8c8 10 52 2 52 2l12 10 18 7 52 2 2-32 10-10-2-20 12-10v-17l10-3 2-37 8-2v-81l-25-24c-2 8-28 8-28 8s-7 12-12 12 7 15 3 25c-3 10-17 10-17 10l-25 7-7 8h-27l-3-22 30-8 17-8 8-17c2-17 22-15 22-15s38-32 40-47 15-57 38-57h43c17-7 12-29 12-29l22-3 3 12s30 3 33-2 10-17 18-12 35-12 35-12c2-12 43-7 43-7l5-15s-28-39-33-39-32-24-35-15c-27-7-25-44-25-44l-10-24c0-14-25-42-30-39-25-19-7-40 0-42s23-25 23-25l8-24 28-8 3-22-15-2s17-30 25-30 63 0 68-3 15-30 15-35 13-7 18-8c5-2 17-15 20-22 9-17-2-59-9-52zm461 539c-1-3-2-6-5-7-7-3-20 2-26 6l6 8c6-4 15-6 16-5v-1zm43 201-10-1c-1 8 1 18 9 19l2-10s-1-4-1-8zm37-40c3 10 6 20 6 21l9-4s-4-10-6-20zm22-8v-2c0-3-1-7-3-11l-9 5c1 2 1 5 2 7 0 3 1 6 3 8 2 1 4 2 7 1l-2-10c0 1 1 1 2 2zm-85 72c7-4 16-13 15 6s-9 13-15 19-10-19 0-25zm-401 130 1-15 16 2-1 14zm1 33c-2-9-12-12-13-12l-3 10c1 0 2 1 3 2l2 9c-1 1-2 2-2 3l7 7c5-8 7-13 6-19zm-1243 312-10 9-5 4 5 4 12 8 6-8-7-5 5-4zm118 121-4 9 10 5-3 4 7 7 13-13-6-4zm-459-2170 10 10-7 7-10-10zm302 315 10 8-6 8-10-8zm-38 7 2 19h25c10 0-8-12-8-12s-20 2-19-7zm548-470-17-2-1 10 14 1 11 17 8-6-11-18-2-2zm45-354-5 9 13 8 3 2 2-2 19-12-6-8-15 10zm89 48-8-9-7 8 15 15 3-3 17-14-7-8zm-552 351c-1-6 33-7 38-2s2 14 17 14 8 10 7 15c-2 5-18 3-20-2s-27-7-27-7-13-10-15-18zm191-19c26 8 35 2 37-5s3-8 13-10-2-22-12-20-20-3-22-12c-2-8-18-30-20-13s-12 17-10 29c3 11 8 29 14 31zm165-285c-4-15-25 19-3 25 22 7 43 0 43 0l5-10 83 2c7-7 10-17 10-17s20-7 28-3c8 3 2-24-7-20-8 3-25 2-25 2h-30c-2-12-28-7-30 0-1 6-11 8-11 8l-38 3c-4 10-23 17-25 10zm3 83-22-22v-19l-7-7-7-24-22-7-22 8-23 15-25 3-13 15 53 5 10 17 38 3 25 25c23 10 28 0 15-12zm77 162 7-16 9 5-7 15zm497-17c-3-13 33-25 42-15 8 10 32 12 35 62 1 18-30-19-30-19l-25-8c-14-3-21-11-22-20zm-175 44c-5 15-7 35-15 35s-5 22-5 22 22 0 28 2c7 2 7 19 7 19 25-2 35 32 32 41-3 8 10 8 10 8s0 27-3 34 22 12 28 22c7 10-3 44-8 46s13 7 12 15c-2 8 5 0 7 14 2 13 5 42 5 42l23 2c3-22 46-23 53-20 28 10 50 54 50 64s-18 12-18 12l3 49c28 8 52 49 48 56-3 7 20 5 20 5 3-30 32-20 33-10 2 10 7 32 7 32l8 15 12 12 18-2 5 10 22 3s18 20 20 25 27 3 33 5c7 2 17 7 18 15 2 8 12 22 12 22s20 5 22 12 10 22 10 22l17 14 2 15 18 2 5 20 30-2 17-12c22-12 37-27 38-34 2-7 5-32 22-27s5-37 5-37-23-17-22-25c2-8-23-25-22-32 2-7-22-20-20-27s-12-25-12-25l-25-24-3-15-20-2-40-49 2-14-12-2v-19l-12-7-18-2-37-40-3-19h-18l3-35c12-15 5-44 5-44s-23 12-35 7 5-17 5-17v-13l-10-10s-28 3-30-2-7-27-7-27l-2-29-12-5-2-10-18 2v-20l-10-3-10-5-2-20-37-2-12-17-13-20-42-3-10-10-17-3-12-5-5 8-32 2-2 10c-14 7-80 0-82 5zm-306-10c3 5 23 10 23 10 13 0 22 10 22 15s18 3 18 3l2-12-13-17-12-8s-18-2-18-7c0-4-19 11-22 16zm0 57-13-3v15l18 2zm185 186v-13s-2-13-10-13-23-10-20-17-28-14-28-14-28-27-18-24 5-12 5-12-20 3-25 2c-5-2-3-17-3-17s-20-5-20 0 7 5 10 15 2 27 17 30 18 7 20 14 20 8 20 8l13 7zm13 45c-2-7-5-30 5-29 10 2 3 0 15 5s13-8 13-8h18l23 19-3 15-17 2c-8-13-25-8-22 3 3 12-8 34-15 35-7 2-28 2-27-8 3-10 10-34 10-34zm274 230 12-37c-17-3-13-22-13-22-2-15-25-32-33-27s-5-35-5-35 15-10 22-5-57-84-70-76-43-8-42-24c2-15-60-66-60-66s-20-13-23-3-10 17 0 22 8-8 20 3c12 12 33 27 25 37s-18 14-18 14l12 14h18l3 29s20 10 25 22 5 19 0 25c-5 7-15 19-13 30 2 12 15 17 15 17l13 2 10 5v22c13-3 35 15 33 27s3 5 20 17 12 14 23 22c11 7 21 2 26-13zm-382 216c0 5-3 12 7 14s28-7 30 3 2 17 15 22 22 7 32 7 32-3 32-3 24 4 28 8c18 19 30 24 35 15 5-8-2-27-3-34-2-7-25-39-33-32s-10 0-25 5-47 2-48-5c-2-7-25-10-25-17s-17-15-15-5-12 15-15 12c-5-4-15 10-15 10zm-83 18-2 12 18 2s8 7 8 12 12 10 18 10c7 0 25-14 25-14s8-24 2-22c-7 2-20 12-22 2s-22-5-22-5zm-86 19 5-1 3 9-5 2zm6-16 10-2 3 15-9 2zm28 2 1 10 36-1v-10zm324-8 17-2 1 10-17 2zm44 37 5-12 9 4-5 12zm145-169 17-1 1 10-17 1zm28 10h10v8h-10zm30-142-10 1-2-15 10-1zm-10 210h10v12h-10zm22 6 9 4-5 11-9-5zm-49-133c10 0-3 39 23 35 27-3 2 12 22 13 20 2 15-15 22-27s3-19-8-22c-12-3-12-3-15-17-3-13-17-17-17-17l-5-20-22 13-22 29c0 24 12 13 22 13zm65 92c13-7 42-7 40-17s17-13 17-13l5 20 15 10 2 19s5-3-13 2-7 13-7 13l-40 2-5-17zm-215 141c8-2 28-3 32 2 3 5-12 12-12 12l-20 3c-6-8-8-15 0-17zm107-15c9 9-50 7-50 0s5-30 20-25 17-30 17-30-13 2-2-5c12-7 0-17-5-22s-10-14-10-14h23c10-7 13-39 13-39 20 7 30-7 30-7s3 10 10 19c7 8-17 12-8 17 8 5 12 20 8 25-3 5-22 2-22-5s-7 8 0 17c7 8-8 20-12 20-3 0-25 3-7 14 18 10 38 5 38 5s15-2 20 7c5 8-2 10-10 10s-48-3-48-3-10 11-5 16zm194-191c-5-7-10-12-17-15s-12-7-18-7c-7 0-13-7-10-15s-5-12-5-19 5-7 13-2 7 7 13 15c7 8 10 17 17 15s12 15 18 10c7-5 5 12 5 12zm-16 16c5 7 15 12 15 19s-3 12 7 13c10 2 17-2 20 7 3 8 3 22 2 29-2 7 2 17 10 17s10 2 10 7 10-19 10-19c-8-7-15-22-15-22s-8-24-8-27-12-7-17-8c-5-2-13-17-13-17zm108 273-7-15s0-13 3-20-7-13-12-15-3-15-5-22-13-12-13-12-3-25-3-30-15-12-10-17 8-12 13-15-5-27 3-22 8 14 12 20c3 7-2 30 7 35 8 5-2 22 12 22 13 0 5 32 5 32s-3 24 5 25c8 2 3 42 3 42zm5 129 5-10 9 5-5 10zm11-55 10 1-1 14-10-2zm-21-56-13-2-30 5-17 32s8 5 15 17 10 81-10 93 2 5 2 5l-3 37c5 17 13 8 18 0s10-10 17-19c7-8 17-24 18-35 2-12 10-30 5-35s5-29 5-29 7-14 0-27c-7-14 2-29 7-35zm-73-172h-25s8 3-15-19-38 5-38 5l-27 3v27l-13 5 2 17 18-2s0 20 5 12 47 2 43 22c-1 8 42 30 37 57 22 3 17 25 17 25l28 3 8-17 8 2v-10l-18-5-3-54-12-8 3-14-13-5 7-22zm-62 414 10-4-4-8-2-6-5 3-12 7-11-7-5 9 13 8 3 2 2-2 10-5zm44-22 18 3 2-10-18-3zm-34 216c-7-10 33-27 40-7s0 17-7 15c-6-2-23 5-33-8zm-172 325h12v32h-12zm77 309c-3 13-15 20-22 15s8 8 12 15c3 7 13 7 17 0 3-7 2-22 5-29 3-6-10-8-12-1zm37 68 15 7 2 29c20 20 85 3 85-2s-3-62-3-62l-8-8-2-42c7-22-32-54-35-47s-25 2-25 8c0 7-13 40-7 52 7 12-5 12-7 24-2 10-19 30-15 41zm-468-361-5-8-14 8 6 9zm-254 33c-8 8-6 15 0 21m52 20 11-19-9-3-12 8 5 5zm-10-527c7 15 5 37 30 54 8 6-5 17-13 12s-32-42-32-42v-22c5-13 12-8 15-2zm-88 88c4 15 3-24 10-22s2-24 2-24l-30 22c14 2 16 17 18 24zm-90 108c-2 20-27 27-27 27l-18-5-10-8-2-24 15-2 3 10zm-27-204v-24l-3-22-25-12-18 17-3 24v15l-17 3-3 46-13 5 2 17-36 10-3 22-13 8-7 20-8 49s15 29 23 15c8-13 22-15 22-15l5-12 45 2c3-19 25-12 25-3 0 8 17 2 17 2l12-19h18l2-20 8-5v-30c27-8 23-34 23-34l7-8-3-12c-13-5-7-17 2-14 8 3-12-15-12-15-10 8-18-10-18-10zm-76-69-13 3-30 29-2 13-8 12-10 25-35 2-7 30 5 26 30 12 3-17 10-5 2-17 7-12 10-12 3-13 17-10 20-4 8-10 3-20 2-15 7-11 20-8v-32h-10l-2-12-18-2-4 9h-8l-2 13h10l2 11-7 6zm-528 203c0 4-3 7-7 7s-7-3-7-7 3-7 7-7 7 3 7 7zm-1 193c0 4-3 7-7 7s-7-3-7-7 3-7 7-7 7 3 7 7zm-18-28c4 0 7-3 7-7s-3-7-7-7-7 3-7 7 3 7 7 7zm-20 40-14 2v12l14-2zm15-86-12 2-1 13 13 2zm-3-91 1-12-25 17-16-10v40l26 36 10-24 4-15-12-5 2-25zm-10-142-30-3 2 12h8c13 24 2 81 2 81s-20 2-23-8-12 22-5 27 30 0 32 19 15-12 15-12zm670-334h-18l-3-37 10-7v-19h-58l-2-19 8-5-13-5-10 13-3 15-17 3v8h-12v22l-47 39-93-3c-7 15-23-2-23-2-3-10-27 0-27 0 0 19-32-8-32-8l-58-42c-33-30-83 8-85 17 2 24-38 5-38 5s-33-10-38 3-27 10-27 10l-3 7-17 3-3 10-20 3 50-2c13-2-5 29-13 27l-23 2-8 8h-22l-10 14-32-2s-18 15-17 20c2 5-3 20-8 20s-15 15-12 20-10 22-10 22l-3 17-10 3v46l-20 14v20l-30 32 3 27-25 27 3 27-15 5-3 12-7 35 17 2c8-3 7 22 0 25s-25 10-15 17-27 5-27-5-20-19-25-15c-5 3-13-15-13-15-18-19-75 2-75 2l-8 27c-18 3-30 34-30 34-15 5-27 24-22 29s-8 7-8 7v37l-8 12 2 40c10 0 8 19 8 19-17 2-13 24-13 24l-35 12-7 10-43-2-12 12-12-12h-83l-3-8-17-3-2-19-25 2-5 10-27 2c2 17-27 42-30 35s-22-25-13-29c8-3 30-7 30-7v-12l-62-2-7 10-25 2v27l-12 3c-8 5 2 24 2 24 12 12-2 30-2 30-10 10 8 29 8 29 13 3-8 13-8 13 3 17 13 22 13 22-10 17 7 25 7 25l2 29 12 7v19l7 12h27l-2-42c-23-27 20-34 22-24s20 15 20 15c3 25 32 40 40 15s15-10 20 2 37 41 37 41h25l3 24c28-2 37 2 48 40 12 39 43 49 43 49l23-2c0-20 23 3 23 14 0 10 45 49 45 49l45 10 42 34 32-3h13c8-29 48 2 52 12 3 10 30 27 33 19s22-3 25 22 15 20 15 20l95-2 33-29 85-2c43-2 17-61 8-61-15-12 5-61 5-61l-121-113c-28 0-3-41-3-41 22-14-5-35-5-35 3-20-12-44-12-44-30-20-22-59-22-59v-27c-25-24 10-27 10-27 12-20-8-35-8-35l-2-22-27-3-3-79-60-86c-12-3-3-24-3-24 15-8-3-29-3-29l-2-37 35-3 8-13h17l-2-44c8-22 28-10 28-10l23 2 13-25 3-20-18-2c-20-12-10-56-10-56 32-47 68-20 68-20l23-2c35 24 3 67 3 67-7 10-3 42-3 42l8 54-22 19c-18 10-18 34 2 39 13 2 8 34-12 12-30 0 17 27 3 20 30 15 23-13 23-13l40-32c15-12 42 25 42 30s66 2 66 2c18 12 25 42 25 42 18-24 57-2 28 12 27 17 27 32 27 32 22-7 22 10 22 15s7-25 7-25c-25-19 33-25 17 8l-10 15 17 13 2 39c37-3 27-49 27-49l17-3c0-15 12-7 12-7-12-57 27-67 27-67 22-5 23-51 23-51-15-7-7-30 10-10s-10-41-10-41l-13-12-18-2-2-19h-30l-5 24-11 5-3-7-5 19h-30l-2-20 18-5 7-10 5-27h22l28-8c2-29 17-22 17-22l25 20 2 10-10 5-2 14 5 19h13c5-27 40-27 50-10l10-24c-23-12 0-30 6-22 7 8 22-22 22-22s12 15 0-5 8-30 8-30c-3-20 22-17 22-17l2-27-23-2c-5 24-25 3-15-2s20-15 20-15v-17l10-3 2-17h25l22-10 5-8 23-2 33-30-3-13c-20 0 0-15 0-15zm-903 1517-13-20 20 3 21 18 9 22-12 7-7-10-16-5zm-367-506 8 23 12 9 11 25-6 12-19-17-13-19-7-15-11-30zm-100-90h-8v17h13v22h10l-2-25-13-5zm1308-1028 10-2 2 10-10 2zm12-6 3-10 13 4-2 10zm24-10 1-10-11-2-2 10zm17-22h13v10h-13zm85 12 1-10 12 1-2 10zm33 7 1-10-12-2-1 10zm12 1h13v10h-13zm15 17v12l10-1v-12z"/>
</g>
</g>
</svg>
EOF
end

File.open('red.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#FFF")
  write_circle(50, 50, 30, file, true, "#B00")
  starsize = -28
  path = []
  0.upto(6) do |n|
    x = Math.sin(n * 144.0 / 180 * Math::PI) * starsize + 50
    y = Math.cos(n * 144.0 / 180 * Math::PI) * starsize + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 3, "#FFF")
  file.puts footer
end

File.open('blue.svg', 'w') do |file|
  file.puts header
  write_circle(50, 50, 40, file, true, "#FFF")
  write_circle(50, 50, 30, file, true, "#00B")
  write_circle(50, 50, 12, file, true, "#FFF")
  file.puts footer
end

# <path d="M 512 0 h 512 0 v 0 384 h -512 0 z" style="fill: #0b89c6;" />
# <path d="M 0 384 h 512 0 v 0 384 h -512 0 z" style="fill: #0b89c6;" />
# <path d="M 730.1 387.8 v -8.6 h 89.6 v 8.6 H 730.1 Z m -524.8 0 v -8.6 h 89.6 v 8.6 H 77.3 Z m 302.9 213.3 h 8.6 v 89.6 h -8.6 v -89.6 Z m 0 -524.8 h 8.6 v 89.6 h -8.6 V 76.3 Z m 195.4 306.9 H 512.3 l 34.5 -36 l -30.2 -135.5 c 0 -1.5 1.4 -1.5 1.4 0 l 40.3 126.8 l 145.3 44.7 Z m -46.1 -25.9 c -10 -60.6 -57.5 -109.6 -119.4 -121.1 l 4.4 11.5 c 51.8 11.5 93.5 53.3 105 106.7 l 10 2.9 Z M 512.3 573.5 V 383.2 l 34.5 33.2 l 136.6 -28.9 s 1.5 1.5 0 1.5 l -128 40.3 l -43.1 144.2 Z m 24.4 -44.7 c 61.9 -10.1 110.8 -59.1 120.8 -119.6 l -11.5 4.3 c -11.5 51.9 -53.2 93.7 -105 103.8 l -4.3 11.5 Z M 320.9 383.2 h 191.4 l -34.6 34.6 l 30.2 135.5 c 0 1.5 -1.4 1.5 -1.4 0 l -40.3 -126.8 l -145.3 -43.3 Z m 46.1 24.5 c 10 60.6 57.5 109.6 119.4 121.1 l -4.4 -11.5 c -51.7 -11.6 -93.5 -53.4 -105 -106.7 l -10 -2.9 Z m 145.3 -216.2 v 191.7 l -34.6 -34.6 l -136.6 28.8 s -1.5 -1.4 0 -1.4 l 128 -40.4 l 43.2 -144.1 Z m -24.5 44.7 C 425.9 246.3 377 295.3 367 355.8 l 11.5 -4.3 c 11.5 -51.9 53.2 -93.7 105 -103.8 l 4.3 -11.5 Z" fill="#fff"/>

File.open('nato.svg', 'w') do |file|
  file.puts <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="272 144 480 480">
<path d="M 730.1 387.8 m -524.8 0 m 302.9 213.3 m 0 -524.8 m 195.4 306.9 H 512.3 l 34.5 -36 l -30.2 -135.5 c 0 -1.5 1.4 -1.5 1.4 0 l 40.3 126.8 l 145.3 44.7 Z m -46.1 -25.9 c -10 -60.6 -57.5 -109.6 -119.4 -121.1 l 4.4 11.5 c 51.8 11.5 93.5 53.3 105 106.7 l 10 2.9 Z M 512.3 573.5 V 383.2 l 34.5 33.2 l 136.6 -28.9 s 1.5 1.5 0 1.5 l -128 40.3 l -43.1 144.2 Z m 24.4 -44.7 c 61.9 -10.1 110.8 -59.1 120.8 -119.6 l -11.5 4.3 c -11.5 51.9 -53.2 93.7 -105 103.8 l -4.3 11.5 Z M 320.9 383.2 h 191.4 l -34.6 34.6 l 30.2 135.5 c 0 1.5 -1.4 1.5 -1.4 0 l -40.3 -126.8 l -145.3 -43.3 Z m 46.1 24.5 c 10 60.6 57.5 109.6 119.4 121.1 l -4.4 -11.5 c -51.7 -11.6 -93.5 -53.4 -105 -106.7 l -10 -2.9 Z m 145.3 -216.2 v 191.7 l -34.6 -34.6 l -136.6 28.8 s -1.5 -1.4 0 -1.4 l 128 -40.4 l 43.2 -144.1 Z m -24.5 44.7 C 425.9 246.3 377 295.3 367 355.8 l 11.5 -4.3 c 11.5 -51.9 53.2 -93.7 105 -103.8 l 4.3 -11.5 Z" fill="#fff"/>
</svg>
EOF
end

File.open("wp.svg", "w") do |file|
	cx = 275.7
	cy = 234.1
	r = 203
	path = []
  0.upto(6) do |n|
    x = Math.sin(n * 72.0 / 180 * Math::PI) * r + cx
    y = -Math.cos(n * 72.0 / 180 * Math::PI) * r + cy
    path.push(n == 0 ? "M" : "L")
		path.push(x)
		path.push(y)
    x = Math.sin((n * 72.0 + 36.0) / 180 * Math::PI) * r * 0.5 + cx
    y = -Math.cos((n * 72.0 + 36.0) / 180 * Math::PI) * r * 0.5 + cy
    path.push("L")
		path.push(x)
		path.push(y)
  end
	file.puts <<EOF	
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<svg version="1.1" viewBox="40 0 470 470" xmlns="http://www.w3.org/2000/svg">
<style type="text/css">
	.st2{fill:#FFC764;}
</style>
<g>
	<path d="#{path.join(" ")}" style="stroke: #FFC764; stroke-width: 9; fill: #D93427;"/>
  <circle cx="275.7" cy="233.7" r="132.1" style="fill: #BB7B53;" />
	<polygon class="st2" points="194.1,402.3 194.1,402.3 194.1,402.3  " />
	<polygon class="st2" points="287.2,337.3 277.8,336 273.6,327.5 269.4,336 260.1,337.3 266.8,344 265.2,353.3 273.6,348.9    282,353.3 280.4,344  " />
	<path class="st2" d="M277.7,177.2c0.2,0,0.3,0,0.5,0l0.8-20.1c-1.1,0-2.2-0.1-3.3-0.1h-0.1v20.2C276.3,177.2,277,177.2,277.7,177.2   z" />
	<path class="st2" d="M327.3,290.3l-17.8-19.5c-0.6,0.5-1.1,1.1-1.6,1.6l16.8,20.2C325.6,291.8,326.5,291.1,327.3,290.3z" />
	<path class="st2" d="M293.7,179.3l6.1-18.4c-1.1-0.4-2.3-0.7-3.4-1l-5.3,18.8C292,178.9,292.9,179.1,293.7,179.3z" />
	<path class="st2" d="M337.6,188.4c-0.3-0.4-0.6-0.8-0.8-1.2l-1.5,1.2H337.6z" />
	<path class="st2" d="M243.3,298.9c-1-0.4-2-0.8-3-1.4l-1.8,3.2c1,0.6,2.1,1.1,3.1,1.6L243.3,298.9z" />
	<path class="st2" d="M327,262.2l15.7,8.8c0.6-1,1.1-2.1,1.7-3.1l-13.1-6.5C329.8,261.6,328.4,261.9,327,262.2z" />
	<path class="st2" d="M224.3,290.2c-0.1,0-0.2,0-0.3,0c0,0,0.1,0.1,0.1,0.1L224.3,290.2z" />
	<path class="st2" d="M224.6,195.2c0.4-0.9,0.9-1.8,1.5-2.6l-9.4-7.8c-0.7,0.9-1.5,1.8-2.2,2.8L224.6,195.2z" />
	<path class="st2" d="M262.3,177.3l-4.3-18.2c-1.1,0.3-2.3,0.6-3.4,0.9l5,17.5C260.5,177.4,261.4,177.3,262.3,177.3z" />
	<path class="st2" d="M227.8,209.9l0.5,0.2C228.1,209.4,227.9,209,227.8,209.9z" />
	<path class="st2" d="M207.4,203.7l-1.8-0.8c-0.1,0.3-0.2,0.5-0.3,0.8H207.4z" />
	<path class="st2" d="M303,277.6c-0.6,0.6-1.2,1.2-1.8,1.7l11.9,21.2c1-0.6,2-1.2,3-1.8L303,277.6z" />
	<path class="st2" d="M341.7,259.2c-2,0.1-3.9,0.3-5.3,0.8c-0.2,0.1-0.4,0.1-0.6,0.2l10.1,4.5c0.5-1.1,0.9-2.2,1.4-3.3L341.7,259.2z   " />
	<path class="st2" d="M299.3,280.9c-0.7,0.5-1.3,1.1-2,1.6l9.4,21.2c1.1-0.5,2.2-1,3.2-1.5L299.3,280.9z" />
	<path class="st2" d="M250,300.3c-1.2-0.1-2.3-0.2-3.4-0.5l-1.8,4c1.1,0.5,2.2,0.9,3.3,1.4L250,300.3z" />
	<path class="st2" d="M315,266.3l19.6,16.3c0.8-0.9,1.5-1.8,2.2-2.8L317.3,265C316.5,265.4,315.8,265.8,315,266.3z" />
	<path class="st2" d="M237.4,295.7c-0.1-0.1-0.3-0.2-0.4-0.3c-0.7-0.5-1.5-1.1-2.4-1.7l-2.2,3.2c1,0.7,2,1.3,3,1.9L237.4,295.7z" />
	<path class="st2" d="M222.7,210.4l-0.7-0.3h-7.5C217.3,210.2,220,210.3,222.7,210.4z" />
	<path class="st2" d="M304.8,268.6l0.4,0.5c0.7-0.5,1-1.1,1.3-1.7l0,0C305.9,267.8,305.3,268.2,304.8,268.6z" />
	<path class="st2" d="M304.6,275.8l14.4,21c1-0.7,1.9-1.3,2.8-2.1l-15.7-20.7C305.7,274.6,305.2,275.2,304.6,275.8z" />
	<path class="st2" d="M321.3,259l1,0.6c0.4-0.1,0.8-0.3,1.2-0.5c0.5-0.3,1-0.6,1.5-1l-0.4-0.2C323.5,258.3,322.4,258.6,321.3,259z" />
	<path class="st2" d="M238,184c0.9-0.4,1.7-0.9,2.6-1.3l-8.4-12.1c-1,0.7-1.9,1.4-2.9,2.1L238,184z" />
	<path class="st2" d="M273,177.2l-1-20.1c-1.2,0.1-2.4,0.1-3.5,0.3l1.9,19.8C271.2,177.2,272.1,177.2,273,177.2z" />
	<path class="st2" d="M306.1,184.3c0.8,0.4,1.6,0.9,2.3,1.3l10.4-15.3c-1-0.7-1.9-1.3-2.9-1.9L306.1,184.3z" />
	<path class="st2" d="M293.1,285.5l7,20.8c1.1-0.4,2.2-0.8,3.3-1.2l-8.2-21.1C294.6,284.5,293.9,285,293.1,285.5z" />
	<path class="st2" d="M254,177.9c0.9-0.1,1.9-0.2,2.8-0.3l-5.6-16.6c-1.1,0.4-2.2,0.8-3.3,1.2L254,177.9z" />
	<path class="st2" d="M272.8,298.7l-0.5,11.5c1.1,0.1,2.3,0.1,3.4,0.1h0l0-12.3C274.8,298.3,273.8,298.5,272.8,298.7z" />
	<path class="st2" d="M311.2,269.2l18.7,18.7c0.8-0.8,1.7-1.7,2.4-2.6L313,267.7C312.4,268.1,311.8,268.6,311.2,269.2z" />
	<path class="st2" d="M283.4,177.4l2.7-19.7c-1.2-0.2-2.3-0.3-3.5-0.4l-1.8,19.9C281.6,177.3,282.5,177.4,283.4,177.4z" />
	<path class="st2" d="M302.3,270.4c0.3-0.1,0.7-0.2,1-0.3l-0.2-0.3C302.8,270,302.6,270.2,302.3,270.4z" />
	<path class="st2" d="M243.1,181.3c0.8-0.4,1.7-0.9,2.6-1.3l-7.4-13.3c-1,0.6-2,1.2-3,1.8L243.1,181.3z" />
	<path class="st2" d="M281.4,294.8c-0.9,0.7-1.8,1.3-2.8,1.8l0.6,13.5c1.2-0.1,2.4-0.1,3.5-0.2L281.4,294.8z" />
	<path class="st2" d="M296.3,180.1c0.8,0.3,1.7,0.6,2.5,0.9l7.7-17.5c-1.1-0.5-2.2-0.9-3.3-1.3L296.3,180.1z" />
	<path class="st2" d="M210.5,193.4l12.5,7.7c0.1-1,0.3-2.1,0.6-3.1l-11.1-7.6C211.8,191.4,211.1,192.4,210.5,193.4z" />
	<path class="st2" d="M312.8,188.4h0.3l11.4-13.9c-0.9-0.7-1.8-1.5-2.8-2.2l-11,14.6C311.4,187.5,312.1,187.9,312.8,188.4z" />
	<path class="st2" d="M215.2,203.7h3.7c0.7,0,1.4-0.2,2.1-0.3l-12.3-6.9c-0.6,1-1.1,2.1-1.7,3.2L215.2,203.7z" />
	<path class="st2" d="M301.3,181.9c0.8,0.3,1.6,0.7,2.4,1.1l9.1-16.4c-1-0.6-2.1-1.1-3.1-1.6L301.3,181.9z" />
	<path class="st2" d="M318.6,260.2L318.6,260.2C318.6,260.2,318.6,260.2,318.6,260.2C318.6,260.2,318.6,260.2,318.6,260.2z" />
	<path class="st2" d="M316.7,188.4h4l9.1-9.1c-0.8-0.8-1.7-1.6-2.6-2.4L316.7,188.4z" />
	<path class="st2" d="M290.9,287c-0.8,0.5-1.5,1.1-2.3,1.6l4.6,19.6c1.1-0.3,2.3-0.6,3.4-0.9L290.9,287z" />
	<path class="st2" d="M228,190.3c0.7-0.7,1.4-1.4,2.2-2l-8.7-8.7c-0.8,0.8-1.6,1.7-2.4,2.5L228,190.3z" />
	<path class="st2" d="M284,292.6l2.4,17c1.2-0.2,2.3-0.4,3.5-0.6l-3.5-18.5C285.5,291.1,284.8,291.8,284,292.6z" />
	<path class="st2" d="M224,177.1l8.6,9.4c0.9-0.5,1.8-0.9,2.7-1.3c0,0,0,0,0,0l-8.7-10.4C225.7,175.6,224.8,176.3,224,177.1z" />
	<path class="st2" d="M329.8,188.4l4.7-3.9c-0.7-0.9-1.5-1.8-2.3-2.6l-7.2,6.6H329.8z" />
	<path class="st2" d="M286,177.7c0.9,0.1,1.7,0.2,2.6,0.4L293,159c-1.1-0.3-2.3-0.5-3.4-0.7L286,177.7z" />
	<path class="st2" d="M248.3,179c0.9-0.3,1.8-0.5,2.8-0.7l-6.5-14.7c-1.1,0.5-2.1,1-3.2,1.5L248.3,179z" />
	<path class="st2" d="M256.9,300.3c-1.2,0.1-2.3,0.1-3.4,0.1l-2,6c1.1,0.4,2.3,0.7,3.4,1L256.9,300.3z" />
	<path class="st2" d="M338.9,277c0.7-1,1.3-2,2-3l-17.6-10.9c-1.1,0.3-2.2,0.6-3.2,0.9L338.9,277z" />
	<path class="st2" d="M266.6,299.4l-1.4,10.1c1.2,0.2,2.4,0.3,3.5,0.4l1-10.8C268.8,299.3,267.7,299.3,266.6,299.4z" />
	<path class="st2" d="M265,177.2c0.9,0,1.8,0,2.7,0l-2.7-19.4c-1.2,0.2-2.3,0.4-3.5,0.6L265,177.2z" />
	<path class="st2" d="M231.8,291.9c-1.1-0.6-2.2-1-3.3-1.3l-1.7,2.1c0.9,0.8,1.8,1.5,2.8,2.2L231.8,291.9z" />
	<path class="st2" d="M263.3,299.7c-1,0.1-2.1,0.2-3,0.3l-1.9,8.3c1.1,0.3,2.3,0.5,3.5,0.7l1.7-9.3   C263.4,299.7,263.4,299.7,263.3,299.7z" />
	<path class="st2" d="M207.4,246.4c6,1.5,12.4,2.7,18.6,3.6c5.9,0.9,11.5,2.2,17.3,3.3c5.4,1,10.9,4.4,16.8,3.5   c10.4-1.6,7.2-8.2,8.2-15.6c5.2,0.1,12.1-0.9,14.1-6c1.2-3.1-0.7-11.2,4.3-9.9c0.5,2.5,0.8,6.6,2.2,8.7c1.3,2.1,4.2,3.5,6.2,5   c4.3,3.4,8.1,7.5,13.5,8.9c2.8,0.7,6.2,2.1,8.1-0.8c2.1-3.1-0.9-5.1,3.1-6c2.4-0.6,5.7,1.1,8.4,0.7c4-0.6,5.6-3.4,6-7.4   c5.6-1.8,12.6-0.3,18.5-0.8c2.2-0.2,4.2-0.5,6.4-0.7c-0.5-5.7-1.5-11.5-2.5-16.6c-1.2-6.3-4.8-11.5-6.3-17c-0.6-2-0.5-4.4-0.8-6.6   h-34.7c-3.9-1.1-7.2-4.8-11.1-6.5c-3.5-1.6-5.7-1.9-9.7-1.9c-8,0-15.6-1.6-23.8-1.6c-7.6,0-15.2,1.5-22.4,3.2   c-6.7,1.6-14.2,5.1-16,12.4c-1,3.9,3.8,15.6-3.1,13.5c-0.1-0.3-0.2-1.1-0.3-1.7c-1.9,0.1-3.7,0.1-5.6,0.1c-2.7,0-5.4-0.2-8.2-0.3   h-18.4c0.1-0.2,0.1-0.4,0.2-0.7c-0.6,0-1.1,0-1.7,0.1c-2.3,7.7-3.5,15.8-3.5,24.2c0,3.6,0.3,7.2,0.7,10.7c0.3-0.9,0.7-1.9,1.3-2.8   C197.6,242.1,202.8,245.3,207.4,246.4z M242.3,199c3.9-0.3,9.3-0.9,9.8-5.9c2.9-0.8,5.1,3.7,8.1,4.2c2.5,0.4,6.2-0.6,7.8-2.5   c1.3-1.5,1-4.7,3.4-4.3c3.3,0.6,2.3,6.2,4,7.7c1.1,0.9,4.3,0.2,5.9,1.4c2.8,2.1,2,4.1,2.1,7.5c4.9,1.5,11.4-0.7,15.9-1.8   c0.1-1.2,0-2.5,0.1-3.7c3.8-0.7,10.1,1.4,10.4,5.8c2.5,0.1,4.6-0.2,6.5,1.6c1.5,1.5,1.5,3.2,3.7,3.9c1.5,0.5,12.7-1.7,9.3,3   c-1.3,1.8-8.1,2.5-10.2,3.8c-3.1,1.9-3.8,4.4-7.8,4.9c-0.4,2.1,1.6,2.4,3.1,3c-0.8,3.3-3,4.7-6.4,4.5c-4.3-0.3-5.5-5.7-8.5-8.3   c-2.9-2.6-6-3.9-8.9-6.6c-2.7-2.5-4.3-3.4-8.1-4.1c-3.5-0.6-7.4,0.1-10.3-2c-1-0.8-1.7-2.8-2.8-3.3c-1.5-0.7-4.4,0.1-5.9,0   c-2.5-0.1-7.4-1.5-9.2,0c-1.1,0.9-0.7,3.5-1.3,4.6c-0.4,0.8-1.2,1.2-1.9,1.9c-1.4,1.6-2.6,3.1-4,4.7c-2.4,2.7-7,5.7-10.6,6.1   c-2.2,0.2-8-0.2-9-3.6C239.2,222.4,241.9,207.6,242.3,199z" />
	<path class="st2" d="M219.2,282.3c4.3,0.6,6.4,2.7,10.2,4.2c9.6,3.8,19.6,5.1,30.1,5.1c6.7,0,13.8,0,19.1-4.8   c1.5-1.3,2-2.2,2.9-3.7c1.8-3,1.3-2.5,4.4-3.9c2.3-1,5.5-0.9,7.5-2.6c1.8-1.6,2.2-3.8,4.1-5c1.5-0.9,3.2-0.8,4.9-1.1   c0.3-0.2,0.5-0.4,0.8-0.6c0.6-0.4,1.1-0.8,1.7-1.2c0.6-0.4,1.1-0.8,1.7-1.2c0,0,0,0,0,0c0.4-0.9,0.5-2,1.1-3.5   c1.2-3.2,0.4-2.9,4.3-3.5c2.2-0.3,4.5-0.1,6.7-0.2c0,0,0,0,0,0c0.9-0.4,1.8-0.8,2.7-1.2c1.1-0.4,2.1-0.8,3.2-1.1   c0.3-0.1,0.6-0.2,1-0.3c1.3-1.3,2.4-2.9,3.3-4.7c5.4-1,11.4-0.6,16.9-0.9c3.5-0.2,12.7,0.2,8.9-6.3c-2.3-4-13.3-1.5-18.3-1.3   c-2,0.1-6,0-7.6,1.2c-0.5,0.3-0.8,0.7-1.1,1.1c-0.5,0.1-1.1,0.2-1.6,0.3c0.2,9.2-10.3,12-17.5,9.6c-7.6-2.5-14.1-10.7-22.2-11.5   c-1.9,5.1,14.6,13.7,17.6,17.2c-3.4,8.2-12.6,1.7-17.1-1.5c-2.5-1.8-10.1-12.1-12.9-8.6c1.3,4.6,8,7,11.6,9.6   c3.1,2.2,7.9,5.2,9.6,8.6c-6.8,5.6-14.1,0.4-21.1-1.5c-0.6,1.1-0.8,2.3-0.6,3.5c2.8-0.2,4.7,2.5,7.4,3c0,4.2,0.3,6.4-3.5,9.1   c-3.1,2.2-6.6,1.7-10.6,1.9c-4.4,0.2-4.9-1.8-7.1-5.3c-1.7-2.8-2.8-5.2-5.3-7.4c-9.5-8.4-20.4-13.8-32.2-17.6   c-4.5-1.4-9.2-2.6-13.8-3.3c-1.1-0.2-3.1-0.7-4.3-0.3c-2.4,0.8-1.4,2.3-2.7,3.9c-0.8,1-4.1,3.2-5.7,3.6c2.7,8,6.5,15.5,11.3,22.3   c-0.1-0.6-0.1-1.2-0.1-1.7C210.7,280.6,215.1,281.8,219.2,282.3z" />
	<path class="st2" d="M331.7,188c-0.6,0.1-1.1,0.3-1.7,0.4h2.3C332.2,188.3,331.9,188.1,331.7,188z" />
	<path class="st2" d="M186.2,296.4c5.3-3,7-9.3,3.9-14.7c-2.7-4.7-7.9-6.5-12.9-4.6l2.8,5c2.2-0.6,4.4,0.2,5.5,2.2   c1.4,2.5,0.5,5.5-2.3,7c-2.7,1.6-5.8,0.9-7.2-1.6c-1.1-1.9-0.7-4.1,0.7-5.7L174,279c-4.1,3.3-5.1,8.6-2.5,13.2   C174.6,297.6,180.9,299.4,186.2,296.4z" />
	<path class="st2" d="M174.6,275.4c6-1.8,8.9-7.5,7.1-13.8h0c-1.9-6.3-7.5-9.5-13.4-7.7c-6,1.8-8.9,7.5-7.1,13.8   C163,273.9,168.6,277.1,174.6,275.4z M166.1,266.2c-0.9-3,0.7-5.8,3.7-6.7c3.1-0.9,5.9,0.6,6.8,3.6v0c0.9,3-0.7,5.8-3.7,6.7   C169.9,270.7,167,269.2,166.1,266.2z" />
	<path class="st2" d="M156.1,232.2c0.1,5.4,3.3,9.3,8.3,10.2l0,2l-7.6,0.2l0.1,5.6l20.4-0.4l-0.1-5.6l-7.6,0.2l0-2   c4.9-1.1,8-5.2,7.9-10.5c-0.1-6.4-4.5-10.9-10.9-10.7C160.2,221.3,156,225.9,156.1,232.2L156.1,232.2z M166.7,226.9   c3.2-0.1,5.5,2,5.6,5.1c0.1,3.1-2.1,5.3-5.3,5.3c-3.2,0.1-5.5-2-5.6-5.1C161.3,229.1,163.5,227,166.7,226.9z" />
	<path class="st2" d="M163.6,217.3l1.2-5.3c-1.2-0.3-1.7-1.4-1.5-2.5c0.2-1.1,1.1-1.8,2.3-1.6c1,0.2,1.6,1.2,1.3,2.6l-0.3,1.6   l4.4,0.9l0.4-1.6c0.3-1.5,1.3-2.2,2.4-2c1.2,0.3,1.8,1.5,1.5,2.7c-0.3,1.2-1.3,2-2.7,1.7l-1.2,5.5c4.4,1,7.6-2.1,8.5-6.3   c0.9-4-0.4-8.3-4.5-9.1c-2-0.5-3.9,0.2-5.3,1.9c-0.7-1.7-1.9-2.9-3.7-3.3c-3.9-0.8-6.6,2.3-7.4,5.9   C158,212.3,159.4,216.4,163.6,217.3z" />
	<polygon class="st2" points="182.6,198.4 185.3,193.4 175.7,186.4 188.6,187.3 189.4,185.9 181.7,175.5 192.7,179.7 195.5,174.7    176.1,167.7 173.4,172.6 180.9,182.1 168.8,181.1 166.2,186  " />
	<polygon class="st2" points="193.4,163.5 185.4,156.1 181.6,160.2 196.7,173.9 199.6,170.7 197.1,157.4 205.1,164.7 208.8,160.6    193.7,146.9 190.8,150.2  " />
	<path class="st2" d="M211,158.8l4.5-3.4l-3.4-4.5l2.4-1.8c3.5-2.6,4.2-7,1.7-10.4c-2.5-3.4-7-4-10.4-1.4l-7,5.2L211,158.8z    M208.2,141.7c1.2-0.9,2.6-0.6,3.4,0.5c0.9,1.2,0.7,2.6-0.5,3.4l-1.9,1.4l-2.9-4L208.2,141.7z" />
	<path class="st2" d="M222.2,150.1l5.4-2.7l-0.5-3.5l6.5-3.2l2.5,2.5l5.5-2.7l-16.4-14.6l-4.9,2.4L222.2,150.1z M230.4,137.4l-4,2   l-0.8-6.6L230.4,137.4z" />
	<polygon class="st2" points="252.6,137.6 258.5,125.4 260.6,136.1 266,135.1 262.2,115.1 257.9,115.9 252,128.1 249.9,117.4    244.5,118.4 248.3,138.4  " />
	<path class="st2" d="M284.7,135.9L284.7,135.9c5.4,0.5,9.9-2.8,11.1-8.1l-5.7-0.5c-0.8,2.2-2.7,3.5-4.9,3.3   c-2.9-0.2-4.8-2.7-4.5-5.8c0.3-3.1,2.6-5.3,5.5-5c2.1,0.2,3.8,1.7,4.3,3.8l5.7,0.5c-0.4-5.2-4.2-9.1-9.5-9.5   c-6.2-0.5-11.2,3.6-11.7,9.7C274.3,130.4,278.5,135.4,284.7,135.9z" />
	<path class="st2" d="M306,140.3L306,140.3c6.2,2,12-0.8,13.9-6.7c1.9-5.9-1.1-11.6-7.3-13.6c-6.2-2-12.1,0.8-14,6.7   S299.8,138.3,306,140.3z M304.2,128.4c1-3,3.9-4.5,6.8-3.6c2.9,1,4.4,3.8,3.4,6.9c-1,3-3.8,4.5-6.8,3.6l0,0   C304.7,134.4,303.2,131.5,304.2,128.4z" />
	<polygon class="st2" points="318.1,144.1 329.8,151 327.9,154.2 332.3,156.8 336.8,149.2 335.1,148.2 342.8,135 338,132.2    330.2,145.3 325.6,142.5 333.3,129.4 328.5,126.6  " />
	<polygon class="st2" points="335.6,154.8 338.9,157.7 352.2,155.2 344.8,163.2 348.9,166.9 362.6,151.9 359.4,148.9 346.1,151.5    353.5,143.5 349.4,139.7  " />
	<path class="st2" d="M370.8,162l-21.2,5.4l3.5,4.9l3.3-1l4.2,5.9l-2,2.8l3.6,5l11.8-18.5L370.8,162z M360.8,169.8l6.4-1.9l-3.8,5.5   L360.8,169.8z" />
	<path class="st2" d="M366.9,183l-4.7,2l0.6,1.5c1.8,4.2,5.3,5.5,10.6,3.9l6.8-2.1l1.6,3.6l-14,6l2.2,5.2l18.7-8l-5.7-13.3   l-11.6,3.4c-2.2,0.7-3.5,0.2-4.1-1.3L366.9,183z" />
	<polygon class="st2" points="370.8,205.8 371.7,210.1 383.9,215.9 373.2,218 374.3,223.4 394.3,219.5 393.4,215.2 381.2,209.4    391.9,207.3 390.8,201.9  " />
	<path class="st2" d="M388.7,230.5c1.3,0,2,1,2,2.1c0,1.1-0.7,2.1-1.8,2.1c-1,0-1.8-0.8-1.9-2.2l0-1.6l-4.5,0.1l0,1.7   c0,1.5-0.8,2.5-1.9,2.5c-1.3,0-2.1-1-2.1-2.3c0-1.2,0.8-2.3,2.2-2.3l-0.1-5.6c-4.5,0.1-6.9,3.8-6.8,8c0.1,4.1,2.2,8,6.4,7.9   c2.1,0,3.7-1,4.8-3c1,1.5,2.5,2.4,4.3,2.4c4-0.1,6-3.7,5.9-7.5c-0.1-4-2.3-7.7-6.6-7.6L388.7,230.5z" />
	<polygon class="st2" points="375,241.4 373.8,247 384.9,251 372.3,253.8 372,255.4 382.3,263.1 370.5,262.2 369.3,267.7    389.9,269.1 391,263.6 381.2,256.5 393.1,254.2 394.3,248.7  " />
	<path class="st2" d="M369,267.7l-2.7,5.4l2.5,2.5l-3.2,6.5l-3.5-0.5l-2.7,5.5l21.9,1.7l2.4-4.9L369,267.7z M370.1,282.8l2-4   l4.7,4.8L370.1,282.8z" />
	<path class="st2" d="M275.7,323.9c49.8,0,90.3-40.5,90.3-90.3s-40.5-90.3-90.3-90.3s-90.3,40.5-90.3,90.3S225.9,323.9,275.7,323.9z    M206.6,282.5c-4.8-6.8-8.6-14.3-11.3-22.3c-1.7-5.1-2.9-10.4-3.6-15.9c-0.4-3.5-0.7-7.1-0.7-10.7c0-8.4,1.2-16.5,3.5-24.2   c10.4-34.9,42.8-60.5,81.1-60.5c46.7,0,84.7,38,84.7,84.7s-38,84.7-84.7,84.7C247.2,318.3,222,304.1,206.6,282.5z" />
	<circle cx="275.7" cy="233.7" r="129.3" style="stroke: #FFC764; stroke-width: 5.5; fill: rgba(0,0,0,0)" />
</g>
</svg>
EOF
end

File.open('supply.svg', 'w') do |file|
  file.puts header
  write_path([
    ["M", 20, 24], ["A", [10, 5], 00, [0, 1], [80, 24]],
    ["L", 80, 76],
    ["A", [10, 5], 00, [0, 1], [20, 76]], ["L", 20, 24],
  ], file, true, 1, "#DDD")
  write_path([
    ["M", 20, 24], ["A", [10, 5], 00, [0, 1], [80, 24]],
    ["L", 80, 76],
    ["A", [10, 5], 00, [0, 1], [20, 76]], ["L", 20, 24],
  ], file, false, 5)
  write_path([
    ["M", 80, 24], ["A", [10, 5], 00, [0, 1], [20, 24]],
  ], file, false, 5)
  write_path([
    ["M", 80, 42], ["A", [10, 5], 00, [0, 1], [20, 42]],
  ], file, false, 5)
  write_path([
    ["M", 80, 58], ["A", [10, 5], 00, [0, 1], [20, 58]],
  ], file, false, 5)
  file.puts footer
end

File.open('command.svg', 'w') do |file|
  file.puts header
  size = 42
  path = []
  0.upto(17) do |n|
    out = n % 4 == 1 ? size * 0.85 : size
    out = n % 2 == 1 ? out : size * 0.5
    x = Math.sin((n * 22.5 + 5) / 180 * Math::PI) * out + 50
    y = Math.cos((n * 22.5 + 5) / 180 * Math::PI) * out + 50
    path.push([n == 0 ? "M" : "L", x, y])
  end
  write_path(path, file, true, 1, "#D00")
  write_path(path, file, false, 3)
  file.puts footer
end
