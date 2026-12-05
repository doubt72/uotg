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

File.open('wp.svg', 'w') do |file|
  file.puts <<EOF
<?xml version="1.0" encoding="utf-8"?>
<!-- Generator: Adobe Illustrator 22.0.0, SVG Export Plug-In . SVG Version: 6.00 Build 0)  -->
<svg version="1.1" id="Layer_1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px"
	 viewBox="-81.95 -40 720 720" style="enable-background:new 0 0 556.1 640;" xml:space="preserve">
<style type="text/css">
	.st0{fill:none;}
	.st1{fill:#BB7B53;}
	.st2{fill:#FFC764;}
	.st3{fill:#D93427;}
	.st4{fill:#FED100;}
	.st5{fill:#FFFFFF;}
	.st6{fill:#00813F;}
	.st7{fill:#0A6293;}
	.st8{fill:#34A5D1;}
	.st9{fill:none;stroke:#FFC764;stroke-width:0;stroke-linecap:round;stroke-linejoin:round;}
	.st10{fill:none;stroke:#D93427;stroke-width:0;stroke-linecap:round;stroke-linejoin:round;}
	.st11{fill:none;stroke:#FFFFFF;stroke-width:0;stroke-linecap:round;stroke-linejoin:round;}
	.st12{fill:#C62626;}
	.st13{fill:#77D1FF;}
	.st14{fill:#5F554F;}
	.st15{fill:#D0C6C4;}
	.st16{fill:#2DD82D;}
	.st17{fill:#009F2F;}
	.st18{fill:#975600;}
	.st19{fill:#491D00;}
	.st20{fill:#DEDEDD;}
	.st21{fill:#1E9600;}
	.st22{fill:#0F3A00;}
	.st23{fill:#FAC300;}
	.st24{fill:#642800;}
	.st25{fill:#321400;}
	.st26{fill:#0093DD;}
	.st27{fill:#550000;}
	.st28{fill:#002B7F;}
</style>
<g>
	<path class="st0" d="M95,415.9l-1.1-0.8c0.4,0.6,0.7,1.2,1.1,1.8C95,416.7,95,415.9,95,415.9z"/>
	<path class="st0" d="M414.2,479.2l2.3,0.1c-3.2-0.8-6.4-1.7-9.6-2.6c-3.8-1.2-7.6-2.5-11.3-3.8c-0.3,0.5-0.6,1-0.8,1.6
		C399.9,477,406.2,478.8,414.2,479.2z"/>
	<path class="st0" d="M157.1,474.2c-0.3-0.6-0.6-1.2-1-1.8c-5.9,2.5-12.4,4.9-19.9,6.9l1-0.1C145.4,478.8,151.9,476.8,157.1,474.2z"
		/>
	<path class="st1" d="M468.5,285.7c5.2,4.2,9.3,9.5,11,16.3c0.3,1.2,1.2,2.3,1.3,3.5c0.2,1.9,0.5,4-0.2,5.6c-2,4.5-3.3,9.2-4.5,13.9
		c-0.1-0.6-0.3-1.2-0.4-1.8c-0.2-1.2-0.6-2.3-0.9-3.1c-0.1-0.3-0.2-0.6-0.3-0.9l-1.5-4.8l-4.9,0.9c-0.4,0.1-0.9,0.2-1.3,0.3
		c-0.9-3.8-1.8-7.7-2.8-11.5c-0.6-2.2-1.7-4.4-2.9-6.4c-0.5-0.8-1.6-1.2-2.8-1.6c1.3,7.5,3.3,14.9,4.2,22.6
		c-0.7,1.1-1.2,2.4-1.6,3.9l0,0.1c-2.2-2.5-3.5-5.2-4.8-7.9c-0.7-1.5-1.2-3.1-1.7-4.8c-0.6,2.9-1.2,5.7-1.9,8.6
		c0.6,1.6,1.4,3.1,2.4,4.6c1,1.5,1.8,3.1,2.7,4.7c0.3,0.5,0.5,1,0.8,1.4c-0.6,1.1-1.2,2.1-1.8,3.1c-0.9,1.4-1.8,2.8-2.8,4.3
		c-1.1,1.7-2.3,3.5-3.4,5.3c-0.6-2.2-1.3-4.3-2-6.5c-0.7,2.7-1.4,5.3-2.1,8c0.3,1.2,0.7,2.4,1,3.6c-1.6,2.7-3.2,5.6-4.2,8.8
		c-0.6,1.9-1.1,3.8-1.5,5.8c-0.1-0.2-0.2-0.4-0.2-0.6c-0.9,3-1.8,5.9-2.8,8.9c0.2,0.5,0.4,1,0.5,1.5c0.4,1.3,0.8,2.8,0.5,4.1
		c-0.8,3.7-1.7,7.3-3,10.8c-1.6,4.7-3.6,9.4-5.3,14c-1.3,3.5-2.5,7.1-5.3,9.8c-0.7,0.7-0.9,1.8-1.3,2.8c1.8,1.1,2.7,0.2,3.6-0.7
		c3-3,5-6.7,6.5-10.6c2.2-5.8,4.3-11.7,6.4-17.6c1.9,4.1,1.7,19.1-0.2,30.5c4,1.7,5.1,1.1,5.4-3.4c0.6-9.4,0.8-18.8,0-28.3
		c-0.7-8.4-0.4-17,2.3-25.2c1.4-4.3,4.1-8.2,6.4-12.1c2-3.5,4.5-6.7,6.6-10.1c2.2-3.6,4.2-7.2,5-11.4c0.3-1.3,0.5-2.8,2.7-3.2
		c0.3,1.1,0.8,2.2,1,3.4c1.2,7,4.2,13.1,8.4,18.9c4,5.4,6.5,11.6,6.5,18.5c0,1.2,0.5,2.5,0.3,3.7c-0.3,1.9-0.5,4-1.6,5.4
		c-4.5,5.5-7.6,11.9-11.2,18c-0.9,1.5-1.9,2.9-2.9,4.4c-0.3-0.1-0.6-0.2-0.9-0.2c0-1.5,0-2.9,0-4.4c0.3-9.6,0.6-19.2,0.8-28.8
		c0-2.3-0.6-4.7-1.1-6.9c-0.2-0.9-1.3-1.6-2.4-2.2c-0.8,9.5-0.5,19.1-2.8,28.8c-2.6-3.8-3.3-7.6-4.1-11.4c-0.7-3.6,0-7.4-1.7-11.6
		c-0.9,1.2-1.7,1.8-1.9,2.6c-1.1,5.6-1.8,11.3,0.3,16.9c0.6,1.7,0.9,3.5,1.4,5.2c0.3,1.2,0.4,2.7,1.2,3.5c3.5,3.9,4.3,8.5,3.6,13.4
		c-0.5,3.8-1.3,7.6-2.9,11.9c-3.6-6.2-3.6-12.5-4.7-18.6c-2.7,0.5-3.3,2.3-3.1,4.3c0.4,3.6,0.9,7.2,1.6,10.7
		c0.5,2.6,1.1,5.1,1.9,8.2c1.7,0.6,2.4,2.2,2.5,4.4c0.2,0,0.5,0,0.7,0c1.2,0,2.4,0,3.6-0.1c0.2-1.6,0.7-3.1,1.7-4.6
		c1.1-1.6,1.3-3.9,2.1-5.7c0.8-1.9,1.6-3.9,2.9-5.3c1.1-1.1,1.8-2.2,2.6-3.6c4.2-7.7,8.6-15.2,13-22.8c0-0.1,0.3-0.1,0.7-0.1
		c0.8,7.7-0.5,15.3-1.4,23.4c0.3-0.1,0.5-0.1,0.7-0.2c-0.8,1.9-1.4,3.9-1.6,6.1c-4.1,3.8-8.4,7.3-12.7,11c-0.2,0.1-0.4,0.3-0.6,0.4
		c-0.6,0.4-1.2,0.8-1.7,1.1c2.6-0.2,5.2-0.5,7.7-0.9c1.1-0.2,2.2-0.4,3.3-0.6c2.6-2.2,5.3-4.5,7.9-6.9l1.6-1.5l0.2-2.1
		c0.1-1.5,0.5-2.9,1.1-4.3l4.8-10.6l-4.1,1c0.6-5.4,1-10.9,0.4-16.5l-0.5-4.6c0.7-1.6,0.9-3.3,1.1-4.7l0.1-0.6c0.3-1.6,0-3-0.2-4
		c0-0.2-0.1-0.5-0.1-0.6c0-2.7-0.3-5.4-0.9-8c1.1-1.7,2.2-3.3,3.3-5l1.1-1.8l-0.4-2.1c-0.2-1.4-0.2-2.9,0-4.4l1.9-11.5l-3.7,2
		c-0.8-5.3-1.8-10.8-3.8-16l-1.7-4.3c0.2-1.8,0-3.4-0.1-4.8l-0.1-0.6c-0.2-1.6-0.8-2.9-1.2-3.8c-0.1-0.2-0.2-0.5-0.2-0.5
		c-1.9-7.4-6.2-13.8-12.9-19.2c-4.4-3.6-7.8-7.4-10.2-11.7c-0.4,2.7-0.8,5.4-1.3,8.2C462.8,280.7,465.5,283.3,468.5,285.7z
		 M482.9,316.7c2.8,7.3,3.5,15,4.6,22.9c0.2-0.1,0.5-0.3,0.7-0.4c-0.3,2-0.4,4.1,0,6.3c-0.3,0.5-0.6,0.9-0.9,1.4
		c-1.1-2.4-2.6-4.8-4.3-7.2c-1.9-2.6-3.5-5.2-4.7-7.9c1.3-5,2.6-9.9,4-14.8C482.4,316.9,482.6,316.9,482.9,316.7z"/>
	<path class="st2" d="M483.1,339.7c1.7,2.3,3.1,4.8,4.3,7.2c0.3-0.5,0.6-0.9,0.9-1.4c-0.4-2.1-0.3-4.2,0-6.3
		c-0.2,0.1-0.4,0.2-0.7,0.4c-1.2-8-1.8-15.7-4.6-22.9c-0.4,0.2-0.6,0.2-0.6,0.3c-1.3,4.9-2.7,9.9-4,14.8
		C479.6,334.5,481.1,337.1,483.1,339.7z"/>
	<path class="st2" d="M453.8,336.7c1-1.5,1.9-2.8,2.8-4.3c0.6-1,1.2-2,1.8-3.1c-0.3-0.5-0.5-1-0.8-1.4c-0.9-1.5-1.7-3.2-2.7-4.7
		c-1-1.5-1.8-3-2.4-4.6c-1.3,5.7-2.7,11.3-4.1,16.9c0.7,2.2,1.4,4.3,2,6.5C451.5,340.2,452.7,338.4,453.8,336.7z"/>
	<path class="st2" d="M443.1,356c1.1-3.2,2.6-6.1,4.2-8.8c-0.3-1.3-0.7-2.5-1-3.6c-1.6,5.9-3.3,11.8-5,17.6c0.1,0.2,0.2,0.4,0.2,0.6
		C441.9,359.8,442.4,357.8,443.1,356z"/>
	<path class="st2" d="M461,322.8L461,322.8c0.3-1.6,0.9-2.9,1.6-4c-0.9-7.8-2.9-15.1-4.2-22.6c1.2,0.3,2.4,0.7,2.8,1.6
		c1.2,2,2.3,4.2,2.9,6.4c1,3.8,1.9,7.7,2.8,11.5c0.4-0.1,0.8-0.2,1.3-0.3l4.9-0.9l1.5,4.8c0.1,0.3,0.2,0.6,0.3,0.9
		c0.3,0.9,0.7,1.9,0.9,3.1c0.1,0.6,0.2,1.2,0.4,1.8c1.2-4.7,2.5-9.4,4.5-13.9c0.7-1.6,0.4-3.8,0.2-5.6c-0.1-1.2-1-2.3-1.3-3.5
		c-1.7-6.7-5.8-12-11-16.3c-3-2.4-5.6-5-7.9-7.9c-0.4,2.5-0.8,5.1-1.3,7.7c-1.5,8.2-3.1,16.4-4.8,24.6c0.5,1.7,1,3.3,1.7,4.8
		C457.5,317.5,458.8,320.3,461,322.8z"/>
	<path class="st1" d="M126.2,410.7c-0.4,1.3-0.7,2.7-0.9,4.1c1.3-0.3,2.5-0.6,3.8-1c-4-10-7.8-20.2-11.3-30.5
		C120.4,392.5,123.3,401.6,126.2,410.7z"/>
	<path class="st1" d="M76.6,417.8c0.1-0.3,0.1-0.7,0.2-1c0.1-1.2,0.6-2.4,0.9-3.5c-9.3-8.8-10-9.8-9.9-14.4c2.6,0.4,4.6,1.8,6.6,3.2
		c1.4,1,2.6,2.2,3.9,3.1c4.3,2.9,7.2,6.9,9.8,11.2c0.5,0.9,1,1.7,1.5,2.6c1,0,1.9,0.1,2.9,0.1c2.6,0,5.3-0.1,8-0.3
		c0-1.2,0-2.3,0.1-3.5c0.2-7.2,0.7-14.5,2.3-21.5c0.2-0.7,0.1-1.4,0.2-2c-2.9-1.9-4.1-1.6-4.7,1.4c-0.8,4.2-1.4,8.5-2,12.8
		c-0.2,1.1-0.3,2.1-0.5,3.7c-2-1.4-2.3-3.2-2.9-4.8c-1.7-5.2-3.4-10.3-4.9-15.5c-1.8-6.3-3.5-12.6-5.1-18.9
		c-0.5-1.8-0.9-3.7-2.5-5.4c-2.1,4.3,1.4,8.4-0.5,12.8c-2.1-2.2-4.1-4.2-6.7-6.9c0,1.8-0.2,2.6,0,3.2c0.8,1.6,1.6,3.2,2.6,4.7
		c6.1,9.1,9.9,19.2,13.6,29.4c0.1,0.2-0.2,0.5-0.4,1c-6.7-6.6-14-12.2-22.9-15.7c0.8-3.2,3.1-5.1,5.4-7.6c-1-1.1-1.9-2.3-2.9-3.4
		c-3.4-3.5-5.9-7.5-7-12.2c-0.5-2-0.6-4.2-0.3-6.2c0.4-3.1,2.1-5.4,5.4-6.2c0.9-0.2,1.7-0.8,2.8-1.3c-0.4-1.6-0.9-3-1.3-4.4
		c-1.3-4.9-0.9-9.6,2.1-13.9c1.6-2.3,3.9-3.2,6.5-3c5,0.5,9.1,2.6,11,7.6c1.3,3.4,2.4,6.8,2.3,10.5c0,2.8,0.5,3.1,3.3,2.7
		c7.4-1,8.7,0,8.5,7.6c-0.1,4.4-0.9,8.8-1.4,13.3c-0.2,2.2-0.4,4.4-0.6,7c1.8,0,3.3,0.2,4.7,0c4.2-0.7,6.3,0.3,6.8,4.5
		c0.4,3.8,0.4,7.8,0,11.6c-0.4,3.4-1.7,6.7-2.5,10.1c-0.2,0.9-0.3,1.9-0.5,3.3c1.4,0.4,2.7,0.8,4,1.1c2,0.5,3.2,1.1,3.9,2.2
		c1.5-0.3,2.9-0.6,4.4-0.9c-0.2-0.7-0.4-1.4-0.6-2.1c-0.5-1.8-1.8-3.1-4-2.9c-0.7,0.1-1.5-0.4-2.7-0.7c0.3-1.5,0.6-2.8,1-4.1
		c1.4-5.9,2.2-11.7,1.3-17.8c-0.8-5.5-3.1-9.5-9.6-10c0.5-4.5,1-8.7,1.5-13c0.3-2.8,0.4-5.5-0.7-8.2c-1.4-3.4-3.8-5.3-7.4-6
		c-0.9-0.2-1.9-0.3-3.1-0.4c0-12.2,1.6-24.4,1.6-36.6c-0.5-2.3-1-4.5-1.5-6.8c-1.1,0.5-1.2,1.6-1.3,2.7l-1.3,15.6
		c-3.5-1.3-3.9-5.5-7.3-6.3c-1.7,1.7-0.4,3.1,0.2,4.5c1.6,3.5,3.3,7,4.8,10.6c0.4,1,0.4,2.3,0.8,4.4c-1.3-1-1.9-1.4-2.3-1.9
		c-2.6-2.8-5.7-4.7-9.5-5.8c-3.6-1-3.6-1.2-3.7-4.9c-0.1-2.6-0.1-5.3-0.2-7.9c0-3.5,1.1-6.6,3.8-8.9c1.7-1.4,1.9-2.9,1.5-5.1
		c-1.1-5.7,1.7-11.3,6.8-14c1.7-0.9,2.8-2.1,3.6-3.6c-0.1-0.4-0.1-0.7-0.2-1.1c-0.5-2.8-1-5.5-1.4-8.3c-0.1,0.2-0.3,0.4-0.4,0.7
		l-0.2,0.3c-0.8,1.5-1.6,3.1-2.3,4.8c-0.6,1.4-1.1,1.8-1.8,2.2c-7.3,3.8-11.3,12.1-9.7,20.1c0,0,0,0,0,0c-3.6,3.2-5.4,7.7-5.4,12.9
		c0,2.6,0,5.3,0.2,8.1c0.1,1.6,0.2,2.9,0.5,4c-2.4,0.9-4.4,2.4-6,4.7c-3.8,5.4-4.8,11.6-3,18.4c-3.9,1.9-6.4,5.4-7,10
		c-0.4,2.7-0.2,5.5,0.4,8.2c1.2,5.1,3.8,9.8,7.8,14.1c-1.4,1.7-2.6,3.7-3.3,6.3l-1.2,4.8l2.5,1l0,0.8c-0.2,6.5,1.9,9.3,8.6,15.8
		l-14.6-3.3l1.1,1.2c1.3,0.5,2.7,1,4,1.5C66.2,415.7,71.3,417,76.6,417.8z M95,415.9c0,0,0,0.7,0,1c-0.4-0.6-0.7-1.2-1.1-1.8
		L95,415.9z"/>
	<path class="st2" d="M89,290.3c-5.1,2.7-7.9,8.4-6.8,14c0.4,2.2,0.2,3.6-1.5,5.1c-2.7,2.3-3.8,5.4-3.8,8.9c0,2.6,0,5.3,0.2,7.9
		c0.2,3.8,0.2,3.9,3.7,4.9c3.7,1.1,6.8,3,9.5,5.8c0.4,0.5,1,0.8,2.3,1.9c-0.4-2.1-0.4-3.3-0.8-4.4c-1.5-3.6-3.2-7.1-4.8-10.6
		c-0.7-1.4-1.9-2.8-0.2-4.5c3.4,0.8,3.8,5,7.3,6.3l1.3-15.6c0.1-1,0.2-2.1,1.3-2.7c-1.5-6.8-2.8-13.7-4-20.6
		C91.8,288.2,90.7,289.4,89,290.3z"/>
	<path class="st1" d="M222.5,360.1l-0.3,0.6l6.7-3.5c-0.2-0.1-0.4-0.1-0.5-0.2L222.5,360.1z"/>
	<path class="st1" d="M385,307.8l9.8,57c9.1-27.3,16.3-55.4,21.5-84.2c3.7-20.4,6.1-39.7,7.6-57.3l-16.2,15.8
		C406.7,264.5,398.5,288.1,385,307.8z"/>
	<polygon class="st1" points="191.7,376.3 191.3,377 210.7,366.8 211.1,366.1 	"/>
	<path class="st1" d="M166,389.9c0.1,0.1,0.1,0.3,0.2,0.4l13.9-7.3l0.5-0.8L166,389.9z"/>
	<path class="st1" d="M417.5,217l-0.2,0.2l1-0.2l6.6-6.4c0-0.3,0-0.7,0.1-1L417.5,217L417.5,217z"/>
	<path class="st1" d="M426.1,169.8c0,0,0-0.1,0-0.1l-14.3-2.1l-0.2,0.1L426.1,169.8z"/>
	<path class="st1" d="M407.7,226.5c0,0.3,0,0.6,0,0.9l2.2-2.1l-1,0.1L407.7,226.5z"/>
	<path class="st1" d="M299.8,88.9l0.7,1.4l0.2-1.1l-1.4-2.8c-0.5-0.4-1-0.8-1.5-1.2l2,4L299.8,88.9z"/>
	<path class="st1" d="M399.3,165.8l-11.2-1.6c0,0.1,0.1,0.1,0.1,0.1l11,1.6L399.3,165.8z"/>
	<path class="st1" d="M425.6,148.7c-35.6-6.7-73.1-23.9-111.4-51.3l5.8,11.7c24.8,8.8,46.2,24.9,61.7,45.6l44.4,6.4
		C425.9,156.7,425.8,152.6,425.6,148.7z"/>
	<path class="st1" d="M380.6,331.8l-2.4-14.1l-0.2-0.2l0.1,0.8l-0.6-0.5c-0.1,0.1-0.1,0.1-0.2,0.2l2.2,12.7L380.6,331.8z"/>
	<path class="st1" d="M307.8,105.4c0.4,0.1,0.7,0.2,1.1,0.3L306,100l-0.3,1.3L307.8,105.4z"/>
	<path class="st1" d="M388.5,380.1l-0.7-0.9l0.7,3.9c0.2-0.6,0.4-1.1,0.6-1.7l-0.4-2.2l-0.4-0.5L388.5,380.1z"/>
	<polygon class="st1" points="382.3,343.1 382.5,344.2 381.6,343.4 385.6,366.6 386.8,368 382.6,343.4 	"/>
	<path class="st1" d="M312.6,360.6c-11.7,3.4-24.1,5.2-36.9,5.2c-12.3,0-24.3-1.7-35.6-4.9l-70.9,37.3c0,0,0,0,0,0
		c2.4-1.2,4.8-2.3,7.2-3.5c14.2-6.9,28.9-14.1,44.5-18.3c16.9-4.6,35-6.9,53.7-6.9c35,0,69.2,8.3,96.3,23.3c3.5,2,7.4,4,11.4,6
		c0.2-0.4,0.3-0.8,0.5-1.2L312.6,360.6z"/>
	<path class="st1" d="M125.8,148.8c-0.2,3.9-0.3,8.1-0.4,12.6l44.2-6.4c16-21.5,38.3-38,64.2-46.7l6.6-13.3
		c-0.1,0.1-0.2,0.2-0.3,0.2C200.7,123.9,162.3,141.9,125.8,148.8z"/>
	<path class="st1" d="M143.6,237.2l-16.2-15.8c1.5,18.2,4,38.1,7.9,59.3c5.4,29.8,13,58.9,22.6,87.1l9.9-57.9
		C153.2,289.3,144.3,264.3,143.6,237.2z"/>
	<path class="st1" d="M277.1,450.2h64.6c-0.3-0.1-0.7-0.3-1-0.4c-19.9-7.6-41.8-11.8-65-12.4c-25.4,0.3-47.1,6.6-64,12.8h62.6H277.1
		z"/>
	<path class="st1" d="M118.4,145.5l0.1-3l3-0.5c36.2-6.3,74.6-24.1,114.1-52.8c4.1-3,8.1-6,12.1-9.2l28.9-58.6L307,82.8
		c2.9,2.2,5.7,4.3,8.6,6.4c39.6,28.7,78,46.4,114.3,52.7l3,0.5l0.2,3c0.3,5.1,0.5,10.8,0.6,16.9l28.2,4.1c-0.3-25.5-2.1-43.1-2.9-50
		c-47.7-0.2-94.5-26.6-125.7-49.1c-31.1-22.4-52.9-44.9-57.7-50c-5.1,5.5-26.7,27.8-57.4,50c-31.1,22.5-77.9,49.1-125.6,49.3
		c-0.8,6.9-2.6,24.6-2.8,50.1l28.2-4.1C118,156.3,118.2,150.6,118.4,145.5z M444.4,124.7c12.1,0,12.1,18.7,0,18.7
		C432.4,143.4,432.4,124.7,444.4,124.7z M355.4,87.2c12.1,0,12.1,18.7,0,18.7C343.3,105.9,343.3,87.2,355.4,87.2z M196.1,87.2
		c12.1,0,12.1,18.7,0,18.7C184,105.9,184,87.2,196.1,87.2z M107,143.4c-12.1,0-12.1-18.7,0-18.7C119.1,124.7,119.1,143.4,107,143.4z
		"/>
	<path class="st1" d="M388.4,470.1c-0.4-0.2-0.8-0.3-1.2-0.5c0.3,0.3,0.7,0.5,1,0.8C388.3,470.3,388.3,470.2,388.4,470.1z"/>
	<path class="st1" d="M284.5,56.7l5.1,10.2l-0.1,1.5l0.3,0.6c0.5,0.5,1.1,0.9,1.6,1.4l-14.8-29.9l-0.5,0.9l8.3,16.7L284.5,56.7z"/>
	<path class="st1" d="M275.7,592.8c-4.4,0-6.7-3.3-6.8-6.8h-0.2h-25.4c10.3,11.8,21.3,23.6,33,35.1c11.7-11.6,22.6-23.3,32.8-35.1
		h-26.6C282.4,589.5,280.1,592.8,275.7,592.8z M275.7,612.5c-9,0-9.1-14.1,0-14.1C284.8,598.5,284.8,612.5,275.7,612.5z"/>
	<path class="st1" d="M436.7,171.2l-3.1-0.4c0,0,0,0.1,0,0.1l2.8,0.4L436.7,171.2z"/>
	<path class="st1" d="M165.8,468.2c-0.8,0.4-1.7,0.8-2.6,1.1c0.1,0.2,0.3,0.5,0.4,0.7C164.4,469.4,165.1,468.8,165.8,468.2z"/>
	<path class="st1" d="M389.2,402c3.5,1.6,7.2,3.2,11,4.7l-10.6-5.6C389.5,401.4,389.3,401.7,389.2,402z"/>
	<path class="st1" d="M128,282.1c-4.5-24.8-7.2-47.9-8.7-68.5l-29.5-28.7c0.6,27.6,3.2,61.7,10,99.8c6.6,36.8,17.8,80.5,36.6,127.1
		c2.6-0.8,5.2-1.7,7.8-2.6c2.4-0.9,4.8-1.8,7.2-2.8l4-23.2C143.5,350.5,134.3,316.7,128,282.1z M107,243.7c-12.1,0-12.1-18.7,0-18.7
		C119.1,225,119.1,243.7,107,243.7z M130.4,364.6c-12.1,0-12.1-18.7,0-18.7C142.5,345.9,142.5,364.6,130.4,364.6z"/>
	<path class="st1" d="M460.7,174.8L442,193l0.9-0.2l-8,7.9l-1,0.2l-1,1c0,0.3,0,0.6,0,1l28.8-28l-13-1.9l-0.3,0.1L460.7,174.8z"/>
	<path class="st1" d="M451.9,284.2c6.5-37.1,9.1-70.4,9.7-97.5l-29.5,28.8c-1.4,20.2-4,42.5-8.4,66.6c-6.1,33.7-14.9,66.6-26.2,98.3
		l4.7,27.2c4.3,1.6,8.7,3.2,13.2,4.6C434.2,365.1,445.3,321.2,451.9,284.2z M444.4,225c12.1,0,12.1,18.7,0,18.7
		C432.4,243.7,432.4,225,444.4,225z M421,345.9c12.1,0,12.1,18.7,0,18.7C409,364.6,408.9,345.9,421,345.9z"/>
	<path class="st2" d="M92.6,286.7c1.2,6.9,2.6,13.7,4,20.6c0.5,2.3,1,4.6,1.5,6.8c5.3,23.6,11.8,46.7,19.6,69.3
		c3.5,10.3,7.3,20.4,11.3,30.5c2.4-0.7,4.9-1.4,7.4-2.2c-18.8-46.6-30-90.3-36.6-127.1c-6.8-38.1-9.4-72.2-10-99.8l29.5,28.7
		c1.5,20.7,4.1,43.7,8.7,68.5c6.3,34.7,15.5,68.5,27.4,101l-4,23.2l-0.2,1.4l16.9-8.9c0.4-0.2,0.8-0.4,1.1-0.5c0,0,0,0,0,0
		l70.9-37.3c11.3,3.2,23.3,4.9,35.6,4.9c12.8,0,25.2-1.8,36.9-5.2l70.3,37c-0.2,0.4-0.3,0.8-0.5,1.2c2.2,1.1,4.5,2.2,6.8,3.2
		c0.1-0.3,0.2-0.6,0.4-0.9l10.6,5.6l2,1l0-0.3l-4.7-27.2c11.3-31.7,20.1-64.5,26.2-98.3c4.3-24,6.9-46.4,8.4-66.6l29.5-28.8
		c-0.6,27.2-3.2,60.5-9.7,97.5c-6.5,37-17.7,80.9-36.5,127.8c2.4,0.7,4.9,1.4,7.4,2.1c5.8-14.4,11-29.1,15.8-44
		c0.9-3,1.9-5.9,2.8-8.9c1.8-5.8,3.4-11.7,5-17.6c0.7-2.6,1.4-5.3,2.1-8c1.4-5.6,2.8-11.2,4.1-16.9c0.7-2.9,1.3-5.7,1.9-8.6
		c1.8-8.1,3.4-16.3,4.8-24.6c0.5-2.6,0.9-5.1,1.3-7.7c0.5-2.7,0.9-5.5,1.3-8.2c5.2-34.5,7.1-65.4,7.4-90.4l10.5-10.3l-10.5-1.5
		c-0.3-34.3-3.4-55.1-3.4-55.5c-0.3-1.9-1.9-3.2-3.8-3.2c-46.7,1.1-93.5-25.3-124.5-47.7c-34-24.5-56.5-49-57.5-50.1
		c-1.1-1.2-2.9-1.5-4.3-0.9c-1.5-0.9-3.5-0.6-4.7,0.7c-0.9,1-23.4,25.6-57.4,50.2C182.8,83.4,136,109.9,89.3,109
		c-1.9,0-3.5,1.3-3.8,3.2c-0.1,0.4-3.1,21.2-3.3,55.5l-8.6,1.3l8.7,8.4c0.3,27.2,2.4,61.4,8.8,100c0.5,2.7,0.9,5.5,1.4,8.3
		C92.5,286,92.6,286.4,92.6,286.7z M299.3,86.4l1.4,2.8L306,100l2.8,5.7c-0.4-0.1-0.7-0.2-1.1-0.3c-0.9-0.2-1.8-0.5-2.8-0.7
		c-2.2-0.5-4.4-0.9-6.7-1.3c-3.8-0.7-7.6-1.1-11.5-1.5c-1.5-0.1-3-0.2-4.5-0.3c-2.2-0.1-4.4-0.2-6.6-0.2c-2.2,0-4.3,0.1-6.4,0.2
		c-1.5,0.1-3,0.2-4.4,0.3c-3.9,0.3-7.8,0.8-11.6,1.5c-2.2,0.4-4.5,0.8-6.6,1.3c-0.6,0.1-1.3,0.3-1.9,0.5l1.4-2.8l5.2-10.6l10.9-22.2
		l4.9-10l9-18.1l0.5-0.9l14.8,29.9c-0.5-0.4-1.1-0.9-1.6-1.4l8,16.2C298.3,85.6,298.8,86,299.3,86.4z M381.6,154.7
		c-15.5-20.7-36.9-36.7-61.7-45.6l-5.8-11.7c38.4,27.3,75.8,44.6,111.4,51.3c0.2,3.9,0.3,8,0.4,12.4L381.6,154.7z M388.7,379.1
		l0.4,2.2c-0.2,0.6-0.4,1.2-0.6,1.7l1.5,8.6l-20.5-10.8l-10-5.2L339.1,365l-10.3-5.4l-5.2-2.7c1.1-0.4,2.3-0.9,3.4-1.4
		c2-0.9,4-1.8,6-2.7c3.2-1.5,6.3-3.2,9.4-5c1.3-0.7,2.5-1.5,3.8-2.3c3.4-2.2,6.7-4.5,9.9-6.9c1.1-0.9,2.2-1.7,3.3-2.6
		c2.8-2.3,5.5-4.7,8.2-7.3c1.5-1.5,3-3,4.5-4.5c1.8-1.9,3.6-3.9,5.3-6c0.1-0.1,0.1-0.1,0.2-0.2c0.1-0.1,0.2-0.3,0.4-0.4
		c0.1-0.1,0.2-0.2,0.2-0.3l0.1,0.6l2.4,14.1l2,11.6l4.2,24.6L388.7,379.1z M118.6,201.1l-7.9-7.7l-19-18.5l11.6-1.7l11.5-1.7
		l25.2-3.7l12-1.7l11.2-1.6c-1.2,2-2.4,4-3.5,6.1c-1.1,1.9-2.1,3.9-3,5.9c-1.6,3.4-3.1,6.9-4.5,10.5c-0.5,1.4-1,2.8-1.5,4.2
		c-1.4,4-2.5,8-3.5,12.2c-0.3,1.5-0.7,2.9-1,4.4c-0.7,3.6-1.3,7.3-1.7,11.1c-0.2,2.2-0.4,4.4-0.6,6.7c0,0.1,0,0.2,0,0.3l-0.3-0.3
		l-8.2-8L118.6,201.1z M149.2,233.6c0-69.8,56.8-126.5,126.5-126.5c69.8,0,126.5,56.8,126.5,126.5c0,69.8-56.8,126.5-126.5,126.5
		C206,360.2,149.2,303.4,149.2,233.6z M233.8,108.3c-25.9,8.7-48.2,25.2-64.2,46.7l-44.2,6.4c0.1-4.5,0.2-8.7,0.4-12.6
		c36.5-6.9,74.9-25,114.3-53.6c0.1-0.1,0.2-0.2,0.3-0.2L233.8,108.3z M135.4,280.7c-3.9-21.2-6.4-41.1-7.9-59.3l16.2,15.8
		c0.7,27.1,9.6,52.1,24.3,72.8l-9.9,57.9C148.4,339.6,140.8,310.5,135.4,280.7z M222.2,360.8l-10.2,5.4l-1.3,0.7L191.3,377l-9.8,5.2
		l-1.4,0.8l-13.9,7.3c-0.1-0.1-0.1-0.3-0.2-0.4l-3.5,1.8l2.6-15.1l1.9-11.3l4.1-23.7l2-11.7l1.9-10.9c1.5,1.8,3,3.5,4.6,5.1
		c1.5,1.6,3,3.1,4.6,4.6c2.6,2.5,5.3,4.9,8.1,7.2c1.1,0.9,2.3,1.8,3.4,2.7c3.2,2.4,6.5,4.8,9.9,6.9c1.2,0.8,2.4,1.5,3.7,2.2
		c3.1,1.8,6.2,3.5,9.5,5c1.9,0.9,3.9,1.8,5.9,2.7c1.3,0.5,2.6,1,3.9,1.5c0.2,0.1,0.4,0.1,0.5,0.2L222.2,360.8z M416.3,280.6
		c-5.2,28.8-12.4,56.9-21.5,84.2l-9.8-57c13.5-19.8,21.7-43.3,22.7-68.7l16.2-15.8C422.4,241,420,260.2,416.3,280.6z M424.9,210.6
		l-6.6,6.4l-8.4,8.2l-2.2,2.1c0-0.3,0-0.6,0-0.9c0-0.3,0-0.7-0.1-1c-0.1-2.3-0.3-4.5-0.6-6.7c-0.4-3.7-1-7.4-1.7-11
		c-0.3-1.5-0.6-3-1-4.5c-1-4.1-2.1-8.2-3.5-12.2c-0.5-1.4-1-2.7-1.5-4c-1.4-3.6-2.9-7.1-4.5-10.6c-0.9-2-1.9-3.9-3-5.8
		c-1.2-2.2-2.4-4.3-3.7-6.4c0-0.1-0.1-0.1-0.1-0.1l11.2,1.6l0.8,0.1l11.8,1.7l14.3,2.1c0,0,0,0.1,0,0.1l7.5,1.1c0,0,0-0.1,0-0.1
		l3.1,0.4l0.7,0.1l11.2,1.6l13,1.9l-28.8,28c0-0.3,0-0.6,0-1l-7.9,7.7C424.9,210,424.9,210.3,424.9,210.6z M92.5,116.5
		c47.7-0.3,94.4-26.8,125.6-49.3c30.7-22.2,52.3-44.5,57.4-50c4.8,5.1,26.5,27.6,57.7,50c31.2,22.5,78,48.9,125.7,49.1
		c0.8,6.9,2.7,24.5,2.9,50l-28.2-4.1c-0.1-6.1-0.3-11.7-0.6-16.9l-0.2-3l-3-0.5c-36.3-6.2-74.7-24-114.3-52.7
		c-2.9-2.1-5.7-4.2-8.6-6.4l-30.3-61.4L247.7,80c-4,3.2-8.1,6.2-12.1,9.2c-39.5,28.7-77.9,46.5-114.1,52.8l-3,0.5l-0.1,3
		c-0.2,5.2-0.4,10.9-0.5,17l-28.2,4.1C89.9,141.1,91.7,123.4,92.5,116.5z"/>
	<path class="st2" d="M275.7,598.5c-9.1,0-9,14.1,0,14.1C284.8,612.5,284.8,598.5,275.7,598.5z"/>
	<path class="st2" d="M275.7,592.8c4.4,0,6.7-3.3,6.8-6.8h-8.2h-5.4C269.1,589.5,271.3,592.8,275.7,592.8z"/>
	<path class="st1" d="M268.5,493.3c0-0.7-0.1-1.3-0.4-1.8c-0.3-0.5-0.6-0.7-1-0.7h-1c-0.4,0-0.7,0.2-1,0.6c-0.3,0.4-0.4,1-0.4,1.9
		v8.5h3.8V493.3z"/>
	<path class="st1" d="M272.3,528.2c-0.4,0-0.7,0.2-1.1,0.6c-0.3,0.4-0.5,1-0.5,1.9v18.5c0,0.8,0.2,1.5,0.5,1.9
		c0.4,0.4,0.7,0.6,1,0.6h1.1c0.3,0,0.6-0.2,1-0.7c0.4-0.5,0.5-1,0.5-1.8v-18.5c0-0.7-0.2-1.3-0.5-1.8c-0.3-0.5-0.6-0.7-1-0.7H272.3z
		"/>
	<path class="st1" d="M286.2,505.8c0-0.4-0.1-0.8-0.2-1.1c-0.1-0.4-0.3-0.7-0.5-0.9c-0.2-0.3-0.4-0.4-0.6-0.6
		c-0.2-0.1-0.4-0.1-0.6-0.1c-0.3,0.1-0.7,0.3-1.1,0.4c-0.4,0.1-0.8,0.3-1.3,0.3v9.8h2.9c0.5,0,0.8-0.1,1-0.4c0.2-0.3,0.3-0.6,0.3-1
		V505.8z"/>
	<path class="st1" d="M306.4,528.8c-0.3,0.4-0.5,1-0.5,1.9v18.5c0,0.8,0.2,1.5,0.5,1.9c0.4,0.4,0.7,0.6,1,0.6h1.1
		c0.3,0,0.6-0.2,1-0.7c0.4-0.5,0.5-1,0.5-1.8v-18.5c0-0.7-0.2-1.3-0.5-1.8c-0.3-0.5-0.6-0.7-1-0.7h-1.1
		C307,528.2,306.7,528.4,306.4,528.8z"/>
	<path class="st1" d="M284.3,498.9c0.4-0.3,0.7-0.6,1-0.9c0.3-0.4,0.5-0.8,0.6-1.2v-3.4c0-0.4-0.1-0.8-0.3-1c-0.2-0.3-0.5-0.4-1-0.4
		H282v8c0.3-0.1,0.7-0.2,1.1-0.3C283.5,499.4,283.9,499.2,284.3,498.9z"/>
	<path class="st1" d="M290.6,536.3c0.4-0.3,0.7-0.6,1-0.9c0.3-0.4,0.5-0.8,0.6-1.2v-3.4c0-0.4-0.1-0.8-0.3-1c-0.2-0.3-0.5-0.4-1-0.4
		h-2.6v8c0.3-0.1,0.7-0.2,1.1-0.3C289.8,536.8,290.2,536.6,290.6,536.3z"/>
	<path class="st1" d="M292.3,550.7c0.2-0.3,0.3-0.6,0.3-1v-6.5c0-0.4-0.1-0.8-0.2-1.1c-0.1-0.4-0.3-0.7-0.5-0.9
		c-0.2-0.3-0.4-0.4-0.6-0.6c-0.2-0.1-0.4-0.1-0.6-0.1c-0.3,0.1-0.7,0.3-1.1,0.4c-0.4,0.1-0.8,0.3-1.3,0.3v9.8h2.9
		C291.7,551.1,292.1,551,292.3,550.7z"/>
	<path class="st1" d="M188.8,498.9c0.4-0.3,0.7-0.6,1-0.9c0.3-0.4,0.5-0.8,0.6-1.2v-3.4c0-0.4-0.1-0.8-0.3-1c-0.2-0.3-0.5-0.4-1-0.4
		h-2.6v8c0.3-0.1,0.7-0.2,1.1-0.3C188,499.4,188.4,499.2,188.8,498.9z"/>
	<path class="st1" d="M208,493.3c0-0.7-0.1-1.3-0.4-1.8c-0.3-0.5-0.6-0.7-1-0.7h-1c-0.4,0-0.7,0.2-1,0.6c-0.3,0.4-0.4,1-0.4,1.9v8.5
		h3.8V493.3z"/>
	<path class="st1" d="M219.9,534.9c0,0.4,0,1,0,1.9c0,0.9,0,2-0.1,3.1c0,1.2-0.1,2.4-0.2,3.7c-0.1,1.3-0.2,2.5-0.3,3.6
		c-0.1,1.1-0.3,2.1-0.4,2.9c-0.2,0.8-0.4,1.3-0.6,1.5h5.6v-21.6h-4V534.9z"/>
	<path class="st1" d="M325.9,538.3c0.4-0.3,0.7-0.6,1-1c0.3-0.4,0.4-0.8,0.4-1.2v-5.4c0-1-0.4-1.4-1.3-1.4h-2.5v10.2
		c0.3-0.1,0.7-0.2,1.2-0.4C325.1,538.9,325.5,538.6,325.9,538.3z"/>
	<path class="st1" d="M141.2,486.4v61.4c7.4,3,28.2,12.8,31.5,30.7h96h5.6h104.4c3.2-17.9,24.1-27.8,31.5-30.7v-61.4
		c-22-2.3-33.1-14.8-38.2-23.3c-1.7-0.7-3.4-1.5-5-2.2c-2.4-1.1-4.8-2.1-7.2-3.2h-82.6h-2.8h-81.6c-4.3,1.8-8.2,3.3-11.6,4.3
		c-0.4,0.1-0.8,0.3-1.3,0.4C175,470.9,163.9,484,141.2,486.4z M210.4,556.5v-4.8h1.7c0.1-0.1,0.3-0.1,0.4-0.2
		c0.2-0.1,0.3-0.3,0.5-0.5c0.2-0.3,0.3-0.7,0.5-1.4c0.2-0.6,0.3-1.5,0.5-2.7c0.2-1.5,0.3-3.6,0.5-6.3c0.1-2.7,0.2-6.2,0.2-10.5v-5.5
		h14.8v27.1h2.2v4.8H210.4z M247.9,552.2c-0.4,0.8-0.8,1.4-1.4,2c-0.6,0.6-1.3,1-2.1,1.3c-0.8,0.3-1.6,0.5-2.4,0.5h-2
		c-0.9,0-1.7-0.2-2.5-0.5c-0.8-0.3-1.5-0.8-2.1-1.3c-0.6-0.6-1.1-1.2-1.4-2c-0.4-0.8-0.5-1.6-0.5-2.5v-19.4c0-0.9,0.2-1.7,0.5-2.5
		c0.4-0.8,0.8-1.5,1.4-2c0.6-0.6,1.3-1,2.1-1.3c0.8-0.3,1.6-0.5,2.5-0.5h2c0.8,0,1.6,0.2,2.4,0.5c0.8,0.3,1.5,0.8,2.1,1.3
		c0.6,0.6,1.1,1.2,1.4,2c0.4,0.8,0.5,1.6,0.5,2.5v19.4C248.5,550.6,248.3,551.4,247.9,552.2z M251,529.1c0-0.6,0.1-1.2,0.3-1.7
		c0.2-0.5,0.5-1,0.8-1.4c0.4-0.4,0.8-0.8,1.3-1c0.5-0.3,1-0.4,1.6-0.4h8.2v5.2h-5.9c-0.5,0-0.8,0.3-0.8,1v24.7H251V529.1z
		 M318,524.5h9.3c1.8,0,3.2,0.6,4.2,1.7c0.4,0.5,0.6,0.9,0.7,1.3c0.1,0.4,0.2,0.9,0.2,1.4v8.2c0,0.8-0.3,1.6-0.9,2.4
		c-0.6,0.8-1.3,1.6-2.2,2.3c-0.9,0.7-1.8,1.3-2.9,1.8c-1,0.5-2,0.8-2.8,1v10.8H318V524.5z M362.4,518h-5.5v-19.7l-4.4,19.7H347
		v-30.9h5.5l0,19.4l4.4-19.4h5.5V518z M352.5,479.4c-0.1,0.7,0,1.3,0.1,1.7c0.1,0.4,0.3,0.7,0.5,0.9c0.2,0.2,0.5,0.4,0.9,0.4
		c0.4,0.1,0.9,0.1,1.5,0.1c0.6,0,1.1,0,1.5-0.1c0.4-0.1,0.7-0.2,0.9-0.4c0.2-0.2,0.4-0.5,0.5-0.9c0.1-0.4,0.1-1,0-1.7h3.7
		c0.1,1.2-0.1,2.2-0.4,2.9c-0.3,0.7-0.7,1.3-1.3,1.6c-0.6,0.4-1.3,0.6-2.1,0.8c-0.9,0.1-1.8,0.2-2.8,0.2c-1.1,0-2-0.1-2.9-0.2
		c-0.9-0.1-1.6-0.4-2.1-0.8c-0.6-0.4-1-0.9-1.3-1.6c-0.3-0.7-0.4-1.7-0.4-2.9H352.5z M334.4,487.1l0,19.4l4.4-19.4h5.5V518h-5.5
		v-19.7l-4.4,19.7h-5.5v-30.9H334.4z M310.6,487.1h5.5v11.7c0.5-0.4,0.9-0.8,1.3-1.3c0.4-0.4,0.8-0.9,1.2-1.6c0.4-0.7,0.7-1.5,1-2.6
		c0.3-1.1,0.6-2.5,0.8-4.2c0.1-0.7,0.3-1.2,0.6-1.6c0.3-0.3,0.8-0.5,1.5-0.5h4v5.2h-1c-0.3,0-0.5,0-0.6,0.1
		c-0.1,0.1-0.2,0.3-0.2,0.6c-0.2,1.1-0.3,2.1-0.5,2.8c-0.2,0.7-0.3,1.3-0.5,1.8c-0.2,0.5-0.4,0.9-0.6,1.2c-0.2,0.3-0.5,0.7-0.8,1
		L327,518h-6l-3.3-15l-1.5,1.4V518h-5.5V487.1z M311.4,524.4c0.8,0.3,1.5,0.8,2.1,1.3c0.6,0.6,1.1,1.2,1.4,2
		c0.4,0.8,0.5,1.6,0.5,2.5v19.4c0,0.9-0.2,1.7-0.5,2.5c-0.4,0.8-0.8,1.4-1.4,2c-0.6,0.6-1.3,1-2.1,1.3c-0.8,0.3-1.6,0.5-2.4,0.5h-2
		c-0.9,0-1.7-0.2-2.5-0.5c-0.8-0.3-1.5-0.8-2.1-1.3c-0.6-0.6-1.1-1.2-1.4-2c-0.4-0.8-0.5-1.6-0.5-2.5v-19.4c0-0.9,0.2-1.7,0.5-2.5
		c0.4-0.8,0.8-1.5,1.4-2c0.6-0.6,1.3-1,2.1-1.3c0.8-0.3,1.6-0.5,2.5-0.5h2C309.8,523.9,310.6,524.1,311.4,524.4z M294.2,492
		c0-0.6,0.1-1.2,0.4-1.8c0.2-0.6,0.5-1.1,0.9-1.6c0.4-0.5,0.9-0.9,1.4-1.2c0.5-0.3,1.1-0.4,1.7-0.4h5.6c0.7,0,1.3,0.1,1.8,0.4
		c0.5,0.2,0.9,0.5,1.3,0.9c0.3,0.4,0.6,0.7,0.8,1.1c0.2,0.4,0.3,0.8,0.3,1.1v6.7h-4.9v-5.3h-2.8c-0.5,0-0.8,0.3-0.8,1v18.9
		c0,0.7,0.3,1,0.8,1h7.3v5.2h-9.2c-0.5,0-1.1-0.1-1.6-0.4c-0.5-0.3-1-0.7-1.4-1.2c-0.4-0.5-0.8-1-1-1.6c-0.2-0.6-0.4-1.2-0.4-1.8
		V492z M294.5,525.1c0.7,0.4,1.2,0.8,1.7,1.3c0.4,0.5,0.7,1,0.9,1.5c0.2,0.5,0.3,0.9,0.3,1.2v5.8c-0.1,0.4-0.2,0.8-0.3,1.3
		c-0.2,0.5-0.4,0.9-0.6,1.3c-0.2,0.4-0.5,0.8-0.9,1.1c-0.3,0.3-0.7,0.5-1,0.6c0.5,0.1,1,0.2,1.5,0.6c0.4,0.3,0.8,0.7,1.2,1.1
		c0.3,0.4,0.6,0.9,0.8,1.4c0.2,0.5,0.3,1,0.2,1.4v7.3c0,0.3-0.1,0.7-0.3,1.2c-0.2,0.5-0.6,1-1,1.5c-0.5,0.5-1.1,0.9-1.8,1.3
		c-0.7,0.4-1.6,0.5-2.6,0.5h-9.4v-30.9h9C293,524.5,293.8,524.7,294.5,525.1z M276.6,487.1h9c1,0,1.9,0.2,2.5,0.5
		c0.7,0.4,1.2,0.8,1.7,1.3c0.4,0.5,0.7,1,0.9,1.5c0.2,0.5,0.3,0.9,0.3,1.2v5.8c-0.1,0.4-0.2,0.8-0.3,1.3c-0.2,0.5-0.4,0.9-0.6,1.3
		c-0.2,0.4-0.5,0.8-0.9,1.1c-0.3,0.3-0.7,0.5-1,0.6c0.5,0.1,1,0.2,1.5,0.6c0.4,0.3,0.8,0.7,1.2,1.1c0.3,0.4,0.6,0.9,0.8,1.4
		c0.2,0.5,0.3,1,0.2,1.4v7.3c0,0.3-0.1,0.7-0.3,1.2c-0.2,0.5-0.6,1-1,1.5c-0.5,0.5-1.1,0.9-1.8,1.3c-0.7,0.4-1.6,0.5-2.6,0.5h-9.4
		V487.1z M276.3,524.4c0.8,0.3,1.5,0.8,2.1,1.3c0.6,0.6,1.1,1.2,1.4,2c0.4,0.8,0.5,1.6,0.5,2.5v19.4c0,0.9-0.2,1.7-0.5,2.5
		c-0.4,0.8-0.8,1.4-1.4,2c-0.6,0.6-1.3,1-2.1,1.3c-0.8,0.3-1.6,0.5-2.4,0.5h-2c-0.9,0-1.7-0.2-2.5-0.5c-0.8-0.3-1.5-0.8-2.1-1.3
		c-0.6-0.6-1.1-1.2-1.4-2c-0.4-0.8-0.5-1.6-0.5-2.5v-19.4c0-0.9,0.2-1.7,0.5-2.5c0.4-0.8,0.8-1.5,1.4-2c0.6-0.6,1.3-1,2.1-1.3
		c0.8-0.3,1.6-0.5,2.5-0.5h2C274.7,523.9,275.5,524.1,276.3,524.4z M259.2,492.8c0-0.9,0.2-1.7,0.5-2.5c0.4-0.8,0.8-1.5,1.4-2
		c0.6-0.6,1.3-1,2.1-1.3c0.8-0.3,1.6-0.5,2.4-0.5h1.8c0.9,0,1.7,0.2,2.5,0.5c0.8,0.3,1.5,0.8,2.1,1.3c0.6,0.6,1.1,1.2,1.4,2
		c0.4,0.8,0.5,1.6,0.5,2.5V518h-5.5v-11.2h-3.8V518h-5.5V492.8z M238.3,487.2v25.6h3.7v-25.6h5.5v25.6h3.7v-25.6h5.5V518h-23.8
		v-30.8H238.3z M216.1,487.1h9.3c1.8,0,3.2,0.6,4.2,1.7c0.4,0.5,0.6,0.9,0.7,1.3c0.1,0.4,0.2,0.9,0.2,1.4v8.2c0,0.8-0.3,1.6-0.9,2.4
		c-0.6,0.8-1.3,1.6-2.2,2.3c-0.9,0.7-1.8,1.3-2.9,1.8c-1,0.5-2,0.8-2.8,1V518h-5.6V487.1z M205.1,486.5h1.8c0.9,0,1.7,0.2,2.5,0.5
		c0.8,0.3,1.5,0.8,2.1,1.3c0.6,0.6,1.1,1.2,1.4,2c0.4,0.8,0.5,1.6,0.5,2.5V518H208v-11.2h-3.8V518h-5.5v-25.1c0-0.9,0.2-1.7,0.5-2.5
		c0.4-0.8,0.8-1.5,1.4-2c0.6-0.6,1.3-1,2.1-1.3C203.5,486.6,204.3,486.5,205.1,486.5z M190.1,487.1c1,0,1.9,0.2,2.5,0.5
		c0.7,0.4,1.2,0.8,1.7,1.3c0.4,0.5,0.7,1,0.9,1.5c0.2,0.5,0.3,0.9,0.3,1.2v5.8c-0.1,0.4-0.2,0.8-0.3,1.3c-0.2,0.5-0.4,0.9-0.6,1.3
		c-0.2,0.4-0.5,0.8-0.9,1.1c-0.3,0.3-0.7,0.5-1,0.6c0.5,0.1,1,0.2,1.5,0.6c0.4,0.3,0.8,0.7,1.2,1.1c0.3,0.4,0.6,0.9,0.8,1.4
		c0.2,0.5,0.3,1,0.2,1.4v7.3c0,0.3-0.1,0.7-0.3,1.2c-0.2,0.5-0.6,1-1,1.5c-0.5,0.5-1.1,0.9-1.8,1.3c-0.7,0.4-1.6,0.5-2.6,0.5h-9.4
		v-30.9H190.1z"/>
	<path class="st1" d="M186.5,513.7h2.9c0.5,0,0.8-0.1,1-0.4c0.2-0.3,0.3-0.6,0.3-1v-6.5c0-0.4-0.1-0.8-0.2-1.1
		c-0.1-0.4-0.3-0.7-0.5-0.9c-0.2-0.3-0.4-0.4-0.6-0.6c-0.2-0.1-0.4-0.1-0.6-0.1c-0.3,0.1-0.7,0.3-1.1,0.4c-0.4,0.1-0.8,0.3-1.3,0.3
		V513.7z"/>
	<path class="st1" d="M243.1,530.7c0-0.7-0.2-1.3-0.5-1.8c-0.3-0.5-0.6-0.7-1-0.7h-1.1c-0.4,0-0.7,0.2-1.1,0.6
		c-0.3,0.4-0.5,1-0.5,1.9v18.5c0,0.8,0.2,1.5,0.5,1.9c0.4,0.4,0.7,0.6,1,0.6h1.1c0.3,0,0.6-0.2,1-0.7c0.4-0.5,0.5-1,0.5-1.8V530.7z"
		/>
	<path class="st1" d="M222.7,501.7c0.4-0.2,0.8-0.5,1.2-0.8c0.4-0.3,0.7-0.6,1-1c0.3-0.4,0.4-0.8,0.4-1.2v-5.4c0-1-0.4-1.4-1.3-1.4
		h-2.5v10.2C221.9,502,222.3,501.9,222.7,501.7z"/>
	<path class="st2" d="M414.2,479.2c-7.9-0.4-14.3-2.3-19.4-4.8c0.3-0.5,0.6-1,0.8-1.6c-2.4-0.9-4.8-1.8-7.2-2.8
		c-0.1,0.1-0.1,0.2-0.2,0.3c-0.3-0.3-0.7-0.5-1-0.8c-5.1-2.1-10.2-4.3-15.2-6.5c5.1,8.5,16.2,21,38.2,23.3v61.4
		c-7.4,3-28.2,12.8-31.5,30.7H274.3h-5.6h-96c-3.2-17.9-24.1-27.8-31.5-30.7v-61.4c22.7-2.4,33.8-15.5,38.7-24
		c-4.1,1.4-8.5,3.3-13.5,5.6c-0.2,0.1-0.3,0.2-0.5,0.2c-0.7,0.6-1.4,1.3-2.2,1.9c-0.1-0.2-0.3-0.5-0.4-0.7c-2.3,1-4.6,2-7.1,3
		c0.3,0.6,0.6,1.2,1,1.8c-5.2,2.6-11.7,4.6-19.8,5l-1,0.1c-0.8,0.2-1.7,0.5-2.5,0.7v73.2l2.6,0.9c0.3,0.1,28.5,9.7,29.3,28.5
		l0.2,3.6h67.6c12.5,14.6,25.6,28.7,39.5,42.3c0.4,0.7,1,1.3,1.8,1.7c0.5,0.2,1,0.3,1.5,0.3c1,0,1.9-0.4,2.6-1.1
		c14.1-13.9,27.5-28.3,40.2-43.2h66.7l0.2-3.6c0.8-18.7,29-28.4,29.3-28.5l2.6-0.9v-73.5c-0.4-0.1-0.9-0.2-1.3-0.3L414.2,479.2z
		 M276.3,621.2c-11.7-11.6-22.7-23.3-33-35.1h25.4h0.2h5.4h8.2h26.6C298.8,597.9,287.9,609.6,276.3,621.2z"/>
	<path class="st2" d="M274.3,457.7h2.8h82.6c-5.9-2.6-11.9-5.2-18-7.5h-64.6h-2.8h-62.6c-5.7,2.1-10.9,4.2-15.4,6.1
		c-1.2,0.5-2.4,1-3.6,1.4H274.3z"/>
	<path class="st2" d="M181.1,518h9.4c1,0,1.9-0.2,2.6-0.5c0.7-0.4,1.3-0.8,1.8-1.3c0.5-0.5,0.8-1,1-1.5c0.2-0.5,0.3-0.9,0.3-1.2
		v-7.3c0-0.4-0.1-0.9-0.2-1.4c-0.2-0.5-0.4-1-0.8-1.4c-0.3-0.4-0.7-0.8-1.2-1.1c-0.4-0.3-0.9-0.5-1.5-0.6c0.4-0.1,0.7-0.3,1-0.6
		c0.3-0.3,0.6-0.7,0.9-1.1c0.2-0.4,0.5-0.8,0.6-1.3c0.2-0.5,0.3-0.9,0.3-1.3v-5.8c0-0.3-0.1-0.7-0.3-1.2c-0.2-0.5-0.5-1-0.9-1.5
		c-0.4-0.5-1-0.9-1.7-1.3c-0.7-0.4-1.5-0.5-2.5-0.5h-9V518z M186.5,491.9h2.6c0.4,0,0.8,0.1,1,0.4c0.2,0.3,0.3,0.6,0.3,1v3.4
		c-0.1,0.5-0.3,0.9-0.6,1.2c-0.3,0.4-0.6,0.7-1,0.9c-0.4,0.3-0.8,0.5-1.2,0.6c-0.4,0.2-0.8,0.3-1.1,0.3V491.9z M187.9,503.5
		c0.4-0.1,0.8-0.3,1.1-0.4c0.2-0.1,0.4-0.1,0.6,0.1c0.2,0.1,0.4,0.3,0.6,0.6c0.2,0.3,0.3,0.6,0.5,0.9c0.1,0.4,0.2,0.7,0.2,1.1v6.5
		c0,0.4-0.1,0.8-0.3,1c-0.2,0.3-0.5,0.4-1,0.4h-2.9v-9.8C187,503.8,187.4,503.6,187.9,503.5z"/>
	<path class="st2" d="M200.6,488.3c-0.6,0.6-1.1,1.2-1.4,2c-0.4,0.8-0.5,1.6-0.5,2.5V518h5.5v-11.2h3.8V518h5.5v-25.1
		c0-0.9-0.2-1.7-0.5-2.5c-0.4-0.8-0.8-1.5-1.4-2c-0.6-0.6-1.3-1-2.1-1.3c-0.8-0.3-1.6-0.5-2.5-0.5h-1.8c-0.8,0-1.7,0.2-2.4,0.5
		C201.9,487.3,201.2,487.7,200.6,488.3z M204.2,493.3c0-0.8,0.1-1.5,0.4-1.9c0.3-0.4,0.6-0.6,1-0.6h1c0.4,0,0.7,0.2,1,0.7
		c0.3,0.5,0.4,1,0.4,1.8v8.5h-3.8V493.3z"/>
	<path class="st2" d="M216.1,518h5.6v-10.8c0.9-0.2,1.8-0.5,2.8-1c1-0.5,2-1.1,2.9-1.8c0.9-0.7,1.6-1.4,2.2-2.3
		c0.6-0.8,0.9-1.6,0.9-2.4v-8.2c0-0.5-0.1-0.9-0.2-1.4c-0.1-0.4-0.4-0.9-0.7-1.3c-1-1.2-2.4-1.7-4.2-1.7h-9.3V518z M221.5,491.9h2.5
		c0.8,0,1.3,0.5,1.3,1.4v5.4c0,0.4-0.1,0.8-0.4,1.2c-0.3,0.4-0.6,0.7-1,1c-0.4,0.3-0.8,0.6-1.2,0.8c-0.4,0.2-0.8,0.3-1.2,0.4V491.9z
		"/>
	<polygon class="st2" points="232.8,518 256.6,518 256.6,487.2 251.2,487.2 251.2,512.8 247.5,512.8 247.5,487.2 242,487.2 
		242,512.8 238.3,512.8 238.3,487.2 232.8,487.2 	"/>
	<path class="st2" d="M264.7,506.8h3.8V518h5.5v-25.1c0-0.9-0.2-1.7-0.5-2.5c-0.4-0.8-0.8-1.5-1.4-2c-0.6-0.6-1.3-1-2.1-1.3
		c-0.8-0.3-1.6-0.5-2.5-0.5h-1.8c-0.8,0-1.7,0.2-2.4,0.5c-0.8,0.3-1.5,0.8-2.1,1.3c-0.6,0.6-1.1,1.2-1.4,2c-0.4,0.8-0.5,1.6-0.5,2.5
		V518h5.5V506.8z M264.7,493.3c0-0.8,0.1-1.5,0.4-1.9c0.3-0.4,0.6-0.6,1-0.6h1c0.4,0,0.7,0.2,1,0.7c0.3,0.5,0.4,1,0.4,1.8v8.5h-3.8
		V493.3z"/>
	<path class="st2" d="M288.7,517.5c0.7-0.4,1.3-0.8,1.8-1.3c0.5-0.5,0.8-1,1-1.5c0.2-0.5,0.3-0.9,0.3-1.2v-7.3
		c0-0.4-0.1-0.9-0.2-1.4c-0.2-0.5-0.4-1-0.8-1.4c-0.3-0.4-0.7-0.8-1.2-1.1c-0.4-0.3-0.9-0.5-1.5-0.6c0.4-0.1,0.7-0.3,1-0.6
		c0.3-0.3,0.6-0.7,0.9-1.1c0.2-0.4,0.5-0.8,0.6-1.3c0.2-0.5,0.3-0.9,0.3-1.3v-5.8c0-0.3-0.1-0.7-0.3-1.2c-0.2-0.5-0.5-1-0.9-1.5
		c-0.4-0.5-1-0.9-1.7-1.3c-0.7-0.4-1.5-0.5-2.5-0.5h-9V518h9.4C287.1,518,287.9,517.8,288.7,517.5z M282,491.9h2.6
		c0.4,0,0.8,0.1,1,0.4c0.2,0.3,0.3,0.6,0.3,1v3.4c-0.1,0.5-0.3,0.9-0.6,1.2c-0.3,0.4-0.6,0.7-1,0.9c-0.4,0.3-0.8,0.5-1.2,0.6
		c-0.4,0.2-0.8,0.3-1.1,0.3V491.9z M284.9,513.7H282v-9.8c0.5-0.1,0.9-0.2,1.3-0.3c0.4-0.1,0.8-0.3,1.1-0.4c0.2-0.1,0.4-0.1,0.6,0.1
		c0.2,0.1,0.4,0.3,0.6,0.6c0.2,0.3,0.3,0.6,0.5,0.9c0.1,0.4,0.2,0.7,0.2,1.1v6.5c0,0.4-0.1,0.8-0.3,1
		C285.8,513.5,285.4,513.7,284.9,513.7z"/>
	<path class="st2" d="M295.6,516.4c0.4,0.5,0.9,0.9,1.4,1.2c0.5,0.3,1.1,0.4,1.6,0.4h9.2v-5.2h-7.3c-0.5,0-0.8-0.3-0.8-1v-18.9
		c0-0.7,0.3-1,0.8-1h2.8v5.3h4.9v-6.7c0-0.3-0.1-0.7-0.3-1.1c-0.2-0.4-0.4-0.8-0.8-1.1c-0.3-0.4-0.8-0.7-1.3-0.9
		c-0.5-0.2-1.1-0.4-1.8-0.4h-5.6c-0.6,0-1.2,0.1-1.7,0.4c-0.5,0.3-1,0.7-1.4,1.2c-0.4,0.5-0.7,1-0.9,1.6c-0.2,0.6-0.4,1.2-0.4,1.8
		v21c0,0.6,0.1,1.2,0.4,1.8C294.8,515.4,295.2,515.9,295.6,516.4z"/>
	<path class="st2" d="M316.1,504.3l1.5-1.4l3.3,15h6l-4.6-18.2c0.3-0.4,0.5-0.7,0.8-1c0.2-0.3,0.4-0.7,0.6-1.2
		c0.2-0.5,0.4-1.1,0.5-1.8c0.2-0.7,0.3-1.6,0.5-2.8c0.1-0.3,0.1-0.5,0.2-0.6c0.1-0.1,0.3-0.1,0.6-0.1h1v-5.2h-4
		c-0.7,0-1.2,0.2-1.5,0.5c-0.3,0.3-0.5,0.9-0.6,1.6c-0.2,1.7-0.5,3.1-0.8,4.2c-0.3,1.1-0.6,1.9-1,2.6c-0.4,0.7-0.8,1.2-1.2,1.6
		c-0.4,0.4-0.8,0.8-1.3,1.3v-11.7h-5.5V518h5.5V504.3z"/>
	<polygon class="st2" points="328.9,518 334.4,518 338.8,498.2 338.8,518 344.3,518 344.3,487.1 338.8,487.1 334.4,506.5 
		334.4,487.1 328.9,487.1 	"/>
	<polygon class="st2" points="356.9,487.1 352.4,506.5 352.5,487.1 347,487.1 347,518 352.5,518 356.9,498.2 356.9,518 362.4,518 
		362.4,487.1 	"/>
	<path class="st2" d="M349.1,482.3c0.3,0.7,0.7,1.3,1.3,1.6c0.6,0.4,1.3,0.6,2.1,0.8c0.8,0.1,1.8,0.2,2.9,0.2c1,0,2-0.1,2.8-0.2
		c0.8-0.1,1.6-0.4,2.1-0.8c0.6-0.4,1-0.9,1.3-1.6c0.3-0.7,0.4-1.7,0.4-2.9h-3.7c0.1,0.7,0,1.3,0,1.7c-0.1,0.4-0.2,0.7-0.5,0.9
		c-0.2,0.2-0.5,0.4-0.9,0.4c-0.4,0.1-0.9,0.1-1.5,0.1c-0.6,0-1.1,0-1.5-0.1c-0.4-0.1-0.7-0.2-0.9-0.4c-0.2-0.2-0.4-0.5-0.5-0.9
		c-0.1-0.4-0.1-1-0.1-1.7h-3.7C348.7,480.6,348.8,481.6,349.1,482.3z"/>
	<path class="st2" d="M231.6,551.7h-2.2v-27.1h-14.8v5.5c0,4.3-0.1,7.9-0.2,10.5c-0.1,2.7-0.3,4.8-0.5,6.3c-0.2,1.2-0.3,2.1-0.5,2.7
		c-0.2,0.6-0.3,1.1-0.5,1.4c-0.2,0.3-0.3,0.5-0.5,0.5c-0.2,0.1-0.3,0.1-0.4,0.2h-1.7v4.8h21.2V551.7z M223.9,551.7h-5.6
		c0.2-0.2,0.4-0.7,0.6-1.5c0.2-0.8,0.3-1.8,0.4-2.9c0.1-1.1,0.2-2.3,0.3-3.6c0.1-1.3,0.1-2.5,0.2-3.7c0-1.2,0.1-2.2,0.1-3.1
		c0-0.9,0-1.5,0-1.9v-4.8h4V551.7z"/>
	<path class="st2" d="M248.5,530.3c0-0.9-0.2-1.7-0.5-2.5c-0.4-0.8-0.8-1.5-1.4-2c-0.6-0.6-1.3-1-2.1-1.3c-0.8-0.3-1.6-0.5-2.4-0.5
		h-2c-0.9,0-1.7,0.2-2.5,0.5c-0.8,0.3-1.5,0.8-2.1,1.3c-0.6,0.6-1.1,1.2-1.4,2c-0.4,0.8-0.5,1.6-0.5,2.5v19.4c0,0.9,0.2,1.7,0.5,2.5
		c0.4,0.8,0.8,1.4,1.4,2c0.6,0.6,1.3,1,2.1,1.3c0.8,0.3,1.6,0.5,2.5,0.5h2c0.8,0,1.6-0.2,2.4-0.5c0.8-0.3,1.5-0.8,2.1-1.3
		c0.6-0.6,1.1-1.2,1.4-2c0.4-0.8,0.5-1.6,0.5-2.5V530.3z M242.5,551c-0.4,0.5-0.7,0.7-1,0.7h-1.1c-0.3,0-0.6-0.2-1-0.6
		c-0.4-0.4-0.5-1-0.5-1.9v-18.5c0-0.8,0.2-1.5,0.5-1.9c0.3-0.4,0.7-0.6,1.1-0.6h1.1c0.4,0,0.7,0.2,1,0.7c0.3,0.5,0.5,1,0.5,1.8v18.5
		C243.1,550,242.9,550.5,242.5,551z"/>
	<path class="st2" d="M256.6,555.4v-24.7c0-0.7,0.3-1,0.8-1h5.9v-5.2H255c-0.6,0-1.1,0.1-1.6,0.4c-0.5,0.3-0.9,0.6-1.3,1
		c-0.4,0.4-0.6,0.9-0.8,1.4c-0.2,0.5-0.3,1.1-0.3,1.7v26.3H256.6z"/>
	<path class="st2" d="M271.9,523.9c-0.9,0-1.7,0.2-2.5,0.5c-0.8,0.3-1.5,0.8-2.1,1.3c-0.6,0.6-1.1,1.2-1.4,2
		c-0.4,0.8-0.5,1.6-0.5,2.5v19.4c0,0.9,0.2,1.7,0.5,2.5c0.4,0.8,0.8,1.4,1.4,2c0.6,0.6,1.3,1,2.1,1.3c0.8,0.3,1.6,0.5,2.5,0.5h2
		c0.8,0,1.6-0.2,2.4-0.5c0.8-0.3,1.5-0.8,2.1-1.3c0.6-0.6,1.1-1.2,1.4-2c0.4-0.8,0.5-1.6,0.5-2.5v-19.4c0-0.9-0.2-1.7-0.5-2.5
		c-0.4-0.8-0.8-1.5-1.4-2c-0.6-0.6-1.3-1-2.1-1.3c-0.8-0.3-1.6-0.5-2.4-0.5H271.9z M274.5,528.9c0.3,0.5,0.5,1,0.5,1.8v18.5
		c0,0.7-0.2,1.3-0.5,1.8c-0.4,0.5-0.7,0.7-1,0.7h-1.1c-0.3,0-0.6-0.2-1-0.6c-0.4-0.4-0.5-1-0.5-1.9v-18.5c0-0.8,0.2-1.5,0.5-1.9
		c0.3-0.4,0.7-0.6,1.1-0.6h1.1C273.8,528.2,274.2,528.5,274.5,528.9z"/>
	<path class="st2" d="M282.9,555.4h9.4c1,0,1.9-0.2,2.6-0.5c0.7-0.4,1.3-0.8,1.8-1.3c0.5-0.5,0.8-1,1-1.5c0.2-0.5,0.3-0.9,0.3-1.2
		v-7.3c0-0.4-0.1-0.9-0.2-1.4c-0.2-0.5-0.4-1-0.8-1.4c-0.3-0.4-0.7-0.8-1.2-1.1c-0.4-0.3-0.9-0.5-1.5-0.6c0.4-0.1,0.7-0.3,1-0.6
		c0.3-0.3,0.6-0.7,0.9-1.1c0.2-0.4,0.5-0.8,0.6-1.3c0.2-0.5,0.3-0.9,0.3-1.3V529c0-0.3-0.1-0.7-0.3-1.2c-0.2-0.5-0.5-1-0.9-1.5
		c-0.4-0.5-1-0.9-1.7-1.3c-0.7-0.4-1.5-0.5-2.5-0.5h-9V555.4z M288.3,529.3h2.6c0.4,0,0.8,0.1,1,0.4c0.2,0.3,0.3,0.6,0.3,1v3.4
		c-0.1,0.5-0.3,0.9-0.6,1.2c-0.3,0.4-0.6,0.7-1,0.9c-0.4,0.3-0.8,0.5-1.2,0.6c-0.4,0.2-0.8,0.3-1.1,0.3V529.3z M288.3,541.3
		c0.5-0.1,0.9-0.2,1.3-0.3c0.4-0.1,0.8-0.3,1.1-0.4c0.2-0.1,0.4-0.1,0.6,0.1c0.2,0.1,0.4,0.3,0.6,0.6c0.2,0.3,0.3,0.6,0.5,0.9
		c0.1,0.4,0.2,0.7,0.2,1.1v6.5c0,0.4-0.1,0.8-0.3,1c-0.2,0.3-0.5,0.4-1,0.4h-2.9V541.3z"/>
	<path class="st2" d="M304.5,524.4c-0.8,0.3-1.5,0.8-2.1,1.3c-0.6,0.6-1.1,1.2-1.4,2c-0.4,0.8-0.5,1.6-0.5,2.5v19.4
		c0,0.9,0.2,1.7,0.5,2.5c0.4,0.8,0.8,1.4,1.4,2c0.6,0.6,1.3,1,2.1,1.3c0.8,0.3,1.6,0.5,2.5,0.5h2c0.8,0,1.6-0.2,2.4-0.5
		c0.8-0.3,1.5-0.8,2.1-1.3c0.6-0.6,1.1-1.2,1.4-2c0.4-0.8,0.5-1.6,0.5-2.5v-19.4c0-0.9-0.2-1.7-0.5-2.5c-0.4-0.8-0.8-1.5-1.4-2
		c-0.6-0.6-1.3-1-2.1-1.3c-0.8-0.3-1.6-0.5-2.4-0.5h-2C306.1,523.9,305.3,524.1,304.5,524.4z M308.5,528.2c0.4,0,0.7,0.2,1,0.7
		c0.3,0.5,0.5,1,0.5,1.8v18.5c0,0.7-0.2,1.3-0.5,1.8c-0.4,0.5-0.7,0.7-1,0.7h-1.1c-0.3,0-0.6-0.2-1-0.6c-0.4-0.4-0.5-1-0.5-1.9
		v-18.5c0-0.8,0.2-1.5,0.5-1.9c0.3-0.4,0.7-0.6,1.1-0.6H308.5z"/>
	<path class="st2" d="M323.6,544.6c0.9-0.2,1.8-0.5,2.8-1c1-0.5,2-1.1,2.9-1.8c0.9-0.7,1.6-1.4,2.2-2.3c0.6-0.8,0.9-1.6,0.9-2.4V529
		c0-0.5-0.1-0.9-0.2-1.4c-0.1-0.4-0.4-0.9-0.7-1.3c-1-1.2-2.4-1.7-4.2-1.7H318v30.9h5.6V544.6z M323.5,529.3h2.5
		c0.8,0,1.3,0.5,1.3,1.4v5.4c0,0.4-0.1,0.8-0.4,1.2c-0.3,0.4-0.6,0.7-1,1c-0.4,0.3-0.8,0.6-1.2,0.8c-0.4,0.2-0.8,0.3-1.2,0.4V529.3z
		"/>
	<path class="st2" d="M539.7,389.7c-18.3,10.7-38.9,22.8-61.5,27.3c-1.1,0.2-2.2,0.4-3.3,0.6c-2.5,0.4-5.1,0.7-7.7,0.9
		c0.6-0.4,1.2-0.7,1.7-1.1c0.2-0.1,0.4-0.3,0.6-0.4c4.3-3.7,8.6-7.2,12.7-11c0.2-2.1,0.8-4.2,1.6-6.1c-0.2,0.1-0.5,0.1-0.7,0.2
		c0.9-8,2.3-15.6,1.4-23.4c-0.4,0.1-0.6,0-0.7,0.1c-4.3,7.6-8.7,15.1-13,22.8c-0.7,1.3-1.5,2.4-2.6,3.6c-1.4,1.4-2.1,3.5-2.9,5.3
		c-0.8,1.9-1,4.1-2.1,5.7c-1,1.5-1.5,3-1.7,4.6c-1.2,0-2.4,0.1-3.6,0.1c-0.2,0-0.5,0-0.7,0c-0.1-2.2-0.8-3.8-2.5-4.4
		c-0.7-3.1-1.4-5.6-1.9-8.2c-0.6-3.5-1.2-7.1-1.6-10.7c-0.2-2,0.3-3.8,3.1-4.3c1.1,6.2,1.1,12.5,4.7,18.6c1.6-4.3,2.4-8.1,2.9-11.9
		c0.7-4.9-0.1-9.5-3.6-13.4c-0.8-0.8-0.8-2.3-1.2-3.5c-0.5-1.7-0.8-3.5-1.4-5.2c-2-5.6-1.4-11.3-0.3-16.9c0.1-0.8,1-1.4,1.9-2.6
		c1.8,4.2,1,8,1.7,11.6c0.7,3.7,1.4,7.5,4.1,11.4c2.3-9.8,2-19.3,2.8-28.8c1.1,0.6,2.1,1.3,2.4,2.2c0.6,2.3,1.2,4.6,1.1,6.9
		c-0.1,9.6-0.5,19.2-0.8,28.8c0,1.5,0,2.9,0,4.4c0.3,0.1,0.6,0.2,0.9,0.2c1-1.5,2-2.9,2.9-4.4c3.6-6.1,6.6-12.5,11.2-18
		c1.1-1.4,1.3-3.5,1.6-5.4c0.2-1.2-0.3-2.5-0.3-3.7c0.1-7-2.5-13.1-6.5-18.5c-4.2-5.7-7.1-11.9-8.4-18.9c-0.2-1.1-0.7-2.2-1-3.4
		c-2.2,0.4-2.4,1.9-2.7,3.2c-0.9,4.2-2.8,7.8-5,11.4c-2.1,3.4-4.6,6.7-6.6,10.1c-2.3,3.9-5,7.8-6.4,12.1c-2.7,8.1-3,16.7-2.3,25.2
		c0.8,9.5,0.6,18.9,0,28.3c-0.3,4.5-1.3,5.1-5.4,3.4c2-11.4,2.1-26.3,0.2-30.5c-2.1,5.9-4.2,11.8-6.4,17.6
		c-1.5,3.9-3.5,7.6-6.5,10.6c-0.9,0.9-1.8,1.8-3.6,0.7c0.4-0.9,0.6-2.1,1.3-2.8c2.8-2.7,4-6.3,5.3-9.8c1.8-4.7,3.7-9.3,5.3-14
		c1.2-3.5,2.2-7.2,3-10.8c0.3-1.3,0-2.8-0.5-4.1c-0.2-0.5-0.4-1-0.5-1.5c-4.7,14.9-10,29.6-15.8,44c-2.5-0.7-5-1.4-7.4-2.1
		c-4.5-1.4-8.9-2.9-13.2-4.6l0,0.3l-2-1c-3.8-1.5-7.5-3.1-11-4.7c-2.3-1.1-4.6-2.1-6.8-3.2c-4.1-2-7.9-4-11.4-6
		c-27.1-15-61.3-23.3-96.3-23.3c-18.8,0-36.8,2.3-53.7,6.9c-15.6,4.3-30.3,11.4-44.5,18.3c-2.4,1.2-4.8,2.3-7.2,3.5
		c-0.4,0.2-0.8,0.4-1.1,0.5l-16.9,8.9l0.2-1.4c-2.4,1-4.8,1.9-7.2,2.8c-2.6,0.9-5.2,1.8-7.8,2.6c-2.5,0.8-4.9,1.5-7.4,2.2
		c-1.3,0.3-2.5,0.7-3.8,1c0.1-1.4,0.4-2.8,0.9-4.1c-2.8-9.1-5.7-18.2-8.4-27.3c-7.8-22.6-14.3-45.7-19.6-69.3
		c0,12.2-1.7,24.3-1.6,36.6c1.3,0.2,2.2,0.3,3.1,0.4c3.6,0.6,6,2.5,7.4,6c1.1,2.7,1,5.4,0.7,8.2c-0.5,4.2-0.9,8.5-1.5,13
		c6.5,0.5,8.8,4.5,9.6,10c0.9,6.1,0.2,11.9-1.3,17.8c-0.3,1.3-0.6,2.6-1,4.1c1.1,0.3,1.9,0.8,2.7,0.7c2.3-0.3,3.5,1.1,4,2.9
		c0.2,0.7,0.4,1.4,0.6,2.1c-1.5,0.3-3,0.6-4.4,0.9c-0.7-1.1-1.9-1.7-3.9-2.2c-1.3-0.3-2.6-0.7-4-1.1c0.2-1.4,0.3-2.4,0.5-3.3
		c0.8-3.4,2.1-6.7,2.5-10.1c0.4-3.8,0.4-7.8,0-11.6c-0.5-4.1-2.6-5.2-6.8-4.5c-1.4,0.2-2.9,0-4.7,0c0.2-2.6,0.4-4.8,0.6-7
		c0.5-4.4,1.2-8.8,1.4-13.3c0.2-7.6-1-8.6-8.5-7.6c-2.7,0.4-3.3,0.1-3.3-2.7c0-3.7-1-7.1-2.3-10.5c-1.9-5-6-7.1-11-7.6
		c-2.6-0.2-4.9,0.7-6.5,3c-3,4.3-3.5,9-2.1,13.9c0.4,1.4,0.8,2.8,1.3,4.4c-1.1,0.5-1.9,1.1-2.8,1.3c-3.2,0.9-5,3.1-5.4,6.2
		c-0.3,2-0.1,4.2,0.3,6.2c1.1,4.7,3.6,8.7,7,12.2c1,1,1.9,2.2,2.9,3.4c-2.3,2.5-4.6,4.3-5.4,7.6c8.9,3.5,16.2,9,22.9,15.7
		c0.2-0.5,0.5-0.8,0.4-1c-3.8-10.1-7.5-20.3-13.6-29.4c-1-1.5-1.9-3.1-2.6-4.7c-0.3-0.6,0-1.4,0-3.2c2.6,2.7,4.5,4.7,6.7,6.9
		c1.8-4.4-1.6-8.5,0.5-12.8c1.6,1.7,2,3.5,2.5,5.4c1.7,6.3,3.3,12.6,5.1,18.9c1.5,5.2,3.2,10.4,4.9,15.5c0.5,1.6,0.9,3.4,2.9,4.8
		c0.2-1.6,0.4-2.6,0.5-3.7c0.7-4.3,1.2-8.5,2-12.8c0.6-3,1.8-3.2,4.7-1.4c-0.1,0.6-0.1,1.3-0.2,2c-1.6,7.1-2.1,14.3-2.3,21.5
		c0,1.2-0.1,2.3-0.1,3.5c-2.7,0.2-5.4,0.3-8,0.3c-1,0-2,0-2.9-0.1c-0.5-0.9-1-1.7-1.5-2.6c-2.6-4.3-5.6-8.3-9.8-11.2
		c-1.4-0.9-2.6-2.1-3.9-3.1c-2-1.4-4-2.9-6.6-3.2c-0.1,4.6,0.5,5.6,9.9,14.4c-0.3,1.1-0.8,2.3-0.9,3.5c0,0.4-0.1,0.7-0.2,1
		c-5.4-0.9-10.5-2.2-15.3-3.9c-1.3-0.5-2.7-1-4-1.5c-14.8-5.7-30-13.2-45.4-22.6l-8.1-4.9l13,81.9l2.1,1
		c0.4,0.2,36.4,16.8,76.8,16.8c1.4,0,2.8,0,4.2-0.1c13.2-0.4,24.3-2.2,33.9-4.6c0.9-0.2,1.7-0.4,2.5-0.7c7.4-2,14-4.5,19.9-6.9
		c2.5-1,4.8-2,7.1-3c0.9-0.4,1.7-0.8,2.6-1.1c0.2-0.1,0.3-0.2,0.5-0.2c5-2.2,9.4-4.2,13.5-5.6c0.4-0.1,0.8-0.3,1.3-0.4
		c3.4-1.1,7.3-2.6,11.6-4.3c1.2-0.5,2.3-0.9,3.6-1.4c4.6-1.9,9.7-4,15.4-6.1c16.9-6.2,38.6-12.5,64-12.8c23.2,0.6,45,4.8,65,12.4
		c0.3,0.1,0.7,0.3,1,0.4c6,2.3,12,4.9,18,7.5c2.4,1.1,4.8,2.1,7.2,3.2c1.7,0.7,3.4,1.5,5,2.2c5,2.2,10.1,4.4,15.2,6.5
		c0.4,0.2,0.8,0.3,1.2,0.5c2.4,1,4.8,1.9,7.2,2.8c3.7,1.4,7.5,2.7,11.3,3.8c3.2,1,6.4,1.8,9.6,2.6c0.4,0.1,0.9,0.2,1.3,0.3
		c13,3,26.4,4.6,40,4.6c0,0,0,0,0,0c47.2,0.9,79.1-15.8,79.1-15.8l10.8-83.5L539.7,389.7z M462.5,426.6c1.1,0.2,26.2,17.5,26.4,18.1
		c0.1,0.3-21.1,19-30.6,27.1l-2.1,1.8l0.3-2.3h0c0.2-1.2,1.2-11.3,2.4-22.4s2.2-20.7,2.3-21.3C461.4,426.6,461.7,426.4,462.5,426.6z
		 M230.7,417.8c-3,0.5-8.6,2.1-14.9,4.1c0.4-2.6,0.3-5.2-0.4-7.7c-0.8-2.8-2.3-5.3-4.3-7.3c8.9-2.5,22.7-5.8,25-5.8
		c1.1,0,1.3,0.4,1.6,3.8c0.2,2.1,0.4,5.6,0.4,7.7C238.1,416.9,238.8,416.4,230.7,417.8z M176.2,399.9c22.7-11.4,27.3-13.3,40.3-17.4
		c6-1.8,20.2-5.3,20.5-4.9c0,0.1,0.3,5,0.5,11l0.4,10.9h-2.3c-1.2,0-7,1.1-12.8,2.3c-4.2,0.9-8.4,2-13.2,3.5
		c-1.1-0.9-2.4-1.7-3.7-2.3c-0.8-0.3-1.6-0.6-2.4-0.9l-1.4,5.2c0.2,0.1,0.4,0.2,0.7,0.2c-1.1,0.4-2.2,0.8-3.4,1.2h0.3l3.6,0.5
		c0.7-0.2,1.3-0.4,1.8-0.6c2.5,1.5,4.5,4,5.3,6.9c0.8,2.7,0.6,5.7-0.6,8.3c-1,0.3-2,0.7-3,1l0.9,1.6c0.2-0.1,0.4-0.1,0.6-0.2
		c-1.3,1.6-3,3-5,3.7c-2.1,0.8-4.4,1-6.5,0.6c0.3-0.1,0.7-0.3,1-0.4c-0.1-0.1-0.3-0.2-0.3-0.4v-1.5c-1.2,0.5-2.4,1-3.5,1.4
		c0,0,0,0,0,0c-2.3-1.1-4.3-2.8-5.5-5.1c-1.1-2-1.6-4.3-1.5-6.6c0.1-1,0.3-2,0.6-3c2.5-1,5.1-1.9,7.4-2.8l-1.3-0.1v-1.4
		c-1.6,0.6-3.2,1.2-4.9,1.8c0.2-0.4,0.5-0.7,0.7-1.1c1.6-2,3.8-3.5,6.3-4.2l-1.4-5.2c-4.2,1.2-7.9,4-10.2,7.7
		c-1,1.6-1.7,3.5-2.1,5.3c-1.5,0.6-3.1,1.2-4.8,1.9c-7.3,2.8-13.4,5.2-13.5,5.2s-0.4-1.6-0.6-3.5v0c-0.2-1.9-0.3-5.4-0.3-7.8l0-4.3
		L176.2,399.9z M162,436.2l0.2,6.4l-3.9,1.7c-16.8,7.3-45.8,14.7-57.9,14.7l-4.6,0l-0.3-2.4v0C94.9,453,94,444.1,94,443
		c0-0.7,0.7-1,3.2-1.3c14.2-1.6,28.1-4.4,40.8-8.1c7.4-2.2,15.6-4.8,18.2-6l4.8-2l0.4,2.1C161.6,428.8,161.9,432.6,162,436.2z
		 M102.3,422.4c15.1-2.1,23.5-3.6,30.8-5.5c7.9-2,19.3-5.8,23.9-7.9l3.4-1.6l0.4,5.5c0.2,3,0.4,6.6,0.4,8.1l0,2.6l-6.6,2.7
		c-11.3,4.6-30.7,9.7-43.9,11.7c-17.4,2.6-16.7,2.5-17,1.5h0c-0.5-1.3-2.2-15.1-1.9-15.4C91.8,423.9,96.6,423.1,102.3,422.4z
		 M11.1,395c0.2-0.2,2.3,0.9,4.7,2.3c12.6,7.3,34.8,17.6,47,21.8c7.9,2.7,17.4,4.7,22.4,4.8c4.9,0.1,4.4-0.6,5.4,7.6
		c0.3,2.8,0.7,5.8,0.9,6.7l0.3,1.6l-8.9-0.1c-6.7,0-10.4-0.4-15.1-1.3c-8.9-1.8-24.9-8.2-44.9-18c-5.7-2.8-8.4-4.4-8.7-5.3
		C13.6,413.4,10.8,395.3,11.1,395z M17.7,438.3c0-0.2-0.7-4.8-1.6-10.2c-0.9-5.4-1.5-9.8-1.4-9.8c0.1,0,3.3,1.6,7,3.5
		c8.3,4.2,21.1,9.9,31.6,14c10.5,4.1,17.2,5.4,29.2,5.8l9.5,0.3l0.7,6.5c0.4,3.6,0.8,7.5,0.9,8.7l0.3,2.1l-6-0.1
		c-3.3,0-6.9-0.2-7.9-0.3c-1.1-0.1-6.7-1.3-12.6-2.5c-8.5-1.8-13.9-3.5-26.7-8.1C25.6,442.7,17.7,439.3,17.7,438.3z M88.7,478.2
		L88.7,478.2c-11.8-0.7-25.1-2.8-36.5-5.6c-7.7-1.9-24-7.3-27.8-9.2l-3.1-1.5l-1.6-9.7c-0.9-5.3-1.6-10-1.6-10.4
		c0-0.5,0.7-0.3,2.4,0.6c1.3,0.8,7.4,3.2,13.6,5.4c6.2,2.2,13.4,4.8,16,5.8s9.8,3,16,4.4c9.6,2.2,12.4,2.6,19.4,2.9l8.2,0.3l0.9,7.7
		c0.5,4.3,0.9,8.2,0.9,8.7C95.7,478.6,95.7,478.6,88.7,478.2z M156.5,465.4c-8.8,3.8-15,5.9-23.5,8.2c-12.5,3.3-34.7,5.9-35.2,4.2
		c-0.2-0.8-2-15.1-2-16.3c0-0.4,1.7-0.6,5.2-0.6c11.9,0,39.9-7,56.4-14.1c2.6-1.1,4.8-1.9,4.9-1.7c0.1,0.1,0.3,4.2,0.4,9l0.1,8.7
		L156.5,465.4z M163.8,436.7L163.8,436.7c-0.2-2.8-0.4-6.7-0.4-8.7v-3.5l2.3-0.9c3.7-1.5,9.6-3.8,15.8-6.2c-0.3,4,0.7,8.1,3,11.4
		c0.9,1.3,2,2.5,3.3,3.5c-4.4,1.8-9.4,3.8-13.1,5.3l-10.5,4.1L163.8,436.7z M238.3,435.7l-4.6,1c-6.4,1.4-24.1,7.4-35.5,11.9
		c-5.2,2.1-13.8,5.4-19.1,7.4c-5.2,2-10.5,4-11.6,4.5c-1.1,0.5-2.2,0.7-2.3,0.5c-0.1-0.2-0.3-4.2-0.5-8.9l-0.2-8.5l9.8-3.9
		c4-1.6,10-4,15.3-6.2c2.8,1.7,6.1,2.7,9.4,2.7c5.6-0.1,11.1-3,14.2-7.7c1-1.4,1.7-3,2.2-4.7c6.9-2.3,13.3-4,17-4.7
		c2.8-0.5,5.2-0.9,5.5-0.9c0.2,0,0.4,3.9,0.4,8.7V435.7z M239,402.6L239,402.6c-0.2-1.9-0.3-7.6-0.3-12.9v-9.5l5.8-1.3
		c14.2-3.1,45-3,64.3,0.2l1.8,0.3v26.2l-2.1-0.4c-25.3-4.3-45.6-4.3-65.7-0.1l-3.3,0.7L239,402.6z M311.6,434.9l-2.1-0.4
		c-25.3-4.3-45.6-4.3-65.7-0.1l-3.3,0.7l-0.3-3.4h0c-0.2-1.9-0.3-7.6-0.3-12.9v-9.5l5.8-1.3c14.2-3.1,45-3,64.3,0.2l1.8,0.3V434.9z
		 M338.6,411.6c-0.5,15.1-0.8,28.2-0.8,29.1c0,0.9-0.2,1.5-0.4,1.5c-0.2,0-3-0.9-6.2-1.9v0c-3.2-1-8.5-2.6-11.8-3.4l-6-1.5l0.2-4.1
		c0.1-2.2,0.3-15.1,0.4-28.7s0.3-24.7,0.5-24.8c0.6-0.6,24,5.2,24.9,6.1C339.3,383.9,339,396.4,338.6,411.6z M355.5,449.3
		c-4.3-1.8-9.6-4-11.9-4.8c-2.3-0.8-4.2-1.9-4.2-2.2c0-4.5,1.8-57.4,2-57.6c0.4-0.4,11.1,3.9,17.6,7l6.3,3v2.9
		c0,2.7-1.5,45.4-1.8,52l-0.1,2.9L355.5,449.3z M365.1,453.3c-0.3-0.2,1.9-56.6,2.2-56.9c0.2-0.2,4.3,1.7,9.2,4.2
		c4.9,2.5,9.5,4.7,10.2,4.9c1.2,0.4,1.3,0.7,1.3,4.5c0,2.2-0.4,11.1-0.8,19.7c-0.4,8.6-1,19.1-1.2,23.4c-0.3,5.1-0.6,7.8-1,7.8
		c-0.3,0-1.8-0.6-3.1-1.2h0c-1.4-0.6-5.7-2.3-9.5-3.7C368.4,454.6,365.2,453.4,365.1,453.3z M440.8,477.6
		c-15.2-1.6-30.2-5.7-47.3-12.9l-5.8-2.4v-4.8c0-5.7,1.9-47.4,2.3-49.2l0.2-1.2l3.2,1.5c1.5,0.7,4,1.6,6.9,2.7l0-0.1l0,0.1
		c4.5,1.6,10,3.4,14.2,4.6c7.6,2.2,16.9,4,30.8,5.9c6.9,1,12.6,1.8,12.6,1.9c0.1,0.1-1.1,12.2-2.7,26.9s-2.8,26.9-2.8,27.1
		C452.6,478,444.3,478,440.8,477.6z M530.2,461.1c-0.4,1.3-4.3,3.1-13.9,6.3c-14.2,4.8-31,8.6-43.8,9.9c-7.5,0.7-18,1.4-17.7,1.1
		c0.2-0.1,8.8-7.7,19.2-16.8l18.9-16.6h2.8c1.9,0,6.4-1.2,14.5-3.9c10.1-3.3,12.6-4.4,18.1-7.7c3.5-2.1,6.5-3.7,6.6-3.6
		C535.2,430.1,530.9,458.9,530.2,461.1z M535.9,425.5c-0.3,1.3-5,4.5-12.6,8.6c-5.1,2.8-24.6,9.2-27.8,9.2c-2,0-3.9-1.2-15.9-9.5
		l-13.7-9.5l2.7-0.4c11.5-1.8,21.5-4.8,34.4-10.4c8.3-3.6,27.2-13,33.4-16.7c2.2-1.3,4-2.2,4.1-2.1
		C540.8,394.9,536.6,422.6,535.9,425.5z"/>
	<path class="st2" d="M206.4,425c-2.1,0.7-4.2,1.5-6.2,2.2v2c2.4-0.9,4.9-1.8,7.4-2.7L206.4,425z"/>
	<path d="M162.6,411c0,2.4,0.1,5.9,0.3,7.8v0c0.2,1.9,0.5,3.5,0.6,3.5s6.2-2.3,13.5-5.2c1.7-0.6,3.2-1.3,4.8-1.9
		c0.4-1.9,1.1-3.7,2.1-5.3c2.3-3.7,6-6.5,10.2-7.7v0h0c0,0,0,0,0,0l1.4,5.2c-2.5,0.7-4.7,2.2-6.3,4.2c-0.3,0.3-0.5,0.7-0.7,1.1
		c1.7-0.6,3.4-1.2,4.9-1.8v-1.8l5.5-0.3l0,0h0.3c1.2-0.4,2.3-0.8,3.4-1.2c-0.2-0.1-0.4-0.2-0.7-0.2l1.4-5.2c0.8,0.2,1.6,0.5,2.4,0.9
		c1.3,0.6,2.6,1.4,3.7,2.3c4.8-1.5,9-2.6,13.2-3.5c5.8-1.3,11.6-2.3,12.8-2.3h2.3l-0.4-10.9c-0.2-6-0.4-11-0.5-11
		c-0.3-0.3-14.5,3.1-20.5,4.9c-13.1,4-17.6,6-40.3,17.4l-13.6,6.8L162.6,411z"/>
	<path class="st3" d="M200.2,422c1.1-0.2,2.1-0.5,3-1.1l-3-3.9V422z"/>
	<path class="st3" d="M204.5,422.6c-1.3,0.8-2.8,1.3-4.3,1.5v3.2c2-0.7,4-1.5,6.2-2.2L204.5,422.6z"/>
	<path class="st3" d="M197.4,417.1l-3,3.8c0.9,0.5,1.9,0.9,3,1.1V417.1z"/>
	<path class="st3" d="M193.2,422.5l-3.2,4.1l7.7-14.1l-2.8-0.1c-2.3,0.9-4.8,1.8-7.4,2.8c-0.3,1-0.5,2-0.6,3
		c-0.2,2.3,0.4,4.6,1.5,6.6c1.2,2.2,3.2,4,5.5,5.1c0,0,0,0,0,0c1.1-0.5,2.2-0.9,3.5-1.4v-4.3C195.9,423.9,194.5,423.3,193.2,422.5z"
		/>
	<path class="st3" d="M204.1,411.9l-4.1,0.6l4.2,7.8c0.4-0.3,0.7-0.6,1-0.9l1.4,1.4c-0.5,0.5-0.9,0.9-1.5,1.3l1.5,2.8
		c1-0.3,2-0.7,3-1c1.2-2.6,1.4-5.6,0.6-8.3c-0.8-2.9-2.8-5.4-5.3-6.9c-0.5,0.2-1.1,0.4-1.8,0.6l0.9,0.1V411.9z"/>
	<path class="st3" d="M236.2,401.1c-2.3,0-16.1,3.2-25,5.8c2,2,3.5,4.6,4.3,7.3c0.7,2.5,0.8,5.2,0.4,7.7c6.2-2,11.9-3.6,14.9-4.1
		c8.1-1.4,7.4-0.8,7.4-5.2c0-2.1-0.2-5.5-0.4-7.7C237.4,401.4,237.3,401.1,236.2,401.1z"/>
	<path class="st3" d="M187.8,432.3c-1.3-1-2.4-2.2-3.3-3.5c-2.3-3.3-3.3-7.4-3-11.4c-6.2,2.4-12.1,4.7-15.8,6.2l-2.3,0.9v3.5
		c0,1.9,0.2,5.8,0.4,8.7l0,0l0.4,5.1l10.5-4.1C178.5,436.1,183.5,434.1,187.8,432.3z"/>
	<path class="st3" d="M93.9,461.1l-8.2-0.3c-7-0.3-9.8-0.7-19.4-2.9c-6.2-1.4-13.4-3.4-16-4.4s-9.8-3.6-16-5.8
		c-6.2-2.2-12.3-4.6-13.6-5.4c-1.7-1-2.4-1.2-2.4-0.6c0,0.4,0.7,5.1,1.6,10.4l1.6,9.7l3.1,1.5c3.7,1.9,20.1,7.3,27.8,9.2
		c11.4,2.8,24.7,4.9,36.5,5.6v0c7,0.4,7,0.4,7-0.6c0-0.5-0.4-4.5-0.9-8.7L93.9,461.1z"/>
	<path class="st3" d="M528.3,433.4c-5.4,3.3-8,4.4-18.1,7.7c-8.1,2.7-12.6,3.9-14.5,3.9h-2.8L474,461.6
		c-10.4,9.1-19.1,16.7-19.2,16.8c-0.4,0.3,10.2-0.3,17.7-1.1c12.8-1.3,29.7-5.1,43.8-9.9c9.6-3.3,13.6-5.1,13.9-6.3
		c0.6-2.2,4.9-31,4.7-31.2C534.8,429.7,531.8,431.3,528.3,433.4z"/>
	<path class="st3" d="M458,423.7c-0.1-0.1-5.8-0.9-12.6-1.9c-13.8-2-23.2-3.8-30.8-5.9c-4.2-1.2-9.7-3-14.2-4.6l0.2,1l0.6,3.5
		l4.1,1.1l1.1,0.3l-1.1,0.5l-3.4,1.6l0.2,3.9l0,1.1l-0.8-0.7l-2.7-2.5l-3.9,1.3l-1.1,0.3l0.5-1l1.7-3.1l-2.6-3.1l-0.7-0.9l1.2,0.2
		l3.7,0.6l2.4-3.2l0.6-0.8c-2.9-1-5.4-2-6.9-2.7l-3.2-1.5l-0.2,1.2c-0.3,1.8-2.3,43.5-2.3,49.2v4.8l5.8,2.4
		c17.1,7.2,32.1,11.3,47.3,12.9c3.6,0.4,11.8,0.4,11.8,0c0-0.2,1.3-12.4,2.8-27.1S458.1,423.8,458,423.7z M406.1,442
		c1.6,0.8,3.7,0.9,5.6,0.3c-2.3-3.9-4.6-7.7-6.9-11.6c-1,0.7-2,1.3-3,2c-0.6-1.1-1.3-2.1-2-3.2c2.3-1.5,4.7-2.9,7-4.4
		c1.4,0.6,2.8,1.3,4.2,1.9c-1.4,0.8-2.7,1.5-4.1,2.3c2.5,3.9,4.9,7.7,7.4,11.6c1.2-0.9,2.1-2.1,2.5-3.4c0.7-1.7,0.8-3.5,0.7-5.2
		c-0.2-2.2-1.2-4.2-2.4-6c-0.8-1.1-1.6-2.1-2.5-3.1c2.2,1.2,4,2.9,5.4,4.8c1.3,1.9,2.2,4.2,2.2,6.7c0,1.6-0.6,3.2-1.4,4.7
		c-0.8,1.4-1.9,2.7-3.2,3.7c0.8,1.2,1.5,2.3,2.2,3.5c-0.3,0.5-0.7,1-1.2,1.3c-0.5,0.3-1,0.3-1.5,0.4c-0.7-1.2-1.4-2.4-2.2-3.6
		c-1.6,0.7-3.3,0.9-4.9,0.8c-2-0.2-3.8-1.1-5.1-2.4c-0.7-0.7-1.3-1.5-1.7-2.4c-0.2,0.1-0.3,0.2-0.5,0.3c0,0.3-0.1,0.5-0.1,0.8
		c-0.3,0-0.6,0-0.8,0.1c-0.8,0.3-1.5,0.9-2.2,1.5c-0.9,0.7-1.7,1.5-2.7,1.9c-0.6,0.2-1.4,0-1.5-0.6c-0.2-0.6,0.2-1.2,0.7-1.6
		c1.3-1.1,3-1.4,4.4-2.5c0.4-0.3,0.7-0.6,0.9-1c0.2,0.1,0.5,0.1,0.7,0.2c0.3-0.2,0.6-0.4,0.8-0.5c0.2,0,0.5,0.1,0.7,0.1
		c0.3-0.2,0.6-0.4,0.9-0.6c0.2,0.1,0.3,0.3,0.4,0.5C403.9,440.4,404.8,441.4,406.1,442z"/>
	<path class="st3" d="M93.6,439.4L93.6,439.4c0.4,1-0.4,1.1,17-1.5c13.2-2,32.6-7.1,43.9-11.7l6.6-2.7l0-2.6c0-1.4-0.2-5.1-0.4-8.1
		l-0.4-5.5L157,409c-4.6,2.1-16,5.9-23.9,7.9c-7.3,1.9-15.8,3.4-30.8,5.5c-5.7,0.8-10.5,1.5-10.6,1.7
		C91.4,424.3,93.1,438.2,93.6,439.4z"/>
	<path class="st3" d="M245.5,408.2l-5.8,1.3v9.5c0,5.2,0.2,11,0.3,12.9h0l0.3,3.4l3.3-0.7c20.1-4.2,40.4-4.2,65.7,0.1l2.1,0.4v-26.2
		l-1.8-0.3C290.5,405.2,259.7,405,245.5,408.2z"/>
	<polygon class="st3" points="397.9,416.2 397.6,416.1 394.7,415.6 396.8,418.1 397,418.3 396.8,418.6 395.5,420.9 398.7,419.9 
		398.9,419.8 399.2,420 401.3,421.9 401.1,418.9 401.1,418.6 401.3,418.4 403.9,417.3 400.7,416.4 400.4,416.3 400.4,416 
		399.9,413.4 399.9,413.4 398.1,415.9 	"/>
	<path class="st3" d="M381.8,459.7L381.8,459.7c1.4,0.6,2.8,1.2,3.1,1.2c0.4,0,0.8-2.6,1-7.8c0.2-4.3,0.8-14.8,1.2-23.4
		c0.4-8.6,0.8-17.5,0.8-19.7c0-3.7-0.1-4.1-1.3-4.5c-0.7-0.2-5.3-2.4-10.2-4.9c-4.9-2.5-9-4.4-9.2-4.2c-0.3,0.3-2.5,56.7-2.2,56.9
		c0.1,0.1,3.3,1.3,7.1,2.7C376.1,457.4,380.4,459.1,381.8,459.7z"/>
	<path class="st4" d="M207.6,426.6c-2.5,0.9-5,1.8-7.4,2.7v0.6c0,0,0,0,0,0c0,0.3-0.2,0.5-0.5,0.5h-1.9c0,0,0,0,0,0
		c-0.1,0-0.2,0-0.2-0.1c-0.3,0.1-0.7,0.3-1,0.4c2.2,0.4,4.5,0.2,6.5-0.6c2-0.8,3.7-2.1,5-3.7C208,426.4,207.8,426.5,207.6,426.6
		l0.1,0.1L207.6,426.6z"/>
	<path class="st4" d="M232.4,419.2c-3.7,0.7-10.1,2.4-17,4.7c-0.5,1.7-1.2,3.3-2.2,4.7c-3.1,4.7-8.6,7.6-14.2,7.7
		c-3.3,0-6.6-0.9-9.4-2.7c-5.3,2.2-11.3,4.6-15.3,6.2l-9.8,3.9l0.2,8.5c0.1,4.7,0.3,8.7,0.5,8.9c0.1,0.2,1.2,0,2.3-0.5
		c1.1-0.5,6.4-2.5,11.6-4.5c5.2-2,13.8-5.3,19.1-7.4c11.4-4.5,29.1-10.5,35.5-11.9l4.6-1V427c0-4.8-0.2-8.7-0.4-8.7
		C237.7,418.3,235.2,418.7,232.4,419.2z"/>
	<path class="st4" d="M363.4,449.7c0.3-6.6,1.8-49.3,1.8-52v-2.9l-6.3-3c-6.5-3.1-17.2-7.4-17.6-7c-0.2,0.2-2,53.1-2,57.6
		c0,0.4,1.9,1.4,4.2,2.2c2.3,0.8,7.7,3,11.9,4.8l7.8,3.3L363.4,449.7z M354.7,427.1L354.7,427.1c-0.3,0.2-0.7,0.4-1.2,0.6h0l0,0
		c-0.3-0.1-0.6-0.2-0.9-0.2c-0.3,0.1-0.6,0.2-0.9,0.2c-0.5-0.2-0.9-0.5-1.2-0.6c0.1-0.1,0.2-0.1,0.3-0.2c-0.1,0-0.3-0.1-0.4-0.1
		c-0.1,0-0.2-0.1-0.4-0.1c-0.3-0.1-0.5-0.2-0.8-0.3c-0.3-0.1-0.6-0.3-0.9-0.4c-1.1-0.1-1.7-0.2-1.9-0.5c-0.1-0.1-0.2-0.4-0.3-0.8
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c-0.7-0.6-1.4-1.2-1.9-1.9c-0.1,0-0.3,0-0.4-0.1c-0.2-0.1-0.3-0.3-0.4-0.5c0,0,0,0,0,0
		c-0.2-0.5-0.4-0.9-0.6-1.2c0,0,0,0,0,0c-0.2-0.3-0.2-0.7-0.1-1c0,0,0,0,0,0c-0.3-0.8-0.5-1.7-0.6-2.7c0.4-0.4,0.8-0.9,1.1-1.3
		c0-0.4,0.1-0.8,0.1-1.1c0,0,0,0,0,0c0,0,0,0,0,0c0.3-2.4,0.9-4.3,1.8-5.5c0.7-0.2,1.2-0.3,1.5-0.3c0.9-1.5,2-2.6,3.4-3.2
		c0.2-0.1,0.4-0.2,0.6-0.2l0-0.1l0.6-0.1l0,0c0.4-0.1,0.7-0.2,1.1-0.2l0,0h0.6l0,0c0.3,0,0.6,0.1,1,0.1l0,0l0.6,0.1l0,0.1
		c0.2,0.1,0.4,0.2,0.5,0.3c1.3,0.6,2.4,1.7,3.4,3.2c0.2,0.1,0.7,0.2,1.5,0.3c1,1.5,1.7,3.7,2,6.7c0.3,0.4,0.7,0.8,1.1,1.3
		c-0.1,1-0.3,1.8-0.6,2.7c0,0,0,0,0,0c0.2,0.3,0.2,0.7-0.1,1c0,0,0,0,0,0c-0.2,0.3-0.4,0.6-0.6,1.2c0,0,0,0,0,0
		c-0.1,0.2-0.2,0.4-0.4,0.5c-0.1,0-0.3,0-0.4,0.1c-0.6,0.8-1.4,1.6-2.3,2.2c-0.1,0.3-0.2,0.6-0.3,0.8c-0.3,0.3-0.7,0.4-1.6,0.4
		c-0.3,0.1-0.5,0.3-0.8,0.4c-0.3,0.1-0.5,0.2-0.8,0.3c-0.1,0-0.2,0.1-0.4,0.1c-0.1,0-0.3,0.1-0.4,0.1
		C354.5,427,354.6,427.1,354.7,427.1z"/>
	<path class="st5" d="M308.4,405.4l2.1,0.4v-26.2l-1.8-0.3c-19.3-3.2-50.1-3.4-64.3-0.2l-5.8,1.3v9.5c0,5.2,0.2,11,0.3,12.9v0
		l0.3,3.4l3.3-0.7C262.8,401.1,283.1,401.1,308.4,405.4z"/>
	<path class="st5" d="M156.3,427.6c-2.6,1.1-10.8,3.8-18.2,6c-12.8,3.7-26.6,6.5-40.8,8.1c-2.5,0.3-3.2,0.6-3.2,1.3
		c0,1.1,0.9,10,1.4,13.6v0l0.3,2.4l4.6,0c12.1,0,41.1-7.4,57.9-14.7l3.9-1.7l-0.2-6.4c-0.1-3.5-0.4-7.4-0.6-8.5l-0.4-2.1
		L156.3,427.6z"/>
	<path class="st6" d="M162.7,453.9c-0.1-4.8-0.3-8.9-0.4-9c-0.1-0.1-2.4,0.6-4.9,1.7c-16.5,7.1-44.5,14.1-56.4,14.1
		c-3.5,0-5.2,0.2-5.2,0.6c0,1.2,1.8,15.5,2,16.3c0.5,1.7,22.7-0.9,35.2-4.2c8.6-2.2,14.7-4.4,23.5-8.2l6.3-2.7L162.7,453.9z"/>
	<polygon class="st5" points="31.9,409.5 31.9,409.5 31.9,409.5 31.9,409.5 	"/>
	<path class="st5" d="M28.1,405.3C28.1,405.3,28.1,405.3,28.1,405.3C28.1,405.3,28.1,405.3,28.1,405.3L28.1,405.3L28.1,405.3z"/>
	<path class="st5" d="M32.9,413.2C32.9,413.2,32.9,413.2,32.9,413.2C32.9,413.2,32.9,413.2,32.9,413.2
		C32.9,413.2,32.9,413.2,32.9,413.2C32.9,413.2,32.9,413.2,32.9,413.2z"/>
	<polygon class="st5" points="19.4,414.7 19.4,414.7 19.4,414.7 	"/>
	<polygon class="st5" points="19.4,414 19.4,414 19.4,414 	"/>
	<polygon class="st5" points="20.9,406.1 20.9,406.1 20.9,406.1 	"/>
	<polygon class="st5" points="23.7,404.5 23.7,404.5 23.7,404.5 23.7,404.5 	"/>
	<polygon class="st5" points="20,404.7 20,404.7 20,404.7 	"/>
	<path class="st5" d="M540.6,394.7c-0.1-0.1-2,0.8-4.1,2.1c-6.1,3.6-25,13.1-33.4,16.7c-12.9,5.6-23,8.6-34.4,10.4l-2.7,0.4
		l13.7,9.5c12,8.3,13.9,9.5,15.9,9.5c3.2,0,22.7-6.4,27.8-9.2c7.6-4.1,12.3-7.4,12.6-8.6C536.6,422.6,540.8,394.9,540.6,394.7z"/>
	<path class="st5" d="M23,420.3c20,9.8,36,16.2,44.9,18c4.7,1,8.3,1.3,15.1,1.3l8.9,0.1l-0.3-1.6c-0.2-0.9-0.6-3.9-0.9-6.7
		c-1-8.2-0.5-7.5-5.4-7.6c-5-0.1-14.5-2.1-22.4-4.8c-12.2-4.2-34.4-14.5-47-21.8c-2.4-1.4-4.5-2.4-4.7-2.3
		c-0.4,0.4,2.5,18.5,3.1,20.1C14.6,415.9,17.3,417.6,23,420.3z M24.1,403.1c0.1,0,0.2,0.1,0.3,0.1c0,0,0.1,0,0.2,0
		c0,0,0-0.1,0.1-0.1c0.1-0.1,0.1-0.2,0.2-0.3c0.1-0.1,0.1-0.2,0.2-0.4c0.1,0.2,0.1,0.3,0.2,0.5c0,0.1,0.1,0.2,0.1,0.3
		c0,0,0,0.1,0.1,0.2c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.2,0.1,0.3,0.2c0.2,0.1,0.3,0.2,0.5,0.2c-0.1,0.1-0.2,0.1-0.4,0.2
		c-0.1,0-0.2,0.1-0.2,0.1c0,0-0.1,0-0.1,0.1c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0.1,0.4c0,0.2,0.1,0.3,0.1,0.5c-0.1-0.1-0.3-0.3-0.4-0.4
		c-0.1-0.1-0.2-0.2-0.3-0.3c0,0-0.1-0.1-0.1-0.1c0,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.3,0.1c-0.1,0-0.3,0.1-0.4,0.1
		c0-0.1,0.1-0.3,0.1-0.4c0-0.1,0-0.2,0.1-0.3c0,0,0-0.1,0-0.1c-0.2-0.3-0.5-0.6-0.7-0.9C23.8,403,24,403,24.1,403.1z M17.2,407.5
		C17.2,407.5,17.2,407.6,17.2,407.5C17.2,407.6,17.2,407.5,17.2,407.5C17.2,407.5,17.2,407.5,17.2,407.5
		C17.3,407.5,17.3,407.5,17.2,407.5C17.3,407.5,17.3,407.5,17.2,407.5c0.1,0,0.1,0,0.1,0c-0.1-0.1-0.1-0.3-0.1-0.4
		c0-0.1,0-0.2,0-0.3c0-0.1,0-0.2,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0-0.1,0-0.3,0-0.4c0-0.1,0-0.3,0-0.4c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0.2,0,0.4,0,0.6c0-0.2,0-0.5,0-0.7
		c0-0.1,0-0.3,0-0.4c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0
		c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0.2,0,0.4,0,0.6c0,0.2,0,0.4,0.1,0.6c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0-0.1c0-0.3,0-0.6,0.1-1
		c0-0.1,0-0.2,0-0.3c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0.1-0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0.3-0.1,0.7-0.1,1c0,0.1,0,0.3,0,0.4c0.1,0,0.1-0.1,0.1-0.1l0,0
		c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0.1-0.2c0-0.1,0.1-0.3,0.1-0.4c0-0.2,0.1-0.3,0.1-0.5c0-0.1,0-0.2,0-0.2c0-0.1,0-0.1,0-0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0h0l0,0
		c-0.1,0.6-0.2,1.1-0.3,1.7c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0.1,0,0.1,0,0.2c0,0.1,0,0.1,0.1,0.2l0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0h0c0,0,0,0,0,0c0-0.4,0.1-0.8,0.1-1.1c0-0.2,0.1-0.3,0.1-0.5c0-0.1,0-0.2,0.1-0.3c0-0.1,0-0.2,0.1-0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0.4-0.2,0.8-0.3,1.2c0,0,0-0.1,0-0.1c0.1-0.2,0.1-0.3,0.2-0.5c0.1-0.3,0.3-0.7,0.4-1c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0.1,0,0.1,0,0.1,0.1c0,0,0,0,0,0l0,0
		l0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.3-0.3,0.5-0.4,0.8c-0.1,0.1-0.1,0.3-0.2,0.4c0,0.1-0.1,0.2-0.1,0.3c0,0,0-0.1,0-0.1l0,0
		c0.1-0.3,0.3-0.6,0.4-0.9c0.1-0.1,0.1-0.3,0.2-0.4c0-0.1,0.1-0.1,0.1-0.2c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0.1,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c0,0.1-0.1,0.1-0.1,0.2c-0.1,0.1-0.1,0.2-0.2,0.4c-0.1,0.1-0.1,0.2-0.2,0.4c0,0.1-0.1,0.2-0.1,0.4c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.2,0.1-0.3,0.2-0.5
		c0.1-0.1,0.2-0.3,0.3-0.4c0.1-0.1,0.2-0.3,0.3-0.4c0.1-0.1,0.1-0.1,0.2-0.2c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0v0c0.1,0,0.1,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.2,0.2-0.3,0.4-0.5,0.5
		c-0.1,0.2-0.4,0.4-0.4,0.6l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0-0.1,0-0.2,0.1-0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.2-0.3,0.5-0.5,0.7-0.7c0.1-0.1,0.3-0.2,0.4-0.3
		c0.1-0.1,0.1-0.1,0.2-0.2c0,0,0.1-0.1,0.1-0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0v0
		c0.1,0,0.1,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0c-0.2,0.2-0.4,0.3-0.6,0.5c-0.1,0.1-0.2,0.2-0.3,0.2c-0.1,0.1-0.2,0.1-0.2,0.2
		c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0.1,0,0.2-0.1,0.2-0.1c0.2-0.1,0.3-0.2,0.4-0.3c0.3-0.2,0.6-0.4,0.9-0.5c0,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0l0,0c0.1,0,0.1,0.1,0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c-0.1,0-0.2,0.1-0.2,0.1c-0.2,0.1-0.3,0.2-0.5,0.3
		c-0.1,0.1-0.3,0.2-0.4,0.3c-0.1,0.1-0.3,0.2-0.4,0.3c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0.1,0,0.2-0.1,0.3-0.1v0
		c0.3-0.1,0.5-0.2,0.8-0.3c0.1-0.1,0.3-0.1,0.4-0.2c0.1,0,0.1-0.1,0.2-0.1c0.1,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0h0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.2,0.1-0.2,0.1c-0.2,0.1-0.3,0.1-0.5,0.2c-0.2,0.1-0.3,0.1-0.5,0.2
		c-0.1,0-0.2,0.1-0.3,0.1c-0.1,0-0.2,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c0,0,0,0.1,0,0.1c0.3,0,2-0.5,2-0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.2,0.1c-0.1,0-0.2,0.1-0.3,0.1
		c-0.2,0.1-0.4,0.1-0.5,0.2c-0.4,0.1-0.7,0.2-1.1,0.3c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0l0,0c0.7-0.1,1.3-0.2,2-0.3
		c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0-0.1,0c0.4,0,0.8,0.1,1.3,0.3c0,0,0,0,0,0v0c0.5,0.2,0.9,0.4,1.3,0.7c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0h0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0.7,0.6,1.3,1.2,2,1.8l0,0c0,0,0,0,0,0
		l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0-0.1-0.1c-0.1-0.1-0.2-0.2-0.3-0.3c-0.2-0.2-0.4-0.4-0.5-0.5
		c-0.4-0.4-0.7-0.7-1.1-1.1c-0.1-0.1-0.1-0.1-0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1-0.1,0-0.1c0,0,0,0,0,0c0-0.1,0-0.1,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.2,0.2
		c0.2,0.2,0.3,0.4,0.5,0.5c0.4,0.4,0.7,0.7,1.1,1c0.1,0,0.1,0.1,0.2,0.1c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c-0.1-0.1-0.1-0.2-0.2-0.3c-0.1-0.1-0.2-0.2-0.3-0.3c-0.2-0.2-0.3-0.4-0.5-0.5c-0.2-0.2-0.3-0.4-0.5-0.6c-0.1-0.1-0.2-0.2-0.2-0.3
		c0,0-0.1-0.1-0.1-0.1c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.1,0.1,0.2,0.2c0.1,0.2,0.3,0.3,0.4,0.5
		c0.3,0.3,0.6,0.6,0.8,0.9c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.3,0.3c0.1,0.1,0.1,0.1,0.2,0.1c0,0,0,0,0,0
		c-0.1-0.2-0.2-0.3-0.3-0.5c-0.1-0.2-0.3-0.4-0.4-0.6c-0.1-0.2-0.3-0.4-0.4-0.6c-0.1-0.1-0.1-0.2-0.2-0.3c0,0-0.1-0.1-0.1-0.1
		c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0h0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.2,0.2c0.1,0.1,0.1,0.2,0.2,0.3c0.2,0.2,0.3,0.4,0.5,0.6
		c0.3,0.4,0.6,0.8,0.9,1.2c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1c-0.1-0.1-0.2-0.3-0.2-0.4
		c-0.1-0.2-0.2-0.3-0.3-0.5c-0.2-0.3-0.4-0.6-0.6-0.9c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1v0c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0.1,0.1,0.1,0.1,0.2c0.1,0.1,0.1,0.2,0.2,0.3c0.1,0.2,0.3,0.4,0.4,0.6
		c0.3,0.4,0.5,0.8,0.7,1.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0
		c0,0,0,0,0,0h0c0-0.2-0.2-0.6-0.4-0.8c-0.2-0.3-0.3-0.6-0.5-0.9c0,0,0,0,0,0c0,0,0-0.1,0-0.1v0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0.1,0.1,0.1,0.2,0.2,0.3
		c0.1,0.2,0.2,0.4,0.3,0.6c0.1,0.2,0.2,0.4,0.3,0.6c0.1,0.2,0.2,0.4,0.2,0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.3-0.1-0.4c-0.1-0.2-0.1-0.3-0.2-0.5c-0.1-0.2-0.1-0.3-0.2-0.5
		c0-0.1-0.1-0.2-0.1-0.2c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0,0.1,0.1,0.2,0.1,0.3
		c0.1,0.2,0.2,0.4,0.2,0.6c0.2,0.4,0.3,0.8,0.5,1.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0h0c0,0,0,0.1,0,0.1c0-0.1,0-0.2-0.1-0.3
		c0-0.2-0.1-0.4-0.2-0.5c-0.1-0.4-0.3-0.7-0.4-1.1c0,0,0,0,0,0c0,0,0-0.1,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0.1,0,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.3c0,0.1,0.1,0.2,0.1,0.3c0.1,0.2,0.1,0.4,0.2,0.7
		c0.1,0.3,0.2,0.6,0.3,1c0-0.5-0.2-1-0.3-1.4h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0.1,0.2
		c0,0.1,0,0.2,0.1,0.3c0,0.2,0.1,0.4,0.1,0.6c0.1,0.4,0.2,0.8,0.1,1.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0-0.1,0.1-0.1c0,0,0-0.1,0.1-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1-0.6-0.2-1.3-0.3-1.9c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1,0l0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0.1,0,0.2,0,0.3c0,0.2,0.1,0.4,0.1,0.5
		c0,0.2,0.1,0.3,0.1,0.5c0,0.1,0,0.2,0,0.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0.1,0.2,0.1,0.2c0-0.1,0-0.3,0-0.4c0-0.4-0.1-0.7-0.1-1.1l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0.1,0,0.2,0,0.3
		c0,0.2,0,0.4,0,0.6c0,0.1,0,0.2,0,0.3c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0.1-0.2,0.1-0.4,0.1-0.6c0-0.2,0-0.4,0-0.6c0,0,0,0,0,0c0,0,0-0.1,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3
		c0,0.1,0,0.3,0,0.4c0,0.2,0,0.5,0,0.7c0-0.2,0-0.5,0-0.7c0,0,0,0,0,0c0,0,0-0.1,0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0.1,0,0.3,0,0.4c0,0.1,0,0.2,0,0.4
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0,0.2,0,0.2c0,0.1,0,0.2,0,0.3c0,0.1,0,0.3-0.1,0.4c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0.1,0,0.3,0,0.4c0,0.1-0.1,0.1-0.1,0.2c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2-0.1,0.3
		c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.2-0.1,0.3
		c0,0,0,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.2-0.1,0.2
		c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0s0,0,0,0l0,0l0,0c-0.1,0.1-0.1,0.2-0.2,0.3c0,0.1-0.1,0.2-0.1,0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.2-0.1,0.2c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.1-0.1,0.2c0,0.1-0.1,0.2-0.1,0.3c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1
		c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1c-0.1,0.1-0.1,0.1-0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0.1-0.2,0.1c-0.1,0.1-0.2,0.1-0.3,0.2c-0.1,0-0.2,0.1-0.3,0.1c-0.1,0-0.1,0-0.2,0.1
		c0,0-0.1,0-0.1,0c-0.1,0.1-0.3,0.2-0.4,0.3c-0.1,0.1-0.1,0.1-0.2,0.2c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.3-0.1-0.5-0.2c-0.2-0.1-0.3-0.2-0.4-0.3c0,0,0,0,0,0c-0.2,0-0.3,0-0.5,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0c0,0.1-0.1,0.1-0.1,0.1c0,0-0.1,0-0.2,0c0,0-0.1,0.1-0.1,0.1l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.3,0c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c-0.1,0-0.2,0-0.3-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1c-0.1-0.1-0.2-0.1-0.3-0.2c0,0-0.1,0-0.1,0c-0.2,0-0.3,0-0.5-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2-0.1-0.3-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c-0.1,0-0.2-0.1-0.3-0.1h0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0-0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2-0.1-0.2-0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.1-0.2c-0.1,0-0.1,0-0.2-0.1l0,0c0,0,0,0,0,0l0,0l0,0c-0.1-0.1-0.2-0.2-0.1-0.2c-0.1,0-0.1,0-0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.2-0.1-0.3-0.3-0.5-0.4c-0.1,0-0.3,0-0.4,0c-0.1,0-0.3-0.1-0.5-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.2-0.4-0.4-0.7-0.6-1c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.1-0.1-0.2-0.2c-0.1-0.1-0.2-0.3-0.3-0.4
		c-0.1-0.1-0.2-0.3-0.3-0.4c-0.1-0.1-0.1-0.1-0.2-0.2c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1-0.2,0-0.5,0-0.6c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1
		c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.3-0.1-0.4c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l-0.1-0.3
		c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.1-0.3
		c-0.1-0.1-0.1-0.3-0.2-0.4l0,0l0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.2-0.1-0.2
		c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0v0v0h0c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0-0.1,0-0.1-0.1-0.2
		c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1-0.1-0.2-0.1-0.2c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0-0.1-0.1-0.2-0.1-0.3C17.2,407.9,17.2,407.7,17.2,407.5
		C17.2,407.6,17.2,407.6,17.2,407.5C17.2,407.6,17.2,407.6,17.2,407.5C17.2,407.6,17.2,407.5,17.2,407.5z"/>
	<path class="st5" d="M17.5,406.9c0,0.1,0.1,0.2,0.2,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.1-0.4
		C17.5,406.8,17.4,406.8,17.5,406.9z"/>
	<path class="st5" d="M20.7,406.3C20.7,406.3,20.7,406.3,20.7,406.3C20.7,406.3,20.7,406.3,20.7,406.3L20.7,406.3z"/>
	<polygon class="st5" points="26.4,405.4 26.4,405.4 26.4,405.4 26.4,405.4 	"/>
	<polygon class="st5" points="21.7,405.6 21.7,405.6 21.7,405.6 	"/>
	<polygon class="st5" points="28.4,407.2 28.4,407.2 28.4,407.2 28.4,407.2 	"/>
	<path class="st5" d="M23.2,405.2c-0.1,0-0.2,0-0.3,0.1c-0.2,0-0.4,0.1-0.6,0.1c-0.1,0-0.2,0-0.3,0.1c0,0,0,0-0.1,0
		c-0.1,0-0.2,0.1-0.3,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1
		c-0.1,0-0.1,0.1-0.2,0.1c-0.1,0.1-0.2,0.1-0.3,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1
		c-0.1,0.1-0.2,0.1-0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.2-0.2,0.3-0.4,0.4c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0.1,0,0.1
		c0,0,0,0.1,0,0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.2-0.2,0.2c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0.1-0.1,0.1-0.1,0.2c0,0.1-0.1,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0,0,0.1-0.1,0.1-0.1c0.1-0.2,0.1-0.3,0.2-0.5
		c0.1-0.3,0.3-0.6,0.6-0.9c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.5-0.5,1.2-0.8,2-0.8c0.6-0.1,1.3,0,2,0.3
		c0.9,0.3,1.7,0.8,2.4,1.5c0.6,0.6,1.2,1.2,1.6,1.9c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0.1,0.1,0.1,0.2,0.2,0.3
		c0.1,0.2,0.2,0.4,0.3,0.7c0.1,0.3,0.2,0.6,0.3,0.9c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0-0.1,0-0.1c0-0.1-0.1-0.1-0.1-0.2l0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.2-0.1-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.3-0.2-0.4
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.2-0.2-0.3-0.4-0.3-0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.2-0.4
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.2-0.1-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.3-0.3-0.4
		c-0.1-0.1-0.1-0.2-0.2-0.2c0,0-0.1-0.1-0.1-0.1c-0.2-0.3-0.5-0.5-0.7-0.7c-0.1-0.1-0.3-0.2-0.4-0.3c-0.1-0.1-0.2-0.2-0.3-0.3
		c-0.6-0.5-1.3-0.9-2-1.1v0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1c-0.1,0-0.2-0.1-0.3-0.1c-0.2-0.1-0.4-0.1-0.6-0.1
		C23.7,405.2,23.4,405.2,23.2,405.2z"/>
	<path class="st5" d="M32,409.5C32,409.5,32,409.5,32,409.5C32,409.5,32,409.5,32,409.5L32,409.5z"/>
	<path class="st5" d="M32.6,412.4C32.6,412.4,32.6,412.4,32.6,412.4C32.6,412.4,32.6,412.4,32.6,412.4L32.6,412.4
		C32.6,412.5,32.5,412.5,32.6,412.4C32.5,412.5,32.5,412.5,32.6,412.4C32.5,412.5,32.5,412.5,32.6,412.4
		C32.5,412.5,32.5,412.5,32.6,412.4C32.5,412.5,32.5,412.5,32.6,412.4C32.5,412.5,32.5,412.5,32.6,412.4c0,0,0.1,0,0.1-0.1
		c0-0.1,0-0.1,0-0.2C32.7,412.2,32.6,412.4,32.6,412.4C32.6,412.4,32.6,412.4,32.6,412.4z"/>
	<polygon class="st5" points="29.9,410.4 29.9,410.4 29.9,410.4 	"/>
	<path class="st6" d="M67.4,456.3c5.8,1.3,11.5,2.4,12.6,2.5c1.1,0.1,4.7,0.3,7.9,0.3l6,0.1l-0.3-2.1c-0.1-1.2-0.6-5.1-0.9-8.7
		l-0.7-6.5l-9.5-0.3c-12-0.4-18.7-1.8-29.2-5.8c-10.5-4.1-23.3-9.7-31.6-14c-3.7-1.9-6.9-3.5-7-3.5c-0.1,0,0.5,4.4,1.4,9.8
		c0.9,5.4,1.6,10,1.6,10.2c0,1,7.9,4.3,23.1,9.8C53.6,452.8,59,454.4,67.4,456.3z"/>
	<path class="st7" d="M458.9,448.9c-1.1,11.1-2.2,21.2-2.4,22.4h0l-0.3,2.3l2.1-1.8c9.5-8.1,30.7-26.8,30.6-27.1
		c-0.2-0.7-25.2-17.9-26.4-18.1c-0.9-0.2-1.2,0-1.4,1C461,428.2,460,437.8,458.9,448.9z"/>
	<path class="st7" d="M314.2,377.7c-0.1,0.1-0.3,11.3-0.5,24.8s-0.3,26.4-0.4,28.7l-0.2,4.1l6,1.5c3.3,0.8,8.7,2.4,11.8,3.4v0
		c3.2,1,6,1.9,6.2,1.9c0.2,0,0.4-0.7,0.4-1.5c0-0.9,0.4-13.9,0.8-29.1c0.5-15.1,0.7-27.6,0.6-27.8
		C338.2,382.9,314.8,377.1,314.2,377.7z"/>
	<path class="st2" d="M402.7,438.7c-0.3,0.2-0.6,0.4-0.9,0.6c-0.2,0-0.5,0-0.7-0.1c-0.3,0.2-0.6,0.4-0.8,0.5
		c-0.2-0.1-0.5-0.1-0.7-0.2c-0.2,0.4-0.5,0.7-0.9,1c-1.4,1-3.1,1.3-4.4,2.5c-0.5,0.4-0.9,1-0.7,1.6c0.2,0.6,0.9,0.8,1.5,0.6
		c1-0.4,1.9-1.2,2.7-1.9c0.7-0.6,1.4-1.2,2.2-1.5c0.3-0.1,0.6-0.1,0.8-0.1c0-0.3,0.1-0.5,0.1-0.8c0.2-0.1,0.3-0.2,0.5-0.3
		c0.5,0.9,1.1,1.7,1.7,2.4c1.3,1.3,3.1,2.2,5.1,2.4c1.6,0.2,3.3-0.1,4.9-0.8c0.7,1.2,1.4,2.4,2.2,3.6c0.5,0,1-0.1,1.5-0.4
		c0.6-0.3,0.9-0.8,1.2-1.3c-0.8-1.2-1.5-2.3-2.2-3.5c1.3-1,2.4-2.3,3.2-3.7c0.8-1.5,1.4-3.1,1.4-4.7c0-2.5-0.9-4.7-2.2-6.7
		c-1.4-2-3.2-3.7-5.4-4.8c0.9,1,1.7,2.1,2.5,3.1c1.2,1.7,2.3,3.7,2.4,6c0.1,1.7-0.1,3.5-0.7,5.2c-0.5,1.3-1.4,2.5-2.5,3.4
		c-2.5-3.8-4.9-7.7-7.4-11.6c1.4-0.8,2.7-1.5,4.1-2.3c-1.4-0.6-2.8-1.3-4.2-1.9c-2.3,1.5-4.7,2.9-7,4.4c0.7,1.1,1.3,2.1,2,3.2
		c1-0.7,2-1.3,3-2c2.3,3.9,4.6,7.7,6.9,11.6c-1.9,0.6-4,0.5-5.6-0.3c-1.3-0.6-2.2-1.6-3-2.7C403,439.1,402.9,438.8,402.7,438.7z"/>
	<path class="st2" d="M397.4,415.2l-3.7-0.6l-1.2-0.2l0.7,0.9l2.6,3.1l-1.7,3.1l-0.5,1l1.1-0.3l3.9-1.3l2.7,2.5l0.8,0.7l0-1.1
		l-0.2-3.9l3.4-1.6l1.1-0.5l-1.1-0.3l-4.1-1.1l-0.6-3.5l-0.2-1l0-0.1l0,0.1l-0.6,0.8L397.4,415.2z M399.9,413.4l0.4,2.7l0,0.3
		l0.3,0.1l3.2,0.9l-2.6,1.2l-0.3,0.1l0,0.3l0.2,3.1l-2.1-1.9l-0.2-0.2l-0.2,0.1l-3.2,1l1.3-2.4l0.2-0.3l-0.2-0.2l-2.1-2.4l2.9,0.5
		l0.3,0l0.2-0.2L399.9,413.4L399.9,413.4z"/>
	<polygon class="st8" points="29.2,414.9 29.2,414.9 29.2,414.9 29.2,414.9 	"/>
	<polygon class="st8" points="29.5,411.3 29.5,411.3 29.5,411.3 	"/>
	<polygon class="st8" points="28,417.1 28,417.1 28,417.1 	"/>
	<path class="st8" d="M25.6,416.7c0-0.1,0-0.1,0-0.2c0-0.1,0-0.1,0-0.2c0-0.1,0-0.1,0-0.2c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1
		h0v0c0,0,0,0,0,0h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0-0.1,0c-0.1,0-0.1-0.1-0.2-0.1c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0.1,0,0.3,0,0.4c0,0.1,0,0.2,0,0.3
		C25.4,416.6,25.5,416.6,25.6,416.7z"/>
	<path class="st8" d="M26.1,415.2C26.1,415.2,26.1,415.2,26.1,415.2C26.1,415.2,26.1,415.2,26.1,415.2
		C26.1,415.2,26.1,415.2,26.1,415.2z"/>
	<path class="st8" d="M24.4,415.5C24.4,415.5,24.4,415.5,24.4,415.5C24.4,415.5,24.4,415.5,24.4,415.5
		C24.4,415.5,24.4,415.5,24.4,415.5C24.4,415.5,24.4,415.5,24.4,415.5L24.4,415.5C24.4,415.5,24.4,415.5,24.4,415.5L24.4,415.5
		C24.4,415.5,24.4,415.5,24.4,415.5C24.4,415.5,24.4,415.5,24.4,415.5C24.4,415.5,24.4,415.5,24.4,415.5
		C24.4,415.5,24.4,415.5,24.4,415.5C24.4,415.5,24.4,415.5,24.4,415.5c0,0.1,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1
		c0,0.1,0,0.1,0,0.2c0,0.1,0,0.1,0,0.2c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0l0-0.3c0-0.2,0-0.4,0-0.5
		c0,0,0,0-0.1,0C24.6,415.5,24.5,415.5,24.4,415.5z"/>
	<polygon class="st8" points="28.6,415.5 28.6,415.5 28.6,415.5 	"/>
	<polygon class="st8" points="25.6,415.3 25.6,415.3 25.6,415.3 	"/>
	<polygon class="st8" points="22.1,415 22.1,415 22.1,415 	"/>
	<path class="st8" d="M27.3,408.9c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0-0.1,0-0.2-0.2-0.2c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0
		c-0.2,0.1-0.3,0.3-0.3,0.5c0,0.2,0,0.5,0.2,0.8c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0
		C27,409,27.2,409,27.3,408.9z"/>
	<polygon class="st8" points="22.2,414.5 22.2,414.5 22.2,414.5 	"/>
	<polygon class="st8" points="21.8,413.6 21.8,413.6 21.8,413.6 	"/>
	<path class="st8" d="M28.9,408.9c-0.1-0.1-0.1-0.2-0.2-0.3c-0.1-0.2-0.3-0.4-0.5-0.6c-0.3-0.4-0.7-0.8-1.1-1.1
		c-0.7-0.5-1.4-0.9-2.1-1.2c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1c-0.1,0-0.2-0.1-0.3-0.1c-0.2-0.1-0.4-0.1-0.6-0.1
		c-0.4,0-0.8,0-1.2,0c-0.6,0.1-1.1,0.4-1.6,0.8c-0.1,0.1-0.2,0.2-0.3,0.3c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1-0.1,0.2c0,0.1-0.1,0.2-0.1,0.3c-0.1,0.2-0.2,0.4-0.2,0.6c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0.1-0.1,0.2-0.2,0.2-0.4c0.1-0.1,0.2-0.3,0.2-0.4c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1-0.1,0.1-0.1,0.2c0,0.1-0.1,0.2-0.1,0.2c0,0.1-0.1,0.2-0.1,0.2c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0.1-0.1,0.2-0.2,0.2-0.3c0-0.1,0.1-0.1,0.1-0.2c0,0,0-0.1,0.1-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.1-0.1,0.2
		c0,0.1-0.1,0.2-0.1,0.2c0,0.1-0.1,0.2-0.1,0.2c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1-0.1,0.2c0,0.1-0.1,0.2-0.1,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0,0.1-0.1,0.2c0,0.1,0,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0.1-0.1,0.3-0.1,0.4c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0.1,0,0.3,0,0.4c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2-0.1,0.3c0,0,0.1,0,0.1,0.1
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0.1,0,0.1,0.1,0.2,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0.1,0.1,0.2,0.2,0.2,0.3c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0.1,0.2c0,0.1,0.1,0.2,0.1,0.3h0l0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0.1,0.2h0c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0.1,0.2
		c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.2,0.3c0,0,0,0,0,0c0,0,0,0,0,0h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0,0.2,0,0.3c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0.1,0,0.2,0,0.3,0c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0,0.1-0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0-0.1,0-0.2-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0l0,0h0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0.1,0.1
		c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0v0h0c0,0,0,0,0,0v0c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0c0-0.1,0.1-0.1,0.1-0.2l0,0h0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.1,0.3c0.1,0,0.2,0.1,0.2,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.2,0.1,0.2,0.1c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		l0,0l0,0h0l0,0c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.3,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0.1,0.1,0.2,0.2,0.3,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0.1,0,0.1,0.1
		c0.1,0.1,0.2,0.2,0.3,0.2c0,0,0.1,0,0.1,0.1c0,0,0,0,0-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.1,0.1-0.1,0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1c0,0,0.1-0.1,0.1-0.1
		c0,0,0-0.1,0-0.1c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0v0l0,0l0,0c0-0.1,0.1-0.1,0.1-0.2
		c0,0,0-0.1,0.1-0.1c0,0,0,0,0-0.1c0-0.1,0.1-0.1,0.2-0.1c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0.1,0
		c0-0.1,0-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0-0.1,0-0.3,0-0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0.1,0,0.1,0c0-0.2-0.1-0.3-0.1-0.5c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2-0.1-0.2
		c0-0.1,0-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.2-0.1-0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.2-0.1-0.3
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0v0l0,0l0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0.1,0,0.1,0.1,0.2c0,0.1,0.1,0.2,0.1,0.3c0.1,0.2,0.1,0.3,0.2,0.4c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.2c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.2-0.1-0.3
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0-0.1,0.1,0,0.1,0c0,0,0,0,0,0c0.1,0.2,0.1,0.4,0.2,0.6c0.1,0.2,0.1,0.3,0.2,0.5c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0-0.2-0.1-0.5-0.2-0.7c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.2-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0-0.1-0.1-0.1c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0
		C29,409,29,409,28.9,408.9z M28.1,409.4c0,0.1,0,0.2,0,0.3c0,0,0,0,0,0c0,0.2-0.1,0.3-0.2,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1-0.1,0.2-0.2,0.2c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0.1,0.1,0.3,0.1,0.4c0,0.1,0,0.2,0.1,0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0.1-0.1,0.2-0.1,0.3c-0.1,0.1-0.1,0.1-0.2,0.2c0,0,0,0-0.1,0.1c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0.1,0.1,0.2,0.1,0.4,0.2
		c0,0,0.1,0,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0
		c0,0.1,0,0.2-0.1,0.2c0,0.1-0.1,0.1-0.1,0.2c-0.1,0.1-0.1,0.3-0.2,0.4c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1
		c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0
		c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.1-0.1
		c-0.1,0-0.1-0.1-0.2-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1
		c0,0,0,0,0.1,0.1c0,0,0,0,0,0.1c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.2c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0-0.1-0.1-0.1-0.1-0.2c-0.1-0.1-0.3-0.1-0.4-0.2
		c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1-0.1c0,0-0.1,0-0.1,0c-0.1-0.1-0.2-0.2-0.2-0.3c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0c-0.1,0-0.2-0.1-0.3,0c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0.1c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0.1,0.2,0.1,0.2c0,0.1,0,0.1,0.1,0.2
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c-0.1,0-0.2,0.1-0.3,0.1c0,0,0,0,0,0
		c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0-0.1,0-0.2,0c-0.1,0-0.1,0-0.2-0.1c0,0,0,0,0,0
		c-0.1,0-0.1,0-0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1c0,0,0,0,0,0
		c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1
		c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0-0.1-0.1-0.1-0.1-0.2c-0.1-0.1-0.1-0.2-0.2-0.3c-0.1-0.2-0.3-0.4-0.3-0.6c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.2-0.1c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0c0.2-0.1,0.4-0.1,0.6-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0,0.2,0,0.3,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.2-0.2-0.3-0.3c0,0-0.1-0.1-0.1-0.1
		c0,0-0.1,0-0.1-0.1c0,0,0,0-0.1-0.1c-0.1-0.1-0.1-0.1-0.1-0.2c0,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0-0.1-0.1,0-0.2,0c-0.1,0-0.2,0-0.3-0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1-0.1
		c-0.1,0-0.1-0.1-0.2-0.2l0,0l0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0.1
		c0,0,0,0.1,0,0.1c0,0,0,0,0.1,0.1c0.1,0.1,0.2,0.1,0.4,0.1c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.1-0.3c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1
		c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.2,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0.1,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0.1
		c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.3,0.3c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0-0.1,0c0,0-0.1,0-0.1-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0,0-0.1-0.1-0.1-0.1
		c0,0,0-0.1-0.1-0.1c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.2,0,0.3,0.1,0.5c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0
		c0.1,0,0.1,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0.1,0.2c0,0,0,0.1,0,0.1c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.4l0,0c0,0,0,0,0-0.1c0-0.1,0,0,0,0c0,0,0,0,0,0.1c0,0,0-0.1,0-0.1
		c0,0,0-0.1,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0-0.1,0.1-0.1,0.2-0.2c0,0,0,0,0.1,0c0.1,0,0.1-0.1,0.2-0.1c0,0,0.1,0,0.1,0
		c0.1,0,0.1,0,0.2,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0.1,0.1,0.1,0.1
		c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.2c0,0,0,0.1,0,0.1c0,0.1,0.1,0.2,0.1,0.3
		C28.1,409.2,28.1,409.2,28.1,409.4C28.1,409.3,28.1,409.3,28.1,409.4C28.1,409.4,28.1,409.4,28.1,409.4
		C28.2,409.3,28.2,409.3,28.1,409.4C28.1,409.4,28.1,409.4,28.1,409.4C28.1,409.4,28.1,409.4,28.1,409.4z"/>
	<path class="st8" d="M24.5,414.8C24.5,414.8,24.5,414.8,24.5,414.8C24.5,414.8,24.5,414.8,24.5,414.8L24.5,414.8z"/>
	<path class="st8" d="M23.5,415L23.5,415C23.5,415,23.5,415,23.5,415C23.5,415,23.5,415,23.5,415z"/>
	<polygon class="st8" points="28.1,409.4 28.1,409.4 28.1,409.4 28.1,409.4 	"/>
	<path class="st8" d="M20.3,407.5C20.3,407.6,20.3,407.6,20.3,407.5L20.3,407.5C20.3,407.6,20.3,407.6,20.3,407.5
		C20.3,407.5,20.3,407.5,20.3,407.5c0-0.1,0.1-0.1,0.1-0.2c0-0.1,0.1-0.2,0.1-0.3c0-0.1,0.1-0.1,0.1-0.2
		C20.4,407.1,20.3,407.4,20.3,407.5C20.2,407.6,20.3,407.6,20.3,407.5z"/>
	<polygon class="st8" points="24.5,414.9 24.5,414.9 24.5,414.9 	"/>
	<polygon class="st8" points="25.4,415.1 25.4,415.1 25.4,415.1 25.4,415.1 	"/>
	<polygon class="st8" points="20.6,408.2 20.6,408.2 20.6,408.2 	"/>
	<polygon class="st8" points="21.5,413 21.5,413 21.5,413 21.5,413 	"/>
	<path class="st8" d="M26.4,409.4C26.4,409.4,26.4,409.4,26.4,409.4c0,0.3-0.1,0.5-0.1,0.7c0,0.1,0,0.3,0,0.4c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0.1,0.3
		c0.1,0.2,0.1,0.4,0.2,0.5c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0.1-0.1,0.1-0.1c0,0,0-0.1,0.1-0.1c0-0.2,0-0.5-0.1-0.7c-0.1-0.2-0.2-0.4-0.2-0.6c0-0.1-0.1-0.2-0.1-0.3c0,0,0-0.1,0-0.1
		C26.5,409.5,26.5,409.5,26.4,409.4C26.5,409.4,26.4,409.4,26.4,409.4z"/>
	<path class="st8" d="M29.6,410.2C29.6,410.3,29.6,410.3,29.6,410.2c0.1,0.2,0.1,0.3,0.2,0.5c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1-0.1-0.2C29.7,410.6,29.7,410.4,29.6,410.2z"/>
	<path class="st5" d="M20.9,410.7L20.9,410.7C20.9,410.7,20.9,410.7,20.9,410.7C20.9,410.7,20.9,410.7,20.9,410.7
		C20.9,410.7,20.9,410.7,20.9,410.7z"/>
	<path class="st5" d="M20.8,410.8c-0.1,0.1-0.3,0.1-0.5,0.1c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2-0.1,0.3-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1-0.1c0,0,0.1-0.1,0.1-0.1c0-0.1,0-0.3,0-0.4C20.8,410.8,20.8,410.8,20.8,410.8z"
		/>
	<path class="st5" d="M20.2,411.6C20.2,411.6,20.2,411.6,20.2,411.6C20.2,411.6,20.2,411.6,20.2,411.6c0,0.1-0.1,0.1-0.1,0.1
		c0.1,0,0.2,0,0.3,0.1c0,0,0.1,0,0.1,0.1c0,0,0.1,0,0.1,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1c0-0.1,0-0.2,0.1-0.3C20.7,411.5,20.4,411.5,20.2,411.6z"/>
	<path class="st5" d="M20.9,411.9C20.9,411.9,20.8,412,20.9,411.9L20.9,411.9C20.8,412,20.8,412,20.9,411.9c-0.1,0.1,0,0.1,0,0.1
		C20.9,412,20.9,412,20.9,411.9C20.9,412,20.9,412,20.9,411.9C20.9,412,20.9,412,20.9,411.9C20.9,412,20.9,412,20.9,411.9
		C20.9,412,20.9,412,20.9,411.9C20.9,412,20.9,412,20.9,411.9C20.9,411.9,20.9,411.9,20.9,411.9z"/>
	<path class="st5" d="M19.7,411.6C19.8,411.6,19.8,411.6,19.7,411.6c0.1,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.2c0-0.1,0-0.2,0-0.4c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0-0.1,0.1-0.1,0.1l0,0
		c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.1
		C19.6,411.6,19.7,411.6,19.7,411.6C19.7,411.6,19.7,411.6,19.7,411.6z"/>
	<path class="st5" d="M19.4,411.6C19.4,411.5,19.4,411.5,19.4,411.6c0-0.2-0.1-0.3-0.1-0.3c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.1-0.1-0.2-0.2c-0.1-0.1-0.1-0.1-0.2-0.2
		c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.2,0.1,0.3,0.2,0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0.1,0.1c0,0,0,0,0.1,0.1c0.1,0,0.1,0.1,0.2,0.1c0,0,0.2,0.1,0.2,0.2c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0C19.3,411.5,19.3,411.5,19.4,411.6C19.3,411.6,19.4,411.6,19.4,411.6z"/>
	<path class="st5" d="M20,411.7C20,411.7,20,411.7,20,411.7C20,411.6,20,411.7,20,411.7C20,411.7,20,411.7,20,411.7z"/>
	<path class="st5" d="M19.1,411.5c-0.1-0.1-0.2-0.1-0.3-0.2c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1-0.1-0.1-0.1-0.2-0.2c0,0.1,0,0.2,0.1,0.2c0,0,0,0.1,0.1,0.1C18.9,411.5,19,411.5,19.1,411.5z"/>
	<path class="st5" d="M17.9,410.9c0,0.1,0.1,0.2,0.2,0.3c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2,0,0.3,0.1c0,0,0,0,0,0
		c0-0.1,0-0.1-0.1-0.2c0,0,0-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0-0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0
		C17.8,410.6,17.8,410.7,17.9,410.9C17.9,410.8,17.9,410.9,17.9,410.9z"/>
	<polygon class="st5" points="18.2,411.3 18.2,411.3 18.2,411.3 18.2,411.3 18.2,411.3 	"/>
	<path class="st5" d="M17.7,410.6C17.7,410.6,17.7,410.5,17.7,410.6C17.7,410.5,17.7,410.6,17.7,410.6
		C17.7,410.5,17.7,410.5,17.7,410.6L17.7,410.6C17.7,410.5,17.7,410.5,17.7,410.6z"/>
	<path class="st5" d="M18.3,412c0.1,0,0.2,0.1,0.3,0.1c0.2,0.1,0.3,0.1,0.5,0.1c0,0,0,0,0,0v0c0,0,0,0,0,0l0,0
		c0.4,0.1,0.8,0.1,1.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.2,0.1,0.4,0.1,0.5,0.2
		c0.2,0.1,0.3,0.2,0.5,0.2c0,0,0-0.1-0.1-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1,0-0.1-0.1-0.2c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c-0.1-0.1-0.3-0.2-0.5-0.2c-0.1,0-0.2-0.1-0.3-0.1
		c-0.2-0.1-0.3-0.1-0.5-0.2c-0.1,0-0.3-0.1-0.4-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0c-0.1,0-0.3,0-0.4-0.1
		c-0.3,0-0.5-0.1-0.8-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0
		C18.1,411.6,18.2,411.7,18.3,412C18.3,411.9,18.3,412,18.3,412z"/>
	<polygon class="st3" points="19.7,413.7 19.7,413.7 19.7,413.7 	"/>
	<path class="st3" d="M19.3,413.6c0.1,0,0.2,0,0.3,0v0l0,0h0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0v0
		c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.2,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0l0,0v0c0.1,0,0.1,0,0.2,0c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0v0c0.1,0,0.2,0.1,0.3,0.1c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1-0.2-0.2-0.4-0.3-0.6c-0.4-0.2-0.8-0.4-1.2-0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.3-0.1c-0.2,0-0.4-0.1-0.6-0.1v0l0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0h0v0
		c-0.2,0-0.3-0.1-0.5-0.1c-0.1,0-0.2-0.1-0.3-0.1c0,0.1,0.1,0.2,0.1,0.3l0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0.1C19.2,413.6,19.2,413.6,19.3,413.6C19.2,413.6,19.3,413.6,19.3,413.6z"/>
	<path class="st6" d="M18.5,412.6c0.1,0.1,0.3,0.2,0.4,0.2c0.1,0,0.2,0,0.2,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.4,0.1,0.8,0.1,1.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.4,0.1,0.8,0.3,1.1,0.5
		c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1c-0.1-0.1-0.3-0.1-0.4-0.2
		c-0.1,0-0.2-0.1-0.3-0.1c-0.1,0-0.1,0-0.2-0.1c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.2-0.1-0.4-0.1-0.6-0.1
		c-0.1,0-0.2,0-0.3-0.1c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0.1c-0.3,0-0.5-0.1-0.8-0.3
		C18.4,412.3,18.4,412.4,18.5,412.6z"/>
	<polygon class="st5" points="24.5,414.9 24.5,414.9 24.5,414.9 24.5,414.9 	"/>
	<polygon class="st5" points="24.9,414.7 24.9,414.7 24.9,414.7 	"/>
	<polygon class="st5" points="25.4,415.1 25.4,415.1 25.4,415.1 25.4,415.1 	"/>
	<path class="st5" d="M26.7,416.2C26.7,416.2,26.7,416.2,26.7,416.2C26.7,416.2,26.7,416.2,26.7,416.2c0,0,0.1,0.1,0.2,0.1
		c0,0,0,0,0.1,0c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.2,0.1,0.3,0.2l-0.1-0.2c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0c0,0-0.1,0-0.1,0
		C26.8,416.2,26.8,416.2,26.7,416.2z"/>
	<path class="st5" d="M22.8,415L22.8,415c0.2,0,0.5,0,0.7,0.1c-0.1-0.1-0.2-0.1-0.3-0.2c0,0-0.1-0.1-0.1-0.1c-0.1,0-0.1,0.1-0.2,0.1
		C22.8,414.9,22.8,415,22.8,415z"/>
	<path class="st5" d="M25.6,415.3C25.6,415.3,25.6,415.3,25.6,415.3c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1-0.1v0c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1l0-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0v0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c-0.1-0.1-0.1-0.2-0.2-0.2c0,0,0,0,0,0c0,0-0.1,0-0.1,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0-0.1,0c0,0,0.1,0,0.1,0c0.1,0,0.3,0.1,0.4,0.2c0.1,0,0.1,0.1,0.2,0.1c0.2,0,0.4,0,0.5,0c0,0,0,0-0.1,0c0,0,0,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0.1c0,0.1,0,0.3,0,0.4
		c0,0.1,0,0.3,0,0.4c0,0,0,0,0,0c0.1,0,0.1,0,0.1,0.1c0,0,0,0,0,0v0c0,0,0.1,0,0.1,0.1c0-0.1,0-0.3,0-0.4c0-0.1,0-0.2,0-0.3
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0.2,0.1,0.4,0.2,0.5,0.3c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.3,0.1
		c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0.1c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0v0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0.1-0.2c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1l0,0
		c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0.1-0.2,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1
		C25.7,415.4,25.6,415.3,25.6,415.3C25.6,415.3,25.6,415.3,25.6,415.3C25.6,415.3,25.6,415.3,25.6,415.3
		C25.6,415.3,25.6,415.3,25.6,415.3z"/>
	<path class="st2" d="M24.4,404c0,0.1,0,0.2-0.1,0.3c0,0.1-0.1,0.3-0.1,0.4c0.1,0,0.3-0.1,0.4-0.1c0.1,0,0.2,0,0.3-0.1
		c0,0,0.1,0,0.1,0c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.2,0.2,0.3,0.3c0.1,0.1,0.3,0.3,0.4,0.4c0-0.2-0.1-0.3-0.1-0.5c0-0.1,0-0.2-0.1-0.4
		c0,0,0-0.1,0-0.1c0,0,0.1-0.1,0.1-0.1c0.1,0,0.2-0.1,0.2-0.1c0.1-0.1,0.2-0.1,0.4-0.2c-0.2-0.1-0.3-0.2-0.5-0.2
		c-0.1-0.1-0.2-0.1-0.3-0.2c0,0-0.1,0-0.1-0.1c0,0-0.1-0.1-0.1-0.2c0-0.1-0.1-0.2-0.1-0.3c-0.1-0.2-0.1-0.3-0.2-0.5
		c-0.1,0.1-0.1,0.2-0.2,0.4c0,0.1-0.1,0.2-0.2,0.3c0,0,0,0.1-0.1,0.1c0,0-0.1,0-0.2,0c-0.1,0-0.2-0.1-0.3-0.1
		c-0.2,0-0.3-0.1-0.5-0.1c0.2,0.3,0.5,0.6,0.7,0.9C24.4,403.9,24.4,404,24.4,404z M24.3,403.5c-0.1-0.1-0.2-0.2-0.3-0.4
		c0.1,0,0.2,0.1,0.4,0.1c0.1,0,0.2,0,0.3,0.1c0,0,0.1,0,0.1,0c0,0,0-0.1,0.1-0.1c0-0.1,0.1-0.1,0.1-0.2c0.1-0.1,0.1-0.2,0.2-0.3
		l0.2,0.4c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0.1c0.1,0,0.2,0.1,0.3,0.1c0.1,0.1,0.3,0.1,0.4,0.2
		c-0.1,0-0.2,0.1-0.3,0.1c-0.1,0-0.1,0.1-0.2,0.1c0,0-0.1,0-0.1,0c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.3c0,0.1,0,0.3,0.1,0.4
		c-0.1-0.1-0.2-0.2-0.3-0.3c-0.1-0.1-0.2-0.1-0.2-0.2c0,0-0.1-0.1-0.1-0.1c0,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.2,0c-0.1,0-0.2,0-0.3,0.1
		c0-0.1,0-0.2,0.1-0.3c0-0.1,0-0.1,0.1-0.2c0,0,0-0.1,0-0.1c0,0-0.1-0.1-0.1-0.1L24.3,403.5z"/>
	<path class="st5" d="M23,417.8c-0.2-0.2-0.4-0.4-0.7-0.6c0,0-0.1,0-0.1,0c0.2,0.2,0.4,0.3,0.6,0.5C22.9,417.7,22.9,417.8,23,417.8z
		"/>
	<path class="st5" d="M25.9,419.7C25.9,419.7,25.9,419.7,25.9,419.7c-0.2-0.1-0.3-0.2-0.4-0.2c-0.1,0-0.2,0-0.2,0
		c0.1,0.1,0.2,0.1,0.3,0.2v0C25.7,419.7,25.8,419.7,25.9,419.7C25.9,419.7,25.9,419.7,25.9,419.7C25.9,419.7,25.9,419.7,25.9,419.7
		C25.9,419.7,25.9,419.7,25.9,419.7C25.9,419.7,25.9,419.7,25.9,419.7z"/>
	<path class="st5" d="M20.3,414.9C20.3,414.9,20.3,414.9,20.3,414.9c-0.2-0.3-0.4-0.5-0.5-0.7c-0.1-0.1-0.1-0.2-0.2-0.3
		c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0c0,0,0,0.1,0.1,0.1
		c0.1,0.1,0.1,0.2,0.2,0.3c0.1,0.1,0.2,0.2,0.2,0.3c0.1,0.2,0.2,0.3,0.3,0.4c0.1,0,0.2,0.1,0.3,0.1C20.4,415,20.4,415,20.3,414.9z"
		/>
	<polygon class="st5" points="26.6,419.6 26.6,419.6 26.6,419.6 26.6,419.6 26.6,419.6 	"/>
	<path class="st5" d="M23.5,417.8c0-0.1,0-0.1-0.1-0.2c-0.1-0.1-0.2-0.1-0.2-0.2c-0.1-0.1-0.2-0.2-0.3-0.3c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0C23,417.4,23.2,417.6,23.5,417.8z"/>
	<path class="st5" d="M20.3,413.9C20.3,413.9,20.2,413.9,20.3,413.9c-0.1,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0.3,0.4,0.5,0.8,0.8,1.1c0,0,0.1,0.1,0.1,0.1c0.1,0,0.1,0,0.2,0
		C20.8,414.7,20.6,414.3,20.3,413.9z"/>
	<polygon class="st5" points="26.6,419.6 26.6,419.6 26.6,419.6 26.6,419.6 	"/>
	<polygon class="st5" points="26.6,419.6 26.6,419.6 26.6,419.6 26.6,419.6 	"/>
	<path class="st5" d="M26.6,419.6C26.6,419.6,26.6,419.6,26.6,419.6L26.6,419.6C26.5,419.6,26.5,419.6,26.6,419.6
		C26.5,419.6,26.5,419.6,26.6,419.6c-0.1,0-0.1-0.1-0.2-0.1c-0.1,0-0.1,0-0.2,0c0.1,0,0.1,0.1,0.1,0.1
		C26.4,419.6,26.4,419.7,26.6,419.6C26.5,419.7,26.5,419.7,26.6,419.6C26.6,419.7,26.6,419.7,26.6,419.6
		C26.6,419.7,26.6,419.7,26.6,419.6C26.6,419.7,26.6,419.7,26.6,419.6C26.6,419.7,26.6,419.7,26.6,419.6
		C26.6,419.7,26.6,419.6,26.6,419.6z"/>
	<polygon class="st2" points="26.6,419.6 26.6,419.6 26.6,419.6 26.6,419.6 	"/>
	<path class="st5" d="M26.9,419.6L26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6L26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6
		C26.9,419.6,26.9,419.6,26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6C26.9,419.6,26.8,419.6,26.9,419.6c-0.1-0.1-0.1-0.1-0.2-0.1
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1C26.8,419.7,26.9,419.7,26.9,419.6C27,419.7,27,419.7,26.9,419.6
		C27,419.7,27,419.7,26.9,419.6C27,419.7,27,419.7,26.9,419.6c0.1,0.1,0.1,0.1,0.1,0.1C27,419.7,27,419.7,26.9,419.6
		C26.9,419.6,26.9,419.6,26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6
		C26.9,419.6,26.9,419.6,26.9,419.6z"/>
	<path class="st5" d="M21.4,415.1L21.4,415.1C21.4,415.1,21.4,415.1,21.4,415.1C21.4,415.1,21.4,415.1,21.4,415.1
		C21.4,415.1,21.4,415.1,21.4,415.1C21.4,415.1,21.4,415.1,21.4,415.1C21.4,415.1,21.4,415.1,21.4,415.1
		C21.4,415.1,21.4,415.1,21.4,415.1L21.4,415.1C21.4,415.1,21.4,415.1,21.4,415.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1-0.1-0.1-0.2-0.2-0.2c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1
		c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c-0.1,0-0.2,0-0.2,0c0,0,0,0.1,0.1,0.1c0.1,0.1,0.1,0.2,0.2,0.3c0.1,0.2,0.3,0.4,0.4,0.6
		c0,0.1,0.1,0.1,0.1,0.2C21.3,415.1,21.3,415.1,21.4,415.1z"/>
	<path class="st5" d="M23,417C23,417,23,417,23,417C23,417,23,417,23,417C23,417,23,417,23,417C23,417,23,417,23,417z"/>
	<path class="st5" d="M23,417.1c0.1,0.1,0.1,0.1,0.2,0.2c0.1,0.1,0.2,0.1,0.2,0.2c0,0,0-0.1,0-0.1l0,0c-0.1-0.1-0.2-0.1-0.2-0.2
		C23.1,417.1,23,417.1,23,417.1z"/>
	<path class="st5" d="M27.2,419.6c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0.1C27.1,419.6,27.2,419.6,27.2,419.6C27.2,419.6,27.2,419.6,27.2,419.6C27.2,419.6,27.2,419.6,27.2,419.6
		C27.3,419.6,27.3,419.6,27.2,419.6C27.3,419.6,27.3,419.6,27.2,419.6z"/>
	<path class="st5" d="M21.7,415C21.7,415,21.7,415,21.7,415C21.7,415,21.7,415,21.7,415C21.7,415,21.7,415,21.7,415
		c-0.1-0.1-0.1-0.1-0.1-0.1c-0.1-0.2-0.2-0.3-0.3-0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0-0.1-0.1-0.1
		c0,0-0.1-0.1-0.1-0.2c0,0,0,0,0,0c-0.1,0-0.2-0.1-0.2-0.1c0,0,0,0,0,0c0.2,0.4,0.5,0.7,0.8,1.1C21.6,415.1,21.7,415.1,21.7,415z"/>
	<path class="st5" d="M23.3,417C23.3,417.1,23.3,417.1,23.3,417L23.3,417C23.3,417,23.3,417,23.3,417z"/>
	<path class="st5" d="M27.5,419.5C27.5,419.5,27.5,419.5,27.5,419.5C27.5,419.5,27.4,419.5,27.5,419.5
		C27.4,419.5,27.4,419.5,27.5,419.5C27.4,419.5,27.4,419.5,27.5,419.5c-0.1,0-0.1,0-0.2,0c0,0,0,0,0.1,0
		C27.4,419.5,27.4,419.5,27.5,419.5C27.5,419.5,27.5,419.5,27.5,419.5z"/>
	<path class="st5" d="M21.4,414.2C21.4,414.2,21.4,414.2,21.4,414.2c-0.1,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0.2,0.3,0.4,0.6,0.7,0.9
		c0.1,0,0.1,0,0.2,0C21.8,414.7,21.6,414.5,21.4,414.2z"/>
	<path class="st5" d="M26.3,419.7C26.3,419.7,26.3,419.7,26.3,419.7C26.3,419.7,26.3,419.7,26.3,419.7l-0.3-0.1c0,0-0.1,0-0.1-0.1
		c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0l0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0.1
		C26.2,419.7,26.2,419.7,26.3,419.7C26.3,419.7,26.3,419.7,26.3,419.7C26.3,419.7,26.3,419.7,26.3,419.7
		C26.3,419.7,26.3,419.7,26.3,419.7C26.3,419.7,26.3,419.7,26.3,419.7z"/>
	<path class="st5" d="M19.9,413.8c-0.1,0-0.2,0-0.2,0c0.3,0.4,0.6,0.8,0.9,1.3c0.1,0,0.2,0,0.2,0C20.5,414.7,20.2,414.2,19.9,413.8z
		"/>
	<path class="st5" d="M22.5,417.2c0.3,0.2,0.5,0.4,0.8,0.7c0.1,0,0.1,0,0.2,0c-0.3-0.2-0.6-0.5-0.9-0.7c0,0,0,0,0,0
		C22.6,417.2,22.5,417.2,22.5,417.2z"/>
	<path class="st5" d="M20.7,404.3C20.7,404.3,20.7,404.3,20.7,404.3C20.7,404.3,20.7,404.3,20.7,404.3c-0.1,0.2-0.1,0.4,0,0.6l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c0.1-0.1,0.1-0.1,0.1-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0-0.1,0-0.1c0-0.1-0.1-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0-0.1,0C20.9,404.1,20.8,404.2,20.7,404.3C20.7,404.3,20.7,404.3,20.7,404.3z"/>
	<path class="st5" d="M21.4,405.1c0,0-0.1,0-0.1-0.1c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c-0.1,0.1-0.2,0.2-0.3,0.2c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.2,0.1,0.3,0.1c0.1,0,0.1,0,0.2,0.1c0.1,0,0.1,0,0.2,0c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0C21.7,405.3,21.6,405.2,21.4,405.1C21.4,405.1,21.4,405.1,21.4,405.1z"/>
	<path class="st5" d="M21.5,404.5C21.5,404.5,21.5,404.5,21.5,404.5C21.5,404.5,21.5,404.5,21.5,404.5
		C21.5,404.5,21.5,404.5,21.5,404.5c-0.1,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.3,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.1-0.1,0.1c0.1,0,0.2,0,0.3,0c0,0,0.1,0,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1-0.1
		c0,0,0,0,0-0.1c0-0.1,0-0.3,0.1-0.3C21.7,404.5,21.6,404.5,21.5,404.5C21.5,404.5,21.5,404.5,21.5,404.5z"/>
	<path class="st5" d="M23.6,403.7C23.6,403.7,23.6,403.7,23.6,403.7C23.6,403.7,23.6,403.7,23.6,403.7
		C23.6,403.7,23.6,403.7,23.6,403.7L23.6,403.7C23.6,403.7,23.6,403.7,23.6,403.7z"/>
	<path class="st5" d="M19,406.1C19,406.1,19,406.1,19,406.1c0,0.1,0.1,0.3,0.1,0.4c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2,0-0.3c0,0,0-0.1,0-0.1c0-0.1,0-0.1-0.1-0.2
		c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.2-0.1-0.4-0.1-0.6c0,0.1,0,0.2-0.1,0.3c0,0.1,0,0.2,0,0.3C19,406,19,406,19,406.1
		C19,406.1,19,406.1,19,406.1C19,406.1,19,406.1,19,406.1z"/>
	<path class="st5" d="M20,406C20,406,20,406,20,406C20,406,20,406,20,406C20,406,20,406,20,406C20,406,20,406,20,406
		C20,406,20,406,20,406C20,406,20,406,20,406C19.9,406,19.9,406,20,406c-0.1,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0
		c0,0,0.1,0,0.1,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1c0.1,0,0.1-0.1,0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.2-0.1-0.3-0.1c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0.1C20.1,405.9,20.1,405.9,20,406C20,405.9,20,405.9,20,406
		C20,405.9,20,405.9,20,406C20,406,20,406,20,406z"/>
	<polygon class="st5" points="20.9,405.9 20.9,405.9 20.9,405.9 	"/>
	<path class="st5" d="M19.6,405.1C19.6,405.1,19.6,405.1,19.6,405.1c-0.1,0.2,0,0.4,0.1,0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.1,0.2-0.2,0.2-0.3c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1-0.2-0.2-0.2-0.4l0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0.1-0.1,0.1-0.1,0.2C19.7,405,19.7,405.1,19.6,405.1C19.6,405.1,19.6,405.1,19.6,405.1C19.6,405.1,19.6,405.1,19.6,405.1z"/>
	<path class="st5" d="M19,406.6c0,0.1,0,0.1,0,0.1c0,0.1,0,0.2,0,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0-0.1-0.1-0.1-0.1-0.2h0l0,0
		c0,0,0,0,0,0l0,0C19.1,406.7,19.1,406.6,19,406.6z"/>
	<polygon class="st5" points="19.4,405.3 19.4,405.3 19.4,405.3 	"/>
	<path class="st5" d="M19.5,405.3C19.5,405.3,19.5,405.3,19.5,405.3C19.5,405.3,19.5,405.3,19.5,405.3
		C19.5,405.3,19.5,405.3,19.5,405.3C19.5,405.3,19.5,405.3,19.5,405.3z"/>
	<path class="st5" d="M19.2,405.6C19.2,405.6,19.2,405.7,19.2,405.6C19.2,405.7,19.2,405.7,19.2,405.6
		C19.2,405.7,19.2,405.7,19.2,405.6c0,0.2,0.1,0.4,0.2,0.6h0c0,0.1,0,0.1,0,0.2c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0-0.1,0.1-0.1,0.1-0.2c0,0,0-0.3,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0.1c0,0.1-0.1,0.2-0.1,0.3C19.3,405.5,19.3,405.6,19.2,405.6z"/>
	<path class="st5" d="M20.2,404.6c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1
		c0,0.1,0,0.2,0.1,0.3c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0.1-0.1,0.1-0.1c0.1-0.1,0.1-0.1,0.2-0.2c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0-0.1-0.1-0.1c-0.1-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0,0-0.1,0.1-0.1,0.1C20.2,404.5,20.2,404.5,20.2,404.6z"/>
	<path class="st5" d="M19.9,407.3c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.3,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0.1-0.1,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0
		v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0-0.1,0-0.2,0.1-0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		C19.9,407.4,19.9,407.3,19.9,407.3C19.9,407.3,19.9,407.3,19.9,407.3z"/>
	<polygon class="st5" points="19.2,407.6 19.2,407.6 19.2,407.6 19.2,407.6 	"/>
	<path class="st5" d="M22.9,403.3C22.9,403.3,22.9,403.3,22.9,403.3C22.9,403.3,22.9,403.3,22.9,403.3
		C22.9,403.3,22.9,403.3,22.9,403.3C22.9,403.3,22.9,403.3,22.9,403.3z"/>
	<path class="st5" d="M21.2,404.4c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1C21.4,404.3,21.3,404.3,21.2,404.4z"/>
	<polygon class="st5" points="21.4,404.4 21.4,404.4 21.4,404.4 	"/>
	<polygon class="st5" points="21.4,404.4 21.4,404.4 21.4,404.4 21.4,404.4 21.4,404.4 	"/>
	<polygon class="st5" points="21.4,404.4 21.4,404.4 21.4,404.4 21.4,404.4 	"/>
	<polygon class="st5" points="21.4,404.4 21.4,404.4 21.4,404.4 	"/>
	<polygon class="st2" points="21.4,404.4 21.4,404.4 21.4,404.4 21.4,404.4 	"/>
	<path class="st5" d="M21.8,404.9c0,0-0.1,0-0.1,0c0,0,0,0.1,0,0.1C21.8,405,21.8,404.9,21.8,404.9
		C21.9,404.9,21.9,404.9,21.8,404.9z"/>
	<polygon class="st5" points="21.7,404.9 21.7,404.9 21.7,404.9 21.7,404.9 21.7,404.9 21.7,404.9 	"/>
	<path class="st5" d="M19.2,408.5c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1,0.1,0.1c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0C19.3,408.4,19.3,408.4,19.2,408.5C19.3,408.4,19.3,408.4,19.2,408.5
		C19.3,408.4,19.3,408.4,19.2,408.5C19.3,408.4,19.3,408.4,19.2,408.5C19.3,408.4,19.3,408.4,19.2,408.5
		C19.3,408.4,19.3,408.4,19.2,408.5C19.2,408.5,19.2,408.5,19.2,408.5z"/>
	<path class="st5" d="M19.6,407.8c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0.1c0,0,0,0.1,0,0.2
		c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0.1-0.1
		c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0C19.5,408,19.5,407.9,19.6,407.8z"/>
	<path class="st5" d="M20.5,406.3c-0.1,0-0.2,0-0.4-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.2,0c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0v0c0.2,0.1,0.5,0.1,0.6,0C20.4,406.6,20.4,406.5,20.5,406.3C20.5,406.4,20.5,406.4,20.5,406.3z"/>
	<path class="st5" d="M19.5,406.5C19.5,406.5,19.5,406.5,19.5,406.5C19.5,406.5,19.5,406.5,19.5,406.5
		C19.5,406.5,19.5,406.5,19.5,406.5z"/>
	<path class="st5" d="M19.7,406.7C19.7,406.7,19.7,406.7,19.7,406.7C19.7,406.7,19.7,406.7,19.7,406.7
		C19.7,406.7,19.7,406.7,19.7,406.7C19.7,406.7,19.7,406.7,19.7,406.7C19.7,406.7,19.7,406.7,19.7,406.7
		C19.6,406.7,19.6,406.7,19.7,406.7C19.6,406.7,19.6,406.7,19.7,406.7c-0.2,0-0.2,0-0.2,0c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0.1-0.1,0.2-0.1,0.3-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1c0,0,0.1-0.1,0.1-0.2l0,0c0,0,0-0.1,0-0.1C20,406.8,19.8,406.8,19.7,406.7z"/>
	<polygon class="st5" points="19.3,407.1 19.3,407.1 19.3,407.1 	"/>
	<polygon class="st5" points="19.3,407.1 19.3,407.1 19.3,407.1 	"/>
	<polygon class="st5" points="19.3,407.1 19.3,407.1 19.3,407.1 19.3,407.1 	"/>
	<polygon class="st5" points="19.9,407.2 19.9,407.2 19.9,407.2 	"/>
	<path class="st5" d="M21.3,405.7c0,0,0.1-0.1,0.1-0.1c-0.1,0-0.2,0-0.3-0.1v0c0,0,0,0,0,0c0,0,0,0,0,0c-0.2-0.1-0.4-0.1-0.5-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0.1-0.2,0.1-0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0.1v0
		c0,0,0,0,0-0.1c0,0,0,0,0,0v0c0,0,0,0,0,0c0.2,0.1,0.3,0.1,0.5,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0C21.2,405.7,21.2,405.7,21.3,405.7z"/>
	<path class="st5" d="M20.3,405.6C20.3,405.6,20.3,405.6,20.3,405.6C20.3,405.6,20.3,405.6,20.3,405.6
		C20.3,405.6,20.3,405.6,20.3,405.6C20.3,405.6,20.3,405.6,20.3,405.6C20.3,405.6,20.3,405.6,20.3,405.6z"/>
	<path class="st5" d="M17.5,408.3c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0.1,0.1,0.1,0.1,0.2
		c0,0,0.1,0.2,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.2
		c0,0,0,0,0,0c0-0.2-0.1-0.3-0.2-0.4c0,0,0,0,0,0l0,0c0,0,0,0,0,0c-0.2-0.2-0.4-0.3-0.5-0.5c0,0.1,0,0.2,0.1,0.3
		C17.4,408.2,17.5,408.3,17.5,408.3z"/>
	<polygon class="st5" points="17.3,407.7 17.3,407.7 17.3,407.7 	"/>
	<path class="st2" d="M17.2,407.6c0,0.1,0,0.3,0.1,0.4c0,0.1,0.1,0.2,0.1,0.3c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0.1,0.3c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.3
		c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1h0v0v0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.3
		c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0l0,0l0,0c0.1,0.1,0.1,0.3,0.2,0.4
		c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.3l0.1,0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.3
		c0,0.1,0.1,0.3,0.1,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.2,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.2,0.3c-0.1,0.1-0.2,0.4,0,0.6c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.1,0.1,0.2,0.2c0.1,0.1,0.2,0.3,0.3,0.4c0.1,0.1,0.2,0.3,0.3,0.4
		c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0.3,0.3,0.5,0.7,0.6,1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0.1,0.3,0.1,0.5,0.2c0.2,0,0.3,0,0.4,0c0.2,0.1,0.3,0.3,0.5,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1
		c0,0.1,0.1,0.2,0.1,0.2l0,0l0,0c0,0,0,0,0,0l0,0c0,0,0.1,0.1,0.2,0.1c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0.1,0.1,0.2,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0.1,0.1l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		l0,0h0c0.1,0.1,0.2,0.1,0.3,0.1c0,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0.1,0.2,0.2,0.3,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.2,0,0.4,0,0.5,0.1
		c0,0,0.1,0,0.1,0c0.1,0.1,0.2,0.1,0.3,0.2c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0.1,0.2,0.1,0.3,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1c0.1,0,0.2,0.1,0.3,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0.1,0,0.1,0,0.1-0.1c0.1,0,0.1,0,0.2,0c0.1,0,0.1,0,0.1-0.1c0.1,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.2,0,0.3,0,0.5-0.1c0,0,0,0,0,0c0.1,0.1,0.3,0.2,0.4,0.3c0.1,0.1,0.3,0.2,0.5,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1c0.1-0.1,0.1-0.1,0.2-0.2c0.1-0.1,0.2-0.2,0.4-0.3c0,0,0.1,0,0.1,0
		c0.1,0,0.1-0.1,0.2-0.1c0.1,0,0.2-0.1,0.3-0.1c0.1-0.1,0.2-0.1,0.3-0.2c0.1,0,0.1-0.1,0.2-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2,0-0.3c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.1,0.1-0.1,0.2-0.2c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0
		c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0.1-0.1,0.1-0.2,0.1-0.3c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1,0.1-0.1,0.1-0.2c0-0.1,0.1-0.2,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1-0.1,0.1-0.2,0.1-0.2c0.1-0.1,0.1-0.2,0.2-0.3l0,0l0,0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.2
		c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0-0.1,0.1-0.1
		c0-0.1,0.1-0.2,0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0-0.1,0.1-0.1,0.1-0.2
		c0-0.1,0.1-0.2,0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0-0.1-0.1-0.1,0c0-0.1,0.1-0.1,0.1-0.2c0-0.1,0.1-0.2,0-0.4c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0.1-0.1,0.1-0.2,0.1-0.4c0-0.1,0-0.2,0-0.3c0-0.1,0-0.2,0-0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0-0.1,0-0.2,0-0.4
		c0-0.1,0-0.3,0-0.4c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0.2,0,0.4,0,0.7c0-0.2,0-0.5,0-0.7c0-0.1,0-0.3,0-0.4c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0.2,0,0.4,0,0.6c0,0.2,0,0.4-0.1,0.6c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.3c0-0.2,0-0.4,0-0.6c0-0.1,0-0.2,0-0.3c0-0.1,0-0.2,0-0.3
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1-0.1-0.1-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0.4,0.1,0.7,0.1,1.1c0,0.1,0,0.3,0,0.4
		c-0.1-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.3
		c0-0.2-0.1-0.3-0.1-0.5c0-0.2-0.1-0.4-0.1-0.5c0-0.1,0-0.2,0-0.3c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0l0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.6,0.2,1.3,0.3,1.9
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1-0.1,0.1c0,0,0,0.1-0.1,0.1c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.4-0.1-0.8-0.1-1.2c0-0.2-0.1-0.4-0.1-0.6
		c0-0.1,0-0.2-0.1-0.3c0-0.1,0-0.2-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0h0c0.1,0.5,0.3,1,0.3,1.4
		c-0.1-0.3-0.2-0.6-0.3-1c-0.1-0.2-0.1-0.4-0.2-0.7c0-0.1-0.1-0.2-0.1-0.3c0-0.1,0-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c-0.1,0-0.1,0-0.1,0c0,0,0,0,0,0c0.1,0.4,0.3,0.7,0.4,1.1
		c0.1,0.2,0.1,0.4,0.2,0.5c0,0.1,0,0.2,0.1,0.3c0,0,0-0.1,0-0.1h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.4-0.3-0.8-0.5-1.2
		c-0.1-0.2-0.2-0.4-0.2-0.6c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1
		c0,0.1,0.1,0.2,0.1,0.2c0.1,0.2,0.1,0.3,0.2,0.5c0.1,0.2,0.1,0.3,0.2,0.5c0,0.1,0.1,0.3,0.1,0.4c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1,0-0.1,0-0.2l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.2-0.1-0.4-0.2-0.6c-0.1-0.2-0.2-0.4-0.3-0.6
		c-0.1-0.2-0.2-0.4-0.3-0.6c-0.1-0.1-0.1-0.2-0.2-0.3c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0v0c-0.1,0-0.1,0,0,0.1c0,0,0,0,0,0c0.2,0.3,0.3,0.6,0.5,0.9c0.1,0.2,0.4,0.6,0.4,0.8h0
		c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.2-0.4-0.5-0.8-0.7-1.2c-0.1-0.2-0.3-0.4-0.4-0.6c-0.1-0.1-0.1-0.2-0.2-0.3c0-0.1-0.1-0.1-0.1-0.2l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0v0c-0.1,0-0.1,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.2,0.3,0.4,0.6,0.6,0.9
		c0.1,0.2,0.2,0.3,0.3,0.5c0.1,0.1,0.2,0.3,0.2,0.4c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0-0.1
		c-0.3-0.4-0.6-0.8-0.9-1.2c-0.2-0.2-0.3-0.4-0.5-0.6c-0.1-0.1-0.1-0.2-0.2-0.3c-0.1-0.1-0.1-0.2-0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0h0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c-0.1,0-0.1,0-0.1,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.1,0.2,0.2,0.3c0.1,0.2,0.3,0.4,0.4,0.6c0.2,0.2,0.3,0.4,0.4,0.6
		c0.1,0.2,0.2,0.3,0.3,0.5c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1c-0.1-0.1-0.2-0.2-0.3-0.3c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.3-0.3-0.5-0.6-0.8-0.9c-0.1-0.2-0.3-0.3-0.4-0.5c-0.1-0.1-0.1-0.1-0.2-0.2c0-0.1-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1
		c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.2,0.2,0.2,0.3c0.2,0.2,0.3,0.4,0.5,0.6c0.2,0.2,0.3,0.4,0.5,0.5c0.1,0.1,0.2,0.2,0.3,0.3
		c0.1,0.1,0.2,0.2,0.2,0.3c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c-0.1,0-0.1-0.1-0.2-0.1c-0.4-0.3-0.7-0.7-1.1-1
		c-0.2-0.2-0.4-0.3-0.5-0.5c-0.1-0.1-0.2-0.2-0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.2,0.2
		c0.4,0.4,0.7,0.7,1.1,1.1c0.2,0.2,0.4,0.4,0.5,0.5c0.1,0.1,0.2,0.2,0.3,0.3c0,0,0,0,0.1,0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0l0,0c-0.7-0.6-1.3-1.2-2-1.8l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0.1,0,0.1h0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c-0.4-0.3-0.9-0.5-1.3-0.7v0c0,0,0,0,0,0
		c-0.4-0.1-0.8-0.2-1.3-0.3c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c-0.7,0.1-1.3,0.3-2,0.3l0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0.3-0.1,0.7-0.2,1.1-0.3c0.2-0.1,0.4-0.1,0.5-0.2c0.1,0,0.2-0.1,0.3-0.1c0.1,0,0.2,0,0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-1.7,0.5-2,0.5
		c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1
		c0.1,0,0.2-0.1,0.3-0.1c0.2-0.1,0.3-0.1,0.5-0.2c0.2-0.1,0.3-0.1,0.5-0.2c0.1,0,0.2-0.1,0.2-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0h0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0.1-0.2,0.1c-0.1,0.1-0.3,0.1-0.4,0.2
		c-0.3,0.1-0.6,0.2-0.8,0.3v0c-0.1,0-0.2,0.1-0.3,0.1c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0.1-0.1,0.2-0.2,0.4-0.3
		c0.1-0.1,0.3-0.2,0.4-0.3c0.2-0.1,0.3-0.2,0.5-0.3c0.1,0,0.1-0.1,0.2-0.1c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1-0.1-0.1l0,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.1,0.1-0.2,0.1c-0.3,0.2-0.6,0.4-0.9,0.5c-0.1,0.1-0.3,0.2-0.4,0.3c-0.1,0-0.2,0.1-0.2,0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0.1-0.1,0.2-0.2,0.2-0.2
		c0.1-0.1,0.2-0.2,0.3-0.2c0.2-0.2,0.4-0.3,0.6-0.5l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1v0c0,0,0,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c-0.1,0-0.1,0.1-0.1,0.1c-0.1,0.1-0.1,0.1-0.2,0.2c-0.1,0.1-0.3,0.2-0.4,0.3
		c-0.3,0.2-0.5,0.4-0.7,0.7c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.1-0.1,0.2-0.1,0.3
		c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0-0.2,0.2-0.4,0.4-0.6c0.2-0.2,0.3-0.4,0.5-0.5c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1v0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.1,0.1-0.1,0.1c-0.1,0.1-0.1,0.1-0.2,0.2c-0.1,0.1-0.2,0.3-0.3,0.4c-0.1,0.1-0.2,0.3-0.3,0.4c-0.1,0.1-0.2,0.3-0.2,0.5
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1,0.1-0.3,0.1-0.4c0.1-0.1,0.1-0.2,0.2-0.4c0.1-0.1,0.1-0.2,0.2-0.4c0-0.1,0.1-0.1,0.1-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.1,0.1c0,0.1-0.1,0.1-0.1,0.2c-0.1,0.1-0.2,0.3-0.2,0.4c-0.2,0.3-0.3,0.6-0.4,0.9l0,0c0,0,0,0,0,0.1
		c0-0.1,0-0.2,0.1-0.3c0-0.1,0.1-0.3,0.2-0.4c0.1-0.3,0.3-0.5,0.4-0.8c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0
		c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0.1c-0.1,0.3-0.3,0.7-0.4,1c-0.1,0.2-0.1,0.3-0.2,0.5c0,0,0,0.1,0,0.1c0.1-0.4,0.2-0.8,0.3-1.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0.1-0.1,0.2c0,0.1,0,0.2-0.1,0.3c0,0.2-0.1,0.3-0.1,0.5c-0.1,0.3-0.2,0.7-0.1,1.1c0,0,0,0,0,0h0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1l0,0.1c0-0.1,0-0.1-0.1-0.2c0-0.1,0-0.1,0-0.2c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0.1-0.5,0.2-1.1,0.3-1.7l0,0h0c0,0,0,0,0,0
		c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.2
		c0,0.1,0,0.2,0,0.2c0,0.2-0.1,0.3-0.1,0.5c0,0.1-0.1,0.3-0.1,0.4c0,0.1,0,0.2-0.1,0.2c0,0,0,0.1,0,0.1l0,0c0,0.1-0.1,0.1-0.1,0.1
		c0-0.1,0-0.3,0-0.4c0-0.3,0.1-0.7,0.1-1c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0.1,0,0.2,0,0.3c0,0.3,0,0.6-0.1,1
		c0,0,0,0,0,0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1-0.2-0.1-0.4-0.1-0.6c0-0.2,0-0.4,0-0.6l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0
		c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0.1,0,0.3,0,0.4
		c0,0.2,0,0.5,0,0.7c0-0.2,0-0.5,0-0.6c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0.1,0,0.3,0,0.4c0,0.1,0,0.2,0,0.4c0,0,0-0.1-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0.1,0,0.2,0,0.3
		c0,0.1,0,0.3,0.1,0.4C17.3,407.5,17.3,407.5,17.2,407.6C17.3,407.5,17.3,407.5,17.2,407.6C17.3,407.5,17.3,407.5,17.2,407.6
		C17.2,407.5,17.2,407.5,17.2,407.6C17.2,407.5,17.2,407.6,17.2,407.6C17.2,407.6,17.2,407.5,17.2,407.6
		C17.2,407.5,17.2,407.6,17.2,407.6C17.2,407.6,17.2,407.6,17.2,407.6C17.2,407.6,17.2,407.6,17.2,407.6z M18.6,405.9
		c0,0.1,0,0.2,0.1,0.3c0,0.1,0.1,0.2,0.1,0.3c0,0.1-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0.1c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0.1-0.1,0.1-0.1
		C18.4,406,18.5,406,18.6,405.9z M19,405.9c0-0.1,0-0.2,0-0.3c0-0.1,0-0.2,0.1-0.3c0,0.2,0,0.4,0.1,0.6c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0.1c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c-0.1-0.1-0.1-0.3-0.1-0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		C19,406,19,406,19,405.9z M19.7,405c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0v0l0,0
		c0,0.1,0.2,0.2,0.2,0.4c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0.1-0.1,0.2-0.2,0.3
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.2-0.2-0.4-0.1-0.6
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0C19.7,405.1,19.7,405,19.7,405z M20.3,404.4C20.3,404.4,20.3,404.4,20.3,404.4
		C20.3,404.4,20.3,404.4,20.3,404.4C20.3,404.4,20.3,404.4,20.3,404.4c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0.1,0.1,0.1c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0.1-0.1,0.1-0.2,0.2c-0.1,0-0.1,0.1-0.1,0.1c0-0.1,0-0.1,0-0.2
		c0,0,0,0,0,0c0-0.1-0.1-0.2-0.1-0.3c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		C20.2,404.5,20.2,404.5,20.3,404.4c0-0.1,0-0.1,0-0.1C20.3,404.3,20.3,404.4,20.3,404.4z M21,404C21,404.1,20.9,404.1,21,404
		C20.9,404.1,20.9,404.1,21,404C20.9,404.1,20.9,404.1,21,404C20.9,404.1,20.9,404.1,21,404C20.9,404.1,20.9,404.1,21,404
		C20.9,404.1,20.9,404.1,21,404C20.9,404.1,20.9,404.1,21,404c-0.1,0.1-0.1,0.2,0,0.3c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.1c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c-0.1-0.2-0.1-0.4,0-0.6c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1C20.8,404.2,20.9,404.1,21,404C20.9,404.1,21,404.1,21,404z M29.8,407.8
		C29.8,407.8,29.8,407.8,29.8,407.8C29.8,407.8,29.8,407.8,29.8,407.8C29.8,407.8,29.8,407.8,29.8,407.8
		C29.8,407.8,29.8,407.8,29.8,407.8C29.8,407.8,29.8,407.8,29.8,407.8c0,0,0-0.1,0-0.1C29.8,407.7,29.8,407.7,29.8,407.8
		c0.1,0.1,0.1,0.2,0.2,0.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0,0h0c0,0,0,0.1,0,0.1
		c0,0,0,0.1,0,0.1c0,0.1,0,0.2-0.1,0.2c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0-0.1-0.1-0.2-0.1-0.2c-0.1-0.1-0.1-0.2-0.2-0.3
		c0-0.1,0-0.2,0-0.3l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0-0.1,0.1-0.1C29.7,407.9,29.8,407.9,29.8,407.8z
		 M30.3,408.5C30.3,408.5,30.3,408.5,30.3,408.5C30.3,408.5,30.3,408.5,30.3,408.5L30.3,408.5L30.3,408.5
		C30.3,408.5,30.3,408.5,30.3,408.5C30.3,408.4,30.3,408.5,30.3,408.5c0,0.1,0.1,0.2,0.1,0.3c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.2,0,0.3-0.1,0.5l0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0s0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.2c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.2-0.2-0.3-0.2-0.5c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		C30.1,408.6,30.3,408.6,30.3,408.5z M31.2,410.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.2-0.1,0.3
		c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1l0,0c0,0,0,0,0,0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2,0-0.3
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1-0.2,0.1-0.3,0.1-0.5c0,0.1,0,0.2,0.1,0.3C31.1,410.1,31.2,410.2,31.2,410.3z M31.6,410.5c0.1,0.1,0.2,0.2,0.3,0.4
		c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c-0.1-0.1-0.1-0.2-0.2-0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.2c0-0.1,0-0.2,0.1-0.2C31.6,410.7,31.6,410.6,31.6,410.5z M29.6,419.2L29.6,419.2
		C29.6,419.2,29.6,419.2,29.6,419.2C29.6,419.2,29.6,419.2,29.6,419.2C29.6,419.2,29.6,419.2,29.6,419.2c-0.3,0.1-0.5,0.4-0.6,0.6
		c-0.3-0.1-0.6-0.3-0.9-0.5c-0.3-0.2-0.6-0.5-0.8-0.8l0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c-0.1-0.1-0.3-0.2-0.4-0.3
		c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.2-0.1-0.3-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0-0.3-0.1-0.4-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0-0.1,0-0.2,0.1-0.2
		c0-0.1,0-0.3,0.1-0.4c0-0.1,0-0.2,0-0.3c0-0.1,0-0.3,0-0.4c0-0.1,0-0.2,0-0.3c0,0,0,0,0-0.1c0.2,0,0.3,0,0.5,0.1
		c0.4,0.1,0.8,0.4,1.2,0.7c0.4,0.3,0.8,0.6,1.2,0.9c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0.4,0.3,0.9,0.6,1.3,0.8c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.2,0.1,0.4,0.1c0.1,0,0.1,0,0.1,0c-0.1,0.1-0.3,0.2-0.4,0.2C29.9,419,29.7,419.1,29.6,419.2z M28.9,419.8
		C28.9,419.8,28.9,419.8,28.9,419.8L28.9,419.8C28.9,419.8,28.9,419.8,28.9,419.8z M25.9,419.7C25.9,419.7,25.9,419.7,25.9,419.7
		c-0.1,0-0.2,0-0.3,0v0c-0.1-0.1-0.2-0.1-0.3-0.2c0.1,0,0.2,0,0.2,0C25.7,419.6,25.8,419.6,25.9,419.7
		C25.9,419.7,25.9,419.7,25.9,419.7C25.9,419.7,25.9,419.7,25.9,419.7C25.9,419.7,25.9,419.7,25.9,419.7
		C25.9,419.7,25.9,419.7,25.9,419.7z M27.4,419.5C27.3,419.5,27.3,419.5,27.4,419.5C27.3,419.5,27.3,419.5,27.4,419.5
		C27.4,419.5,27.4,419.5,27.4,419.5C27.4,419.5,27.4,419.5,27.4,419.5c0.1,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		C27.4,419.5,27.4,419.5,27.4,419.5z M26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6C27,419.7,27,419.7,26.9,419.6
		C27,419.7,27,419.7,26.9,419.6C27,419.7,27,419.7,26.9,419.6C27,419.7,27,419.7,26.9,419.6C27,419.7,27,419.7,26.9,419.6
		c-0.1,0-0.1,0-0.2,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0
		C26.8,419.6,26.9,419.6,26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6
		C26.9,419.6,26.9,419.6,26.9,419.6L26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6L26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6
		C26.9,419.6,26.9,419.6,26.9,419.6C26.9,419.6,26.9,419.6,26.9,419.6z M26.6,419.7C26.6,419.7,26.6,419.7,26.6,419.7
		C26.6,419.7,26.6,419.7,26.6,419.7c-0.1,0-0.1,0-0.1,0c0,0-0.1,0-0.1-0.1c-0.1,0-0.1-0.1-0.1-0.1c0.1,0,0.1,0,0.2,0
		C26.4,419.6,26.5,419.6,26.6,419.7C26.5,419.6,26.5,419.6,26.6,419.7C26.5,419.6,26.5,419.6,26.6,419.7
		C26.6,419.6,26.6,419.6,26.6,419.7C26.6,419.6,26.6,419.6,26.6,419.7L26.6,419.7C26.6,419.6,26.6,419.6,26.6,419.7
		C26.6,419.6,26.6,419.6,26.6,419.7C26.6,419.6,26.6,419.6,26.6,419.7C26.6,419.6,26.6,419.6,26.6,419.7
		C26.6,419.6,26.6,419.7,26.6,419.7C26.6,419.7,26.6,419.7,26.6,419.7C26.6,419.7,26.6,419.7,26.6,419.7z M26.6,419.6
		C26.6,419.6,26.6,419.6,26.6,419.6L26.6,419.6C26.6,419.6,26.6,419.6,26.6,419.6C26.6,419.6,26.6,419.6,26.6,419.6z M26.3,419.7
		C26.3,419.7,26.3,419.7,26.3,419.7c-0.1,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		l-0.2-0.1c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0,0,0.1,0,0.1,0.1L26.3,419.7C26.3,419.7,26.3,419.7,26.3,419.7
		C26.3,419.7,26.3,419.7,26.3,419.7C26.3,419.7,26.3,419.7,26.3,419.7C26.3,419.7,26.3,419.7,26.3,419.7
		C26.3,419.7,26.3,419.7,26.3,419.7z M27.2,419.6C27.2,419.6,27.2,419.6,27.2,419.6C27.2,419.6,27.2,419.6,27.2,419.6
		c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0C27.1,419.5,27.1,419.5,27.2,419.6
		C27.1,419.6,27.1,419.6,27.2,419.6C27.2,419.6,27.2,419.6,27.2,419.6C27.3,419.6,27.3,419.6,27.2,419.6
		C27.3,419.6,27.3,419.6,27.2,419.6z M27,419.4c-0.8,0.1-1.6,0-2.5-0.1c0,0-0.1,0-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.8,0.1,1.6,0.2,2.3,0.2c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0.3,0,0.6-0.1,0.8-0.1
		c0.1,0,0.2,0,0.3,0c0,0,0,0,0.1,0c0,0,0.1,0.1,0.1,0.1C27.6,419.3,27.3,419.4,27,419.4z M21.2,417C21.2,417,21.2,417,21.2,417
		L21.2,417L21.2,417z M21.2,417c-0.2-0.4-0.4-0.7-0.6-1c0,0,0,0,0,0c-0.2-0.2-0.4-0.4-0.6-0.7c-0.1-0.2-0.3-0.3-0.4-0.5
		c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0.1,0.1,0.2,0.1,0.4,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0.5,0.2,0.9,0.2,1.3,0.2c0,0,0,0,0,0c0,0,0,0,0,0
		l0,0c0,0,0,0,0,0c0.2,0,0.4,0,0.6-0.1c0.1,0,0.1,0,0.2,0c0.1,0,0.3,0,0.4,0c0.1,0,0.1,0,0.2,0c0.1,0,0.2,0,0.4,0
		c0.1,0,0.3,0.1,0.4,0.1c0.1,0,0.1,0,0.2,0c0.2,0.1,0.4,0.1,0.5,0.3c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.3c0,0.1,0,0.3,0,0.4
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0.1,0,0.3,0.1,0.4
		c0,0,0,0,0,0c0,0.1,0,0.2,0.1,0.3c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.1-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.1-0.4-0.2
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.2,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0-0.1,0c-0.1,0-0.3,0-0.4,0l0,0c-0.3,0.1-0.5,0.2-0.8,0.2C21.8,417.2,21.5,417.1,21.2,417z M17.6,409.8
		C17.6,409.8,17.6,409.8,17.6,409.8C17.6,409.8,17.6,409.8,17.6,409.8C17.6,409.8,17.6,409.8,17.6,409.8z M17.5,409.1
		C17.5,409.1,17.4,409.1,17.5,409.1C17.4,409.1,17.5,409.1,17.5,409.1C17.5,409.1,17.5,409.1,17.5,409.1z M17.5,407.7
		c0-0.1-0.1-0.1-0.1-0.2c0-0.1-0.1-0.2-0.1-0.3c0-0.1,0-0.1,0-0.2c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.3,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0.2,0.2,0.2,0.4,0.2,0.6c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.1-0.2-0.2c0-0.1-0.1-0.1-0.1-0.2
		C17.6,407.8,17.5,407.7,17.5,407.7C17.5,407.7,17.5,407.7,17.5,407.7C17.5,407.7,17.5,407.7,17.5,407.7
		C17.5,407.7,17.5,407.7,17.5,407.7z M21.4,404.4C21.4,404.4,21.4,404.4,21.4,404.4C21.4,404.4,21.4,404.4,21.4,404.4
		C21.4,404.4,21.4,404.4,21.4,404.4z M21.4,404.4C21.4,404.4,21.4,404.4,21.4,404.4L21.4,404.4L21.4,404.4L21.4,404.4
		C21.4,404.4,21.4,404.4,21.4,404.4C21.4,404.4,21.4,404.4,21.4,404.4L21.4,404.4C21.4,404.4,21.4,404.4,21.4,404.4z M21.1,404.5
		L21.1,404.5L21.1,404.5L21.1,404.5z M20.2,406.9L20.2,406.9c0,0-0.1,0.1-0.1,0.2c0,0,0,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0-0.2,0-0.3,0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0.1-0.2c0,0,0.1-0.1,0.1-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.2,0.1,0.4,0.1,0.5,0C20.2,406.8,20.2,406.9,20.2,406.9z M20.1,407.8c0.1,0,0.2-0.1,0.2-0.2
		c0,0.1,0,0.2,0,0.3c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.3c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0
		c-0.1,0-0.1,0-0.2,0.1c0-0.1,0-0.2-0.1-0.3c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0C20,407.9,20.1,407.8,20.1,407.8z
		 M29,409.1c0.1,0.1,0.1,0.2,0.2,0.3c0,0,0,0.1,0.1,0.1c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0,0.2,0.1,0.2c0,0.1,0.1,0.2,0.1,0.3c0.1,0.2,0.2,0.5,0.2,0.7c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c-0.1-0.2-0.2-0.3-0.2-0.5c-0.1-0.2-0.2-0.4-0.2-0.6c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.3
		c0,0.1,0.1,0.2,0.1,0.3c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1-0.1-0.2-0.3-0.2-0.4c0-0.1-0.1-0.2-0.1-0.3c0-0.1,0-0.1-0.1-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1l0,0l0,0v0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.3
		c0,0.1,0.1,0.2,0.1,0.3c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.2
		c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0.1,0.2
		c0,0.1,0,0.2,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.2,0.1,0.3,0.1,0.5c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.3,0,0.4c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0.1,0.3
		c0,0-0.1,0-0.1,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0v0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c-0.1,0-0.2,0.1-0.2,0.1c0,0,0,0,0,0.1c0,0,0,0.1-0.1,0.1
		c0,0.1-0.1,0.1-0.1,0.2l0,0l0,0v0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1-0.1,0.1c0,0,0,0.1,0,0.1
		c0,0,0,0.1-0.1,0.1c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1
		c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.1-0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0.1c0,0-0.1,0-0.1-0.1c-0.1-0.1-0.2-0.2-0.3-0.2c0,0-0.1,0-0.1-0.1
		c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.3-0.3c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0-0.2,0-0.3,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.1-0.2-0.2v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1l0,0h0l0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0-0.1-0.2-0.1-0.2-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0h0l0,0c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0v0c0,0,0,0,0,0h0v0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0-0.2,0c0,0,0-0.1-0.1-0.1c-0.1-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0h0l0,0c0,0,0,0,0,0
		c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0.1,0.2c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0-0.1,0-0.1,0.1c0,0-0.1-0.1-0.1-0.1l-0.2-0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.2,0.1c-0.1,0-0.1,0.1-0.2,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0c-0.1,0-0.2,0-0.3,0c0,0,0,0,0,0
		c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0h0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.3
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0-0.1-0.1-0.1-0.1-0.2c0,0,0-0.1,0-0.1h0c0-0.1-0.1-0.1-0.1-0.2c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0h0c0-0.1-0.1-0.2-0.1-0.3c0,0,0-0.1-0.1-0.2c0,0,0-0.1,0-0.1
		c0-0.1-0.1-0.2-0.2-0.3l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0-0.1,0-0.2,0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0
		c0-0.1,0-0.3,0-0.4l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.1
		c0-0.1,0.1-0.3,0.1-0.4l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1,0-0.1,0.1-0.2c0-0.1,0-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0.1-0.2,0.1-0.2c0-0.1,0.1-0.1,0.1-0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0h0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0-0.1,0.1-0.2,0.1-0.2c0-0.1,0.1-0.2,0.1-0.2c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1-0.1-0.1-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1-0.1,0.1
		c0,0.1-0.1,0.1-0.1,0.2c-0.1,0.1-0.1,0.2-0.2,0.3c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1c0-0.1,0.1-0.2,0.1-0.2
		c0-0.1,0.1-0.2,0.1-0.2c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.1c0,0,0,0,0,0c-0.1,0.1-0.1,0.3-0.2,0.4c-0.1,0.1-0.1,0.3-0.2,0.4
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.2,0.1-0.4,0.2-0.6c0-0.1,0.1-0.2,0.1-0.3
		c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0.1-0.1,0.2-0.2,0.3-0.3
		c0.4-0.4,1-0.6,1.6-0.8c0.4-0.1,0.8-0.1,1.2,0c0.2,0,0.4,0.1,0.6,0.1c0.1,0,0.2,0.1,0.3,0.1c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0.7,0.3,1.4,0.7,2.1,1.2c0.4,0.3,0.8,0.7,1.1,1.1c0.2,0.2,0.3,0.4,0.5,0.6c0.1,0.1,0.2,0.2,0.2,0.3
		C29,409,29,409,29,409.1C29,409.1,29,409.1,29,409.1C29,409.1,29,409.1,29,409.1z M30.1,411.5c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0
		c0,0.1-0.1,0.1-0.1,0.2c-0.1-0.1-0.1-0.1-0.2-0.2c0,0,0,0,0,0c0,0-0.1-0.1-0.2-0.1c0-0.1,0-0.2,0-0.3c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0-0.1,0.1-0.1,0-0.2c0.1,0.1,0.2,0.2,0.2,0.3C30,411.4,30.1,411.4,30.1,411.5C30.1,411.5,30.1,411.5,30.1,411.5z M30,410.2
		c0.2,0.1,0.3,0.2,0.5,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0.1,0,0.1,0.1,0.1,0.2c0,0.1,0.1,0.2,0.1,0.3c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1
		c-0.1-0.1-0.2-0.2-0.3-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1
		c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0
		C30,410.3,30,410.3,30,410.2z M29.6,409.6c0.1,0.1,0.2,0.1,0.4,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0.1,0.1,0.2,0.1,0.2,0.2c0.1,0.1,0.1,0.2,0.2,0.3c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0-0.1-0.1-0.1-0.1l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0v0c0,0,0,0,0,0l0,0v0c0,0,0,0,0,0
		c-0.2-0.1-0.4-0.3-0.6-0.5C29.8,409.9,29.7,409.8,29.6,409.6C29.6,409.6,29.6,409.6,29.6,409.6z M29.1,407.3
		C29.1,407.3,29.1,407.3,29.1,407.3C29.1,407.3,29.1,407.3,29.1,407.3C29.1,407.3,29.1,407.3,29.1,407.3z M28.8,407
		C28.8,407,28.8,407,28.8,407L28.8,407C28.8,407,28.8,407,28.8,407C28.8,407,28.8,407,28.8,407C28.8,407,28.8,407,28.8,407
		C28.8,407,28.8,407,28.8,407z M28.7,407C28.7,407,28.7,407,28.7,407C28.7,407,28.7,407,28.7,407C28.7,407,28.7,407,28.7,407z
		 M32.4,411.8C32.4,411.8,32.4,411.8,32.4,411.8C32.4,411.8,32.4,411.8,32.4,411.8C32.4,411.8,32.4,411.8,32.4,411.8
		c0.1,0,0.1-0.1,0.1-0.2c0,0.1,0,0.3,0,0.4c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0.1-0.1,0.1-0.2,0.2c0,0-0.1,0-0.1,0.1c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.1,0.1c0-0.1,0-0.2,0-0.3
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0-0.1,0.1-0.2,0.1-0.2c0,0,0,0,0,0
		c0.1,0,0.1,0,0.2-0.1C32.3,411.9,32.3,411.9,32.4,411.8C32.4,411.9,32.4,411.8,32.4,411.8z M32.8,412.7c0,0.1,0,0.2-0.1,0.3
		c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0s0,0,0,0h0l0,0c0,0,0,0-0.1,0c0,0-0.1,0.1-0.1,0.1c-0.1,0-0.1,0.1-0.2,0.1
		c0,0,0,0,0,0l0,0l0,0c-0.1,0-0.1,0.1-0.1,0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.2,0.1-0.3,0.2-0.4c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0.1,0,0.2,0,0.3,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.1-0.1
		C32.8,412.5,32.8,412.6,32.8,412.7z M32.4,415.7C32.4,415.8,32.4,415.8,32.4,415.7C32.4,415.8,32.4,415.8,32.4,415.7
		C32.4,415.8,32.4,415.7,32.4,415.7z M31.4,417.8C31.4,417.8,31.4,417.8,31.4,417.8C31.4,417.8,31.4,417.8,31.4,417.8L31.4,417.8z
		 M31.4,417.8C31.3,417.8,31.3,417.8,31.4,417.8c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1c0,0-0.1,0-0.1-0.1
		c-0.1,0-0.1-0.1-0.2-0.1v0c0,0,0,0,0,0c-0.4-0.2-0.8-0.5-1.2-0.6c0,0,0,0,0,0c0,0,0,0,0,0c-0.4-0.2-0.8-0.3-1.2-0.4c0,0,0,0,0,0
		l0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.1,0.2-0.2,0.3-0.4c0.4,0.1,0.8,0.2,1.2,0.4c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0.1,0.1,0.2,0.1,0.3,0.2
		c0.2,0.1,0.4,0.2,0.6,0.4l0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.2,0.1,0.3,0.2,0.5,0.2c0.1,0,0.2,0.1,0.3,0.1
		c0,0.1-0.1,0.2-0.1,0.2C31.4,417.7,31.4,417.7,31.4,417.8C31.4,417.8,31.4,417.8,31.4,417.8z M30.7,418.2c0,0.1,0,0.1,0,0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.2c-0.1,0-0.2,0-0.4,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1
		C30.5,418.3,30.6,418.2,30.7,418.2C30.7,418.2,30.7,418.2,30.7,418.2C30.7,418.2,30.7,418.2,30.7,418.2z M23.5,418.6
		C23.5,418.6,23.5,418.6,23.5,418.6C23.5,418.6,23.5,418.6,23.5,418.6C23.5,418.6,23.5,418.6,23.5,418.6
		C23.5,418.6,23.5,418.6,23.5,418.6C23.5,418.6,23.6,418.6,23.5,418.6C23.6,418.6,23.6,418.6,23.5,418.6
		C23.6,418.6,23.6,418.6,23.5,418.6l0.3,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.2,0,0.3,0.1c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0.4,0,0.7,0.1,1.1,0.1c0,0,0,0,0.1,0c0.1,0,0.2,0,0.2,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0.1c0,0-0.1,0-0.1,0c-0.4,0-0.7,0-1.1,0
		c-0.4,0-0.8-0.1-1.2-0.2c0,0-0.1,0-0.1,0C23.6,418.7,23.6,418.6,23.5,418.6C23.5,418.6,23.5,418.6,23.5,418.6z M19,413.5
		C19,413.5,19,413.5,19,413.5c-0.1,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0l-0.1-0.2c0-0.1-0.1-0.2-0.1-0.3
		c0.1,0.1,0.2,0.1,0.3,0.1c0.2,0.1,0.3,0.1,0.5,0.1v0h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0l0,0v0c0.2,0,0.4,0.1,0.6,0.1
		c0.1,0,0.2,0,0.3,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.4,0.1,0.8,0.3,1.2,0.5
		c0.1,0.2,0.2,0.4,0.3,0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c-0.1,0-0.2-0.1-0.3-0.1
		v0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1c-0.1,0-0.1,0-0.2,0v0l0,0
		c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0v0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0
		c-0.1,0-0.2,0-0.2,0c0,0-0.1,0-0.1,0v0c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0h0l0,0v0c-0.1,0-0.2,0-0.3,0
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0C19.1,413.6,19.1,413.6,19,413.5z M17.9,408.3C17.9,408.3,17.9,408.3,17.9,408.3L17.9,408.3
		C17.9,408.3,17.9,408.3,17.9,408.3z M20.4,407.6C20.4,407.6,20.4,407.7,20.4,407.6C20.4,407.7,20.4,407.7,20.4,407.6
		C20.4,407.7,20.4,407.7,20.4,407.6C20.4,407.6,20.4,407.6,20.4,407.6z M23.5,415C23.5,415,23.5,415,23.5,415
		C23.5,415,23.5,415,23.5,415L23.5,415z M30.1,411.7C30.1,411.7,30.1,411.7,30.1,411.7C30.1,411.7,30.1,411.7,30.1,411.7
		C30.1,411.7,30.1,411.7,30.1,411.7C30.1,411.7,30.1,411.7,30.1,411.7z M30.1,411.5C30.1,411.6,30.2,411.6,30.1,411.5
		C30.1,411.6,30.1,411.6,30.1,411.5L30.1,411.5z M30.2,411C30.2,411,30.2,411,30.2,411C30.2,410.9,30.2,410.9,30.2,411
		C30.2,411,30.2,411,30.2,411c0.1,0,0.2,0.1,0.2,0.1c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.3,0.3c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0-0.1,0-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0-0.1h0h0C30.3,411.1,30.2,411,30.2,411z M31.4,411
		c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0l0,0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1
		c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0.1c0-0.1-0.1-0.1-0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1-0.1-0.3-0.3-0.4-0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0-0.4
		c0,0,0,0,0,0c0,0.1,0,0.1,0.1,0.2C31.3,410.9,31.3,410.9,31.4,411z M30.7,418.6C30.7,418.6,30.7,418.6,30.7,418.6
		C30.7,418.6,30.7,418.6,30.7,418.6L30.7,418.6C30.7,418.6,30.7,418.6,30.7,418.6z M30.6,418c-0.1,0.1-0.2,0.1-0.3,0.2
		c-0.1,0.1-0.2,0.1-0.3,0.2c0,0,0,0,0,0c-0.1,0-0.2,0-0.3-0.1c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0.1-0.1,0.3-0.2,0.4-0.3
		c0.1,0,0.1-0.1,0.2-0.1l0.1-0.1c0,0,0.1,0,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0-0.1,0.1C30.7,417.9,30.6,418,30.6,418z M29.2,418
		c-0.1,0-0.1-0.1-0.2-0.1c0.3-0.2,0.6-0.4,0.9-0.6c0.1,0,0.2,0.1,0.2,0.1c-0.2,0.2-0.5,0.4-0.7,0.5C29.3,418,29.3,418,29.2,418
		C29.2,418,29.2,418,29.2,418C29.2,418,29.2,418,29.2,418z M28,417.1C28,417.1,28,417.1,28,417.1C28,417.1,28,417.1,28,417.1
		C28,417.1,28,417.1,28,417.1z M28.5,417.3c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1c0,0,0.1,0,0.1-0.1
		c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1l0,0v0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c-0.2,0.2-0.5,0.4-0.8,0.5c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1C28.4,417.4,28.5,417.4,28.5,417.3z M30.5,417.7
		C30.5,417.7,30.5,417.7,30.5,417.7C30.5,417.7,30.5,417.7,30.5,417.7C30.5,417.7,30.5,417.7,30.5,417.7
		C30.5,417.7,30.5,417.7,30.5,417.7C30.5,417.7,30.5,417.7,30.5,417.7z M28.1,417.2C28.1,417.2,28.1,417.2,28.1,417.2
		C28.1,417.2,28.2,417.1,28.1,417.2c0.2-0.1,0.2-0.2,0.3-0.2c0.1,0,0.1-0.1,0.2-0.1c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0v0c0,0,0,0,0,0c-0.2,0.2-0.4,0.3-0.7,0.5C28.2,417.3,28.2,417.3,28.1,417.2
		C28.2,417.2,28.2,417.2,28.1,417.2C28.1,417.2,28.1,417.2,28.1,417.2z M28,416.6C28,416.6,28,416.6,28,416.6
		C28,416.6,28.1,416.6,28,416.6c0.1,0,0.3,0,0.4,0c0,0,0.1,0,0.1,0c-0.1,0.1-0.2,0.1-0.3,0.2c-0.1,0-0.1,0.1-0.2,0.1
		c0-0.1,0-0.2,0-0.2C28,416.7,28,416.7,28,416.6z M28.7,417.7C28.7,417.7,28.7,417.7,28.7,417.7C28.7,417.7,28.7,417.7,28.7,417.7
		C28.7,417.7,28.7,417.7,28.7,417.7C28.7,417.6,28.7,417.6,28.7,417.7C28.7,417.6,28.7,417.6,28.7,417.7c0-0.1,0.1-0.2,0.2-0.2
		c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0.1,0,0.1,0.1l-0.1,0c-0.1,0-0.1,0.1-0.2,0.1c0,0-0.1,0-0.1,0.1
		c-0.1,0.1-0.2,0.1-0.3,0.2c-0.1,0-0.1,0.1-0.2,0.1C28.8,417.8,28.8,417.7,28.7,417.7C28.8,417.7,28.8,417.7,28.7,417.7
		C28.8,417.7,28.8,417.7,28.7,417.7C28.7,417.7,28.7,417.7,28.7,417.7z M30.2,417.5C30.2,417.5,30.3,417.5,30.2,417.5
		c0.1,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.3,0.2-0.6,0.4-0.9,0.6c-0.1,0-0.2-0.1-0.2-0.1
		C29.6,417.9,29.9,417.7,30.2,417.5z M31.2,417.1c-0.1,0-0.2-0.1-0.2-0.1c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.4-0.2-0.8-0.4-1.1-0.6c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c-0.4-0.2-0.8-0.3-1.1-0.4c0-0.1,0.1-0.1,0.1-0.2
		c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0.1,0,0.3,0.1,0.4,0.1c0.1,0,0.2,0.1,0.3,0.1c0.1,0,0.1,0,0.2,0.1
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0.2,0.1,0.4,0.2,0.6,0.3c0.1,0.1,0.2,0.1,0.3,0.2c0,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.3,0.1,0.5,0.3,0.8,0.3c-0.1,0.1-0.1,0.3-0.2,0.4C31.5,417.3,31.3,417.2,31.2,417.1z M31.9,416.8
		C31.9,416.8,31.8,416.7,31.9,416.8c-0.2,0-0.2,0-0.3-0.1c-0.2-0.1-0.3-0.1-0.5-0.2c-0.4-0.2-0.8-0.4-1.1-0.6c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.2-0.1-0.3-0.1c-0.1,0-0.2-0.1-0.4-0.1c-0.2-0.1-0.3-0.1-0.5-0.1c0,0,0-0.1,0.1-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0
		c0.1,0,0.3,0,0.4,0.1c0.1,0,0.2,0,0.3,0.1c0.2,0.1,0.3,0.1,0.5,0.2c0.1,0.1,0.3,0.1,0.4,0.2c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0.1,0,0.1,0.1,0.2,0.1c0.1,0.1,0.3,0.1,0.4,0.2c0.3,0.1,0.5,0.3,0.8,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0C32,416.5,32,416.6,31.9,416.8z M29.2,412.3C29.2,412.3,29.2,412.3,29.2,412.3
		C29.2,412.3,29.2,412.3,29.2,412.3C29.2,412.3,29.2,412.3,29.2,412.3z M29.4,412.7c0.1,0.1,0.3,0.2,0.5,0.4c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0.1,0.1,0.1,0.1,0.1,0.2c0.1,0.2,0.1,0.3,0.1,0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0.1c0,0,0-0.1-0.1-0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.2-0.3-0.5-0.4-0.7-0.7c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0-0.1,0-0.1,0-0.1c0-0.1-0.1-0.3-0.1-0.4C29.3,412.5,29.3,412.6,29.4,412.7z M29.4,412C29.4,412.1,29.4,412.1,29.4,412
		C29.5,412.1,29.5,412.1,29.4,412C29.5,412.1,29.5,412.1,29.4,412c0.1,0.2,0.3,0.3,0.4,0.4c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1,0.1,0.1c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0,0,0.1,0,0.1c0-0.1-0.1-0.2-0.1-0.2c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1-0.1-0.2-0.1-0.3-0.2c-0.1-0.1-0.2-0.1-0.2-0.2c-0.1-0.3-0.2-0.6-0.3-0.8C29.3,411.8,29.3,412,29.4,412z
		 M29.3,411.5C29.3,411.5,29.3,411.5,29.3,411.5C29.3,411.5,29.3,411.5,29.3,411.5c0.1,0.1,0.2,0.2,0.3,0.2c0,0,0.1,0,0.1,0.1
		c0.1,0.1,0.2,0.1,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0.1,0,0.3,0.1,0.4c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.1-0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.1-0.1-0.2-0.2c-0.2-0.1-0.3-0.3-0.3-0.5c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1-0.2-0.1-0.4-0.2-0.6C29.2,411.2,29.2,411.3,29.3,411.5C29.3,411.4,29.4,411.4,29.3,411.5C29.4,411.4,29.4,411.4,29.3,411.5
		C29.4,411.4,29.3,411.4,29.3,411.5C29.3,411.5,29.3,411.5,29.3,411.5z M29.6,411.3C29.6,411.3,29.6,411.3,29.6,411.3
		C29.6,411.3,29.6,411.3,29.6,411.3C29.6,411.3,29.6,411.3,29.6,411.3C29.6,411.3,29.6,411.3,29.6,411.3
		C29.6,411.3,29.6,411.3,29.6,411.3C29.6,411.3,29.6,411.3,29.6,411.3z M29.6,411.1C29.6,411.1,29.6,411.1,29.6,411.1L29.6,411.1
		C29.6,411.1,29.6,411.1,29.6,411.1z M29.6,411.1C29.6,411.1,29.6,411.1,29.6,411.1C29.6,411.1,29.6,411.1,29.6,411.1
		C29.6,411.1,29.6,411.1,29.6,411.1z M29.6,411.1C29.6,411.2,29.6,411.2,29.6,411.1C29.6,411.2,29.6,411.2,29.6,411.1
		C29.6,411.2,29.6,411.1,29.6,411.1C29.6,411.1,29.6,411.1,29.6,411.1z M30.8,411.2L30.8,411.2L30.8,411.2
		C30.8,411.2,30.8,411.2,30.8,411.2z M32,416.4C32,416.4,32,416.4,32,416.4C32,416.4,32,416.4,32,416.4C32,416.4,32,416.4,32,416.4z
		 M31.9,416.2L31.9,416.2L31.9,416.2L31.9,416.2L31.9,416.2z M32.2,416.3C32.2,416.3,32.2,416.3,32.2,416.3
		C32.2,416.3,32.2,416.3,32.2,416.3C32.2,416.3,32.2,416.3,32.2,416.3z M32.2,416.2C32.2,416.2,32.2,416.2,32.2,416.2L32.2,416.2
		C32.1,416.3,32.1,416.2,32.2,416.2C32.1,416.2,32.1,416.2,32.2,416.2C32.1,416.2,32.1,416.2,32.2,416.2
		C32.1,416.2,32.1,416.2,32.2,416.2C32.1,416.2,32.1,416.2,32.2,416.2l-0.1,0c0,0,0,0,0,0C32.1,416.2,32.1,416.2,32.2,416.2
		C32.2,416.2,32.2,416.2,32.2,416.2C32.2,416.2,32.2,416.2,32.2,416.2z M30.4,411.3C30.4,411.3,30.4,411.3,30.4,411.3
		C30.4,411.3,30.4,411.3,30.4,411.3C30.4,411.3,30.4,411.3,30.4,411.3z M31.4,411.8C31.4,411.8,31.4,411.8,31.4,411.8
		C31.4,411.8,31.4,411.8,31.4,411.8L31.4,411.8L31.4,411.8C31.4,411.8,31.4,411.8,31.4,411.8C31.5,411.8,31.5,411.8,31.4,411.8
		c0.1,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2
		c0,0.1,0,0.2,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0c-0.2-0.2-0.4-0.3-0.4-0.5c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		C31.3,411.6,31.3,411.7,31.4,411.8z M31.9,412.3L31.9,412.3C31.9,412.3,31.9,412.3,31.9,412.3L31.9,412.3
		C31.9,412.3,31.9,412.3,31.9,412.3z M30.5,412.3c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.2
		c0,0.1,0,0.1,0,0.2c0,0-0.1,0.1,0,0.1c0,0,0,0,0,0c-0.1-0.1-0.1-0.1-0.2-0.2c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0C30.5,412.4,30.5,412.4,30.5,412.3z
		 M31,415.7c0.1,0,0.2,0,0.3,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.1,0,0.2-0.1c0,0.1,0,0.1-0.1,0.2c0,0,0,0.1-0.1,0.1C31.2,415.9,31.1,415.8,31,415.7z M31.5,415.3c0,0,0,0.1-0.1,0.1
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0-0.1,0-0.2,0c0,0-0.2,0-0.2,0l0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0-0.1c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.3,0,0.3,0c0.1,0,0.1,0,0.2-0.1c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0C31.6,415.2,31.6,415.3,31.5,415.3z M31.9,413.1C31.9,413.1,31.8,413.1,31.9,413.1C31.8,413.1,31.8,413.1,31.9,413.1
		C31.8,413.1,31.8,413.1,31.9,413.1C31.8,413.1,31.8,413.2,31.9,413.1c-0.1,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.3-0.4c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.2,0-0.3,0-0.5
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1,0.1,0.1C31.9,413,31.9,413,31.9,413.1z M31.9,413.3c0,0.1,0,0.2-0.1,0.3c0,0.1-0.1,0.1-0.1,0.2
		c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1l0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0
		c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0-0.1,0-0.1
		c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0
		c0.1,0,0.1,0,0.2,0C31.8,413.4,31.9,413.3,31.9,413.3C31.9,413.2,31.9,413.3,31.9,413.3z M30.8,412.5
		C30.8,412.5,30.8,412.5,30.8,412.5L30.8,412.5C30.8,412.5,30.8,412.5,30.8,412.5C30.9,412.5,30.9,412.5,30.8,412.5
		c0.1,0.1,0.1,0.2,0.1,0.2c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0C30.8,412.7,30.8,412.6,30.8,412.5z M31.4,413.4L31.4,413.4
		C31.4,413.4,31.4,413.4,31.4,413.4C31.4,413.4,31.4,413.4,31.4,413.4C31.4,413.4,31.4,413.4,31.4,413.4z M31.5,413.3
		c0-0.1,0-0.1,0-0.2C31.5,413.2,31.6,413.2,31.5,413.3C31.6,413.2,31.6,413.2,31.5,413.3C31.6,413.2,31.6,413.2,31.5,413.3
		C31.6,413.2,31.6,413.2,31.5,413.3C31.6,413.2,31.6,413.2,31.5,413.3C31.6,413.2,31.6,413.2,31.5,413.3c0.1-0.1,0.1,0,0.1,0
		C31.6,413.3,31.6,413.3,31.5,413.3C31.5,413.3,31.5,413.3,31.5,413.3z M31.1,412.5L31.1,412.5C31.1,412.5,31.1,412.5,31.1,412.5
		L31.1,412.5L31.1,412.5z M31.4,413.4C31.4,413.4,31.4,413.4,31.4,413.4C31.4,413.4,31.4,413.4,31.4,413.4
		C31.4,413.4,31.4,413.4,31.4,413.4z M31.1,414.7L31.1,414.7L31.1,414.7C31.1,414.7,31.1,414.7,31.1,414.7
		C31.1,414.7,31.1,414.7,31.1,414.7z M30.2,412.7C30.2,412.7,30.2,412.7,30.2,412.7C30.2,412.7,30.2,412.7,30.2,412.7
		C30.2,412.7,30.2,412.7,30.2,412.7z M30.3,414.4C30.3,414.4,30.3,414.4,30.3,414.4L30.3,414.4L30.3,414.4c0-0.2,0-0.3,0-0.5
		c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.3,0.4c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0.1,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0.1-0.1,0.1c0-0.1-0.1-0.2-0.1-0.2c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0C30.5,414.8,30.3,414.6,30.3,414.4L30.3,414.4z M31.3,414.1C31.3,414.1,31.3,414.1,31.3,414.1
		C31.3,414.1,31.3,414.1,31.3,414.1L31.3,414.1C31.3,414.1,31.3,414.1,31.3,414.1z M31.2,413.5C31.2,413.5,31.2,413.5,31.2,413.5
		C31.2,413.5,31.2,413.5,31.2,413.5z M31,413.4C31,413.4,31,413.4,31,413.4C31,413.4,31,413.4,31,413.4C31,413.5,31,413.5,31,413.4
		c0,0.1,0,0.1,0,0.2c0,0.1,0,0.3,0,0.4c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1
		c0,0,0-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0l0,0
		c-0.1-0.1-0.1-0.1-0.2-0.2c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0-0.1c-0.1-0.2-0.2-0.4-0.2-0.6c0,0,0,0,0,0C30.4,413,30.8,413.2,31,413.4z
		 M30.3,413.2c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.2,0.3c0.2,0.3,0.4,0.6,0.3,0.9
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0-0.1-0.1-0.1-0.1
		c0,0-0.1-0.1-0.1-0.1c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0-0.1,0-0.2,0-0.2
		C30.3,413.4,30.3,413.3,30.3,413.2z M31.6,415C31.6,415,31.6,414.9,31.6,415C31.6,414.9,31.6,414.9,31.6,415
		C31.6,414.9,31.6,415,31.6,415z M31.7,414.2c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.1-0.2,0.1-0.3,0.2
		c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.3,0.1-0.4c0.1-0.1,0.2-0.1,0.2-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0.1,0,0.2-0.1,0.3-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0.1,0,0.1-0.1,0.2-0.2c0,0,0,0,0,0
		C31.8,414,31.8,414.1,31.7,414.2z M30.1,415L30.1,415C30.1,415,30.1,415,30.1,415L30.1,415C30.1,415,30.1,415,30.1,415z
		 M30.3,415.3c0,0,0-0.1-0.1-0.1c0,0,0,0,0-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0-0.3c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1
		c0,0,0,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c-0.1,0-0.1-0.1-0.2-0.1C30.4,415.4,30.3,415.3,30.3,415.3z
		 M31.7,414.8c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0.1c-0.1,0.1-0.2,0.1-0.3,0.1c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0.1-0.2,0.1-0.3,0.3-0.3c0,0,0,0,0,0c0.1,0,0.1,0,0.2-0.1
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		C31.8,414.6,31.7,414.7,31.7,414.8z M31.1,411.5C31.2,411.5,31.2,411.5,31.1,411.5C31.2,411.5,31.2,411.5,31.1,411.5
		C31.2,411.5,31.2,411.5,31.1,411.5z M31.1,412.6c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1
		c0,0.1,0.1,0.2,0.1,0.4c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c-0.1-0.1-0.2-0.3-0.3-0.4c0,0,0-0.1,0-0.1c0-0.1,0.1-0.1,0.1-0.1
		C31,412.8,31.1,412.7,31.1,412.6z M30.6,412.2L30.6,412.2L30.6,412.2C30.6,412.2,30.6,412.2,30.6,412.2L30.6,412.2
		C30.6,412.2,30.6,412.2,30.6,412.2z M30.1,415.2c0,0,0,0.1,0.1,0.1C30.2,415.3,30.1,415.3,30.1,415.2
		C30.1,415.3,30.1,415.2,30.1,415.2z M31.9,413.9C31.9,413.9,31.9,413.9,31.9,413.9C31.9,413.9,31.9,413.9,31.9,413.9
		C31.9,413.9,31.9,413.9,31.9,413.9z M31.7,415.2C31.7,415.2,31.7,415.2,31.7,415.2C31.7,415.2,31.7,415.2,31.7,415.2
		C31.7,415.2,31.7,415.2,31.7,415.2C31.7,415.2,31.7,415.2,31.7,415.2z M31.8,414.5L31.8,414.5L31.8,414.5
		C31.8,414.5,31.8,414.5,31.8,414.5C31.8,414.5,31.8,414.5,31.8,414.5z M30.8,411.8L30.8,411.8C30.8,411.8,30.8,411.9,30.8,411.8
		c0.1,0.1,0.2,0.2,0.2,0.2c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0l0,0h0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0-0.1-0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1l0,0v0v0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1,0-0.2,0-0.3C30.6,411.7,30.7,411.8,30.8,411.8z M29.9,412.4C29.9,412.4,29.9,412.4,29.9,412.4
		C29.9,412.4,29.9,412.4,29.9,412.4C29.9,412.4,29.9,412.4,29.9,412.4z M29.3,413.1C29.3,413.1,29.3,413.1,29.3,413.1
		C29.3,413.1,29.3,413.1,29.3,413.1C29.3,413.1,29.3,413.1,29.3,413.1C29.3,413.1,29.3,413.1,29.3,413.1z M29.4,413.8
		c0.1,0.2,0.3,0.3,0.5,0.5c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0
		c-0.1-0.1-0.2-0.2-0.3-0.3c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0-0.1-0.1-0.1-0.1-0.2c0-0.1,0-0.3,0-0.4C29.3,413.7,29.3,413.8,29.4,413.8z M29.9,415
		C29.9,415,29.9,415,29.9,415C30,415,30,415,29.9,415C29.9,415,29.9,415,29.9,415C29.9,415.1,29.9,415.1,29.9,415
		C29.9,415.1,29.9,415.1,29.9,415C29.9,415.1,29.9,415.1,29.9,415c0,0.1,0.1,0.1,0.1,0.2c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1-0.1
		c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0-0.1-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1-0.1-0.2
		c0-0.1,0-0.2-0.1-0.3C29.5,414.6,29.8,414.8,29.9,415z M31.2,410.7L31.2,410.7C31.2,410.7,31.2,410.7,31.2,410.7
		C31.2,410.7,31.2,410.7,31.2,410.7C31.2,410.7,31.2,410.7,31.2,410.7C31.2,410.7,31.2,410.7,31.2,410.7z M31.1,410.8
		c0,0.1,0,0.1,0,0.2c0,0.1,0,0.2,0,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0.1-0.1,0.1-0.1c0,0,0,0,0,0C31,410.9,31.1,410.9,31.1,410.8z
		 M30.9,411.8C30.9,411.8,30.9,411.8,30.9,411.8L30.9,411.8L30.9,411.8L30.9,411.8C30.9,411.8,30.9,411.8,30.9,411.8z M30.2,412.3
		C30.2,412.3,30.2,412.3,30.2,412.3C30.2,412.3,30.2,412.3,30.2,412.3C30.2,412.3,30.2,412.3,30.2,412.3z M29.3,413.1
		C29.3,413.1,29.3,413.1,29.3,413.1C29.3,413.1,29.3,413.1,29.3,413.1C29.3,413.1,29.3,413.1,29.3,413.1
		C29.3,413.1,29.3,413.1,29.3,413.1C29.3,413.1,29.3,413.1,29.3,413.1C29.3,413.1,29.3,413.1,29.3,413.1c0.1,0.2,0.3,0.3,0.4,0.4
		c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.1,0.3c0,0.1,0,0.2,0,0.2
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0l0,0c-0.1-0.1-0.3-0.2-0.4-0.3c0,0-0.1-0.1-0.1-0.1
		c0,0,0-0.1,0-0.1c0-0.2-0.1-0.3-0.1-0.5C29.3,413.2,29.3,413.1,29.3,413.1C29.3,413.1,29.3,413.1,29.3,413.1z M29.2,413.6
		C29.2,413.6,29.2,413.6,29.2,413.6C29.2,413.6,29.2,413.6,29.2,413.6L29.2,413.6C29.2,413.6,29.2,413.6,29.2,413.6z M31.9,414.7
		C31.9,414.7,31.9,414.7,31.9,414.7L31.9,414.7C31.9,414.7,31.9,414.7,31.9,414.7z M32,412.4L32,412.4C32,412.4,32,412.4,32,412.4
		C32,412.4,32,412.4,32,412.4z M30.4,411.3c0,0.1,0,0.2,0.1,0.3c0,0.1,0,0.2,0,0.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1c0,0-0.1,0-0.1,0.1c0,0,0,0-0.1,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1,0-0.1,0-0.2c0,0,0,0,0-0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0-0.1,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0C30.3,411.5,30.4,411.4,30.4,411.3z M29.4,409.7L29.4,409.7
		C29.3,409.7,29.3,409.7,29.4,409.7C29.3,409.7,29.4,409.7,29.4,409.7C29.4,409.7,29.4,409.7,29.4,409.7z M29.8,411
		C29.8,411,29.7,411,29.8,411C29.7,411,29.7,411,29.8,411C29.7,411,29.7,410.9,29.8,411C29.7,410.9,29.7,410.9,29.8,411L29.8,411
		C29.7,411,29.8,411,29.8,411z M29.5,411.3C29.5,411.3,29.5,411.3,29.5,411.3L29.5,411.3C29.5,411.3,29.5,411.3,29.5,411.3z
		 M29.2,414.9C29.2,414.9,29.2,414.9,29.2,414.9C29.2,414.9,29.2,414.9,29.2,414.9C29.3,414.9,29.3,414.9,29.2,414.9
		C29.3,414.9,29.3,414.9,29.2,414.9C29.3,414.9,29.3,414.9,29.2,414.9C29.3,414.9,29.3,414.9,29.2,414.9c0.1,0,0.1,0,0.1,0.1
		c0,0,0,0,0,0h0c0,0,0,0,0,0c0,0,0,0,0,0l0,0h0c0,0,0,0,0,0c0,0-0.1,0-0.1,0C29.3,415,29.3,415,29.2,414.9
		C29.2,414.9,29.2,414.9,29.2,414.9C29.2,414.9,29.2,414.9,29.2,414.9C29.2,414.9,29.2,414.9,29.2,414.9z M28.6,415.5
		C28.6,415.5,28.6,415.5,28.6,415.5L28.6,415.5C28.6,415.5,28.6,415.5,28.6,415.5z M27.1,418.5C27.1,418.5,27.2,418.5,27.1,418.5
		C27.2,418.5,27.2,418.5,27.1,418.5L27.1,418.5C27.1,418.5,27.1,418.5,27.1,418.5C27.1,418.5,27.1,418.5,27.1,418.5
		c-0.1,0-0.3,0.1-0.4,0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0.1,0,0.1,0,0.2-0.1c0,0,0,0,0,0C27,418.5,27.1,418.5,27.1,418.5
		C27.1,418.5,27.1,418.5,27.1,418.5C27.1,418.5,27.1,418.5,27.1,418.5z M22.6,417.2c0.3,0.3,0.6,0.5,0.9,0.7c-0.1,0-0.1,0-0.2,0
		c-0.3-0.2-0.5-0.4-0.8-0.7C22.5,417.2,22.6,417.2,22.6,417.2C22.6,417.2,22.6,417.2,22.6,417.2z M23.1,414.8
		C23.1,414.8,23.2,414.8,23.1,414.8c0.2,0.2,0.3,0.2,0.3,0.3c-0.2,0-0.5-0.1-0.7-0.1l0,0c0,0,0.1-0.1,0.1-0.1
		C23,414.9,23,414.8,23.1,414.8z M23,417C23,417,23,417,23,417C23,417,23,417,23,417C23,417,23,417,23,417C23,417,23,417,23,417z
		 M23.8,417.1C23.8,417.1,23.8,417.1,23.8,417.1C23.8,417.1,23.8,417.1,23.8,417.1c0.1,0,0.1,0,0.1,0.1c0.1,0,0.2,0.1,0.2,0.1
		c0.1,0.1,0.3,0.1,0.4,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1-0.1-0.1-0.1l0,0h0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0v0l0,0l0,0v0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0
		c0-0.1,0-0.1,0-0.2c0-0.1,0-0.1,0-0.2C23.6,417.1,23.7,417.1,23.8,417.1z M24.6,417.5C24.6,417.5,24.6,417.5,24.6,417.5
		C24.7,417.5,24.7,417.5,24.6,417.5C24.7,417.5,24.7,417.5,24.6,417.5z M23.4,417.1C23.3,417.1,23.3,417.1,23.4,417.1
		C23.3,417,23.3,417,23.4,417.1L23.4,417.1z M23.4,417.3L23.4,417.3c0,0.1,0,0.1,0,0.1c-0.1-0.1-0.2-0.1-0.2-0.2
		c-0.1-0.1-0.1-0.1-0.2-0.2c0,0,0.1,0,0.1,0C23.2,417.1,23.3,417.2,23.4,417.3z M23.8,417.5C23.8,417.5,23.8,417.5,23.8,417.5
		C23.8,417.5,23.8,417.5,23.8,417.5C23.8,417.5,23.8,417.5,23.8,417.5C23.8,417.5,23.8,417.5,23.8,417.5z M25.5,417.8
		C25.5,417.8,25.5,417.8,25.5,417.8C25.5,417.8,25.5,417.8,25.5,417.8L25.5,417.8C25.5,417.8,25.5,417.8,25.5,417.8
		C25.5,417.8,25.5,417.8,25.5,417.8L25.5,417.8C25.5,417.8,25.5,417.8,25.5,417.8z M26.8,418.3C26.8,418.3,26.8,418.3,26.8,418.3
		C26.8,418.3,26.8,418.3,26.8,418.3C26.8,418.3,26.8,418.3,26.8,418.3z M26.3,418C26.3,418,26.3,418,26.3,418
		C26.3,418,26.3,418,26.3,418C26.3,418,26.3,418,26.3,418C26.3,418,26.3,418,26.3,418C26.3,418,26.3,418,26.3,418
		c0.1,0,0.2,0.1,0.4,0.2c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0-0.1-0.1-0.1-0.1c-0.2-0.1-0.4-0.1-0.6-0.2v0c-0.1,0-0.3,0-0.3-0.2
		c0-0.1,0-0.2,0-0.2c0.1,0,0.3,0,0.4,0.1c0.1,0,0.2,0,0.2,0.1C26.2,418,26.2,418,26.3,418z M25.5,417.7
		C25.4,417.7,25.4,417.7,25.5,417.7C25.4,417.7,25.4,417.7,25.5,417.7C25.4,417.7,25.4,417.7,25.5,417.7
		C25.4,417.7,25.4,417.7,25.5,417.7C25.4,417.7,25.4,417.7,25.5,417.7C25.4,417.7,25.4,417.7,25.5,417.7
		C25.4,417.7,25.4,417.7,25.5,417.7C25.4,417.7,25.4,417.7,25.5,417.7c0,0.1,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c0,0,0,0,0.1,0.1c0,0,0.1,0,0.1,0.1c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.3,0.1
		c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0.1-0.1,0.2-0.2,0.2c-0.1,0-0.1,0-0.2,0c0,0-0.1-0.1-0.1,0
		c-0.2-0.1-0.5-0.3-0.7-0.4c0,0,0,0,0,0v0c0,0,0,0,0,0v0c-0.1,0-0.2-0.1-0.3-0.1c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c-0.1,0-0.3,0-0.4,0c-0.1,0-0.2,0-0.2,0c0,0-0.1,0-0.1,0
		c-0.1,0-0.3-0.1-0.4-0.2c0,0-0.1-0.1-0.1-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0-0.1,0-0.1,0.1-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0,0.2,0.1,0.2,0.1c0,0,0,0,0,0v0c0,0,0,0,0,0c0.1,0.1,0.3,0.1,0.4,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1-0.1-0.2c0-0.2-0.1-0.4-0.1-0.6c0-0.1,0-0.2,0-0.3
		c0,0,0,0,0,0c0.1,0,0.2,0,0.4,0.1c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0v0l0,0v0c0.1,0,0.2,0.1,0.3,0.1
		c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0.2,0,0.3-0.1,0.5c0,0,0,0,0,0C25.5,417.5,25.5,417.6,25.5,417.7z M24.8,416
		l0,0.3c0,0,0,0,0,0c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0-0.1,0-0.1,0-0.2c0-0.1,0-0.1,0-0.2c0,0,0-0.1,0-0.1
		c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0,0,0,0,0.1,0C24.7,415.7,24.8,415.8,24.8,416z M24.5,416.4
		C24.5,416.4,24.5,416.4,24.5,416.4C24.5,416.4,24.5,416.4,24.5,416.4C24.5,416.4,24.5,416.4,24.5,416.4
		C24.5,416.4,24.5,416.4,24.5,416.4z M24.3,415.5C24.3,415.5,24.3,415.5,24.3,415.5C24.3,415.5,24.3,415.5,24.3,415.5
		C24.3,415.5,24.3,415.5,24.3,415.5z M25.4,415.8C25.4,415.8,25.4,415.8,25.4,415.8C25.4,415.8,25.4,415.8,25.4,415.8
		c0.1,0,0.2,0.1,0.3,0.1c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0h0c0,0,0,0,0,0v0h0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0.1,0,0.1,0,0.2c0,0.1,0,0.1,0,0.2c0,0.1,0,0.1,0,0.2
		c-0.1-0.1-0.2-0.1-0.3-0.2c0-0.1,0-0.2,0-0.3C25.4,416,25.4,415.9,25.4,415.8z M22.9,417.1C22.9,417.1,22.9,417.1,22.9,417.1
		c0.1,0.1,0.2,0.2,0.3,0.3c0.1,0.1,0.2,0.1,0.2,0.2c0,0.1,0,0.1,0.1,0.2c-0.2-0.2-0.5-0.4-0.7-0.6C22.8,417.1,22.8,417.1,22.9,417.1
		z M27.2,418.8c-0.2,0-0.4,0.1-0.5,0.1c0,0,0-0.1,0-0.1c0.2,0,0.4-0.1,0.6-0.1c0,0,0.1,0.1,0.1,0.1
		C27.3,418.8,27.2,418.8,27.2,418.8z M27,416.2C27,416.2,27,416.2,27,416.2c0.1,0.1,0.1,0.2,0.2,0.3l0.1,0.2
		c-0.1-0.1-0.2-0.1-0.3-0.2c0,0-0.1-0.1-0.1-0.1c0,0,0,0-0.1,0c-0.1,0-0.2-0.1-0.3-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0
		C26.9,416.2,27,416.2,27,416.2z M26.1,415.2C26.1,415.2,26.1,415.2,26.1,415.2C26.1,415.2,26.1,415.2,26.1,415.2
		C26.1,415.2,26.1,415.2,26.1,415.2z M25.6,415.3C25.6,415.3,25.6,415.3,25.6,415.3c0,0.1,0.1,0.1,0.1,0.1c0,0,0.1,0,0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1
		c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0l0,0
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0.1,0,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0v0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1
		c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0,0-0.1,0-0.1-0.1c0,0-0.1,0-0.1,0
		c-0.1,0-0.2-0.1-0.3-0.1c0,0-0.1,0-0.1,0c-0.2-0.1-0.4-0.3-0.5-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0.1c0,0.1,0,0.2,0,0.3c0,0.1,0,0.3,0,0.4c0,0-0.1,0-0.1-0.1v0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0
		c0-0.1,0-0.3,0-0.4c0-0.1,0-0.3,0-0.4l0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0.1,0c-0.2,0-0.4,0-0.5,0c-0.1,0-0.1-0.1-0.2-0.1c-0.1-0.1-0.3-0.1-0.4-0.2c0,0-0.1,0-0.1,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0.1,0.1,0.1,0.2,0.2,0.2l0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0v0c0,0,0.1,0,0.1,0c0,0,0,0,0,0l0,0.1
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1v0c0,0,0.1,0,0.1,0.1C25.5,415.3,25.5,415.3,25.6,415.3
		C25.6,415.3,25.6,415.3,25.6,415.3C25.6,415.3,25.6,415.3,25.6,415.3C25.6,415.3,25.6,415.3,25.6,415.3
		C25.6,415.3,25.6,415.3,25.6,415.3z M24.9,414.7C24.9,414.7,24.9,414.7,24.9,414.7C24.9,414.7,24.9,414.7,24.9,414.7
		C24.9,414.7,24.9,414.7,24.9,414.7z M25.4,415.1C25.4,415.1,25.4,415.1,25.4,415.1L25.4,415.1L25.4,415.1L25.4,415.1L25.4,415.1
		L25.4,415.1z M24.5,414.9L24.5,414.9C24.5,414.9,24.5,414.9,24.5,414.9C24.5,414.9,24.5,414.9,24.5,414.9
		C24.5,414.9,24.5,414.9,24.5,414.9C24.5,414.9,24.5,414.9,24.5,414.9z M24.5,414.8L24.5,414.8C24.5,414.8,24.5,414.8,24.5,414.8
		C24.5,414.8,24.5,414.8,24.5,414.8z M19.8,414.5c-0.1-0.1-0.2-0.2-0.2-0.3c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0-0.1-0.1-0.1
		c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0.1,0.1,0.1,0.2,0.2,0.3
		c0.1,0.2,0.3,0.4,0.4,0.6c0,0,0,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c-0.1,0-0.2-0.1-0.3-0.1C20,414.8,19.9,414.6,19.8,414.5z
		 M19.7,413.7L19.7,413.7C19.7,413.7,19.7,413.7,19.7,413.7C19.7,413.7,19.7,413.7,19.7,413.7z M17.9,411.1c0,0.1,0.1,0.1,0.1,0.1
		l0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0C18,411.2,18,411.2,17.9,411.1
		C17.9,411.1,17.9,411.1,17.9,411.1z M19.9,407.2C19.9,407.2,19.9,407.2,19.9,407.2C19.9,407.2,19.9,407.2,19.9,407.2
		C19.9,407.2,19.9,407.2,19.9,407.2z M20.5,407.9C20.5,407.9,20.5,407.9,20.5,407.9C20.5,407.9,20.5,407.9,20.5,407.9
		C20.5,407.9,20.5,407.9,20.5,407.9z M20.6,408.1C20.6,408.1,20.6,408.1,20.6,408.1L20.6,408.1C20.6,408.1,20.6,408.1,20.6,408.1
		C20.6,408.1,20.6,408.1,20.6,408.1z M20.5,408.1C20.5,408.1,20.6,408.1,20.5,408.1L20.5,408.1C20.6,408.1,20.5,408.1,20.5,408.1
		C20.5,408.1,20.5,408.1,20.5,408.1z M20.6,408C20.6,408,20.6,408,20.6,408C20.6,408,20.6,408,20.6,408
		C20.6,408,20.6,407.9,20.6,408C20.6,408,20.6,408,20.6,408z M20.8,408.4C20.8,408.4,20.8,408.4,20.8,408.4
		C20.8,408.4,20.8,408.4,20.8,408.4C20.8,408.4,20.8,408.4,20.8,408.4c0.1-0.1,0.1-0.1,0.2-0.2c-0.1,0.1-0.1,0.3-0.2,0.4h0
		c0,0.2-0.1,0.2-0.3,0.3c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.1,0-0.2,0.1c0,0,0,0,0-0.1l0,0c0-0.1,0-0.3,0.1-0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0.1,0,0.1-0.1,0.2-0.1
		c0,0,0.1,0,0.1,0C20.6,408.5,20.7,408.5,20.8,408.4z M21,409.4C21,409.4,21,409.4,21,409.4C21,409.4,21,409.4,21,409.4
		C21,409.4,21,409.4,21,409.4z M20.9,409.5c0,0.1-0.1,0.2-0.1,0.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.2,0.2-0.5,0.1-0.7,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.2,0-0.3,0.1-0.4c0-0.1,0.1-0.1,0.1-0.1c0,0,0,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.3,0,0.5,0C20.8,409.6,20.9,409.5,20.9,409.5z M20.9,412C20.9,412,20.9,412,20.9,412
		C20.9,412,20.9,412,20.9,412C20.9,412,20.9,412,20.9,412C20.9,412,20.9,412,20.9,412C20.8,412,20.8,412,20.9,412
		C20.8,412,20.8,412,20.9,412L20.9,412C20.8,412,20.9,411.9,20.9,412C20.9,411.9,20.9,411.9,20.9,412C20.9,412,20.9,412,20.9,412
		C20.9,412,20.9,412,20.9,412z M18.9,406.4C18.9,406.4,18.9,406.4,18.9,406.4C18.9,406.4,18.9,406.4,18.9,406.4
		C18.9,406.4,18.9,406.4,18.9,406.4z M19.5,408.1C19.5,408.1,19.5,408.1,19.5,408.1C19.5,408.1,19.5,408.1,19.5,408.1
		C19.5,408.1,19.5,408.1,19.5,408.1C19.5,408.2,19.5,408.2,19.5,408.1c-0.1,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0,0
		C19.4,408.2,19.4,408.2,19.5,408.1c-0.1,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0-0.1,0-0.1,0.1
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0
		c0-0.1,0-0.1,0-0.2c0,0,0.1-0.1,0.1-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0
		C19.5,407.9,19.5,408,19.5,408.1C19.5,408.1,19.5,408.1,19.5,408.1L19.5,408.1z M20.2,409C20.2,409,20.2,409,20.2,409
		C20.2,409,20.2,409,20.2,409C20.2,409,20.2,409,20.2,409C20.2,409,20.2,409,20.2,409z M20.8,411.7c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1-0.1
		c-0.1,0-0.2-0.1-0.3-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.2-0.1,0.5-0.1,0.7-0.2C20.9,411.5,20.8,411.6,20.8,411.7z
		 M18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0-0.1,0.1-0.2c0,0,0,0,0,0
		c0,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0v0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.2-0.1,0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.1-0.3,0.1-0.4,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		C18.3,407.8,18.3,407.8,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9
		C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9
		C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9z M18.2,407.5L18.2,407.5
		C18.2,407.5,18.2,407.5,18.2,407.5C18.2,407.5,18.2,407.5,18.2,407.5L18.2,407.5z M19.3,408.4C19.3,408.4,19.3,408.4,19.3,408.4
		C19.3,408.4,19.3,408.4,19.3,408.4C19.3,408.4,19.3,408.4,19.3,408.4C19.3,408.4,19.3,408.4,19.3,408.4
		C19.3,408.4,19.3,408.4,19.3,408.4C19.3,408.4,19.3,408.4,19.3,408.4C19.3,408.4,19.3,408.4,19.3,408.4
		C19.4,408.4,19.4,408.4,19.3,408.4C19.4,408.4,19.4,408.4,19.3,408.4C19.4,408.4,19.4,408.4,19.3,408.4
		C19.4,408.4,19.4,408.4,19.3,408.4C19.4,408.4,19.4,408.4,19.3,408.4c0.1,0.1,0.1,0.2,0.1,0.3c0,0,0-0.1-0.1-0.1
		C19.3,408.6,19.2,408.5,19.3,408.4C19.2,408.5,19.2,408.5,19.3,408.4C19.3,408.4,19.3,408.4,19.3,408.4z M19.5,408.3L19.5,408.3
		L19.5,408.3C19.5,408.3,19.5,408.3,19.5,408.3z M18.8,411.4c0,0,0-0.1-0.1-0.1c0-0.1-0.1-0.2-0.1-0.2c0,0.1,0.1,0.1,0.2,0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.3,0.2C19,411.5,18.9,411.5,18.8,411.4z M18.2,408.4
		C18.2,408.4,18.2,408.4,18.2,408.4c0.1,0.1,0.2,0.3,0.3,0.4c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.2,0.3
		c0,0,0.1,0.1,0.1,0.2c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0
		c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0-0.1-0.1-0.1-0.1-0.2
		C18.2,408.6,18.2,408.5,18.2,408.4z M18.9,408.4C18.9,408.4,18.9,408.4,18.9,408.4L18.9,408.4C18.9,408.4,18.9,408.4,18.9,408.4z
		 M18.3,408.1C18.3,408,18.4,408,18.3,408.1c0.1-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.2,0
		c0.1,0,0.1,0,0.2-0.1c0,0,0,0,0,0c0,0.1,0,0.3,0,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.1-0.2,0.1-0.3,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0s0,0,0,0
		l0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1C18.3,408.2,18.3,408.1,18.3,408.1z
		 M18.7,408.9C18.7,408.9,18.7,408.9,18.7,408.9C18.7,408.9,18.7,408.9,18.7,408.9L18.7,408.9L18.7,408.9z M18.5,408.6
		C18.5,408.6,18.5,408.6,18.5,408.6C18.5,408.6,18.5,408.6,18.5,408.6C18.5,408.6,18.5,408.6,18.5,408.6
		C18.5,408.6,18.5,408.6,18.5,408.6C18.5,408.6,18.5,408.6,18.5,408.6C18.5,408.6,18.5,408.6,18.5,408.6
		C18.5,408.6,18.5,408.6,18.5,408.6c0.1,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2C18.6,408.7,18.5,408.7,18.5,408.6z
		 M18.8,408.4C18.8,408.4,18.8,408.4,18.8,408.4C18.8,408.4,18.8,408.4,18.8,408.4L18.8,408.4z M18.3,409c0.1,0.1,0.1,0.2,0.2,0.3h0
		h0c0,0,0,0,0,0l0,0c0.1,0.1,0.2,0.2,0.3,0.4l0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0.1,0.1,0.2,0.2,0.3,0.3c0.1,0.1,0.1,0.3,0.1,0.4
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.1-0.1-0.2-0.2c-0.1-0.1-0.2-0.2-0.3-0.4
		c0,0,0-0.1,0-0.1c0-0.1,0-0.1-0.1-0.2C18.3,409.3,18.3,409.2,18.3,409C18.3,409.1,18.3,409.1,18.3,409C18.3,409,18.3,409,18.3,409z
		 M19.5,410.4C19.5,410.4,19.5,410.4,19.5,410.4C19.5,410.4,19.5,410.4,19.5,410.4C19.5,410.4,19.5,410.4,19.5,410.4
		C19.5,410.4,19.5,410.4,19.5,410.4z M19.3,410.6C19.3,410.6,19.3,410.6,19.3,410.6C19.3,410.6,19.3,410.6,19.3,410.6
		C19.3,410.6,19.3,410.6,19.3,410.6C19.3,410.6,19.3,410.6,19.3,410.6z M19.4,411.2L19.4,411.2C19.3,411.2,19.3,411.2,19.4,411.2
		C19.3,411.2,19.3,411.2,19.4,411.2C19.3,411.2,19.4,411.2,19.4,411.2z M19.9,409.9c0,0.1,0,0.1,0,0.2c0,0,0,0.1-0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2,0.1-0.2,0.2c0,0,0-0.1,0-0.1c-0.1-0.3,0.1-0.5,0.3-0.6c0.1,0,0.2-0.1,0.2-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1C19.9,409.6,19.9,409.8,19.9,409.9z M19.5,411
		C19.5,411,19.5,411,19.5,411L19.5,411C19.5,411,19.5,411,19.5,411L19.5,411c0,0-0.1,0.1-0.1,0.1c0-0.1,0-0.1-0.1-0.2
		c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0-0.1c0-0.1,0-0.2,0.1-0.2c0.1-0.1,0.2-0.1,0.3-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1-0.1,0.1-0.1c0,0.2,0,0.3,0,0.5l0,0l0,0c0,0,0,0,0,0C19.8,410.9,19.6,410.9,19.5,411z M19.9,409
		C19.9,409,19.9,409,19.9,409C19.9,409,19.9,409,19.9,409C19.9,409,19.9,409,19.9,409z M19.9,409C19.9,409,19.9,409,19.9,409
		c0,0.2,0,0.4-0.2,0.5c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c0,0,0,0-0.1,0.1c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0-0.1,0-0.3,0-0.4c0,0,0-0.1,0-0.1c0,0,0,0,0,0l0,0C19.3,409.1,19.7,409.2,19.9,409z M18.3,409.1
		C18.2,409.1,18.2,409.1,18.3,409.1C18.2,409.1,18.3,409.1,18.3,409.1C18.3,409.1,18.3,409.1,18.3,409.1z M19.3,411.5
		C19.2,411.5,19.2,411.5,19.3,411.5C19.2,411.5,19.2,411.5,19.3,411.5C19.2,411.5,19.2,411.5,19.3,411.5L19.3,411.5
		C19.2,411.5,19.2,411.5,19.3,411.5c-0.1-0.1-0.2-0.2-0.2-0.2c-0.1,0-0.1-0.1-0.2-0.1c0,0,0,0-0.1-0.1c0,0,0-0.1-0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.2-0.1-0.3-0.2-0.5c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0.1,0.1c0.1,0.1,0.1,0.2,0.2,0.2c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0.1,0,0.1C19.4,411.6,19.3,411.6,19.3,411.5
		C19.3,411.5,19.3,411.5,19.3,411.5z M19.5,411.6c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0l0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0.1,0,0.2,0,0.4c0,0.1,0,0.1,0,0.2
		c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0
		C19.7,411.6,19.6,411.6,19.5,411.6z M19.2,408.7c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0.1,0,0.1c-0.1,0-0.2,0-0.3,0.1c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.2-0.2-0.2
		c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0-0.1,0-0.2,0.1-0.3c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0.1-0.1,0.1-0.2
		C19,408.4,19.1,408.6,19.2,408.7z M19,407.1C19,407.2,19,407.2,19,407.1C19,407.2,19,407.2,19,407.1C19,407.2,19,407.1,19,407.1z
		 M18.4,409.7C18.4,409.7,18.4,409.7,18.4,409.7C18.4,409.7,18.4,409.7,18.4,409.7C18.4,409.8,18.4,409.8,18.4,409.7
		C18.4,409.8,18.4,409.8,18.4,409.7C18.4,409.8,18.4,409.8,18.4,409.7C18.4,409.8,18.4,409.8,18.4,409.7c0.1,0.1,0.1,0.2,0.2,0.3
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0.1,0.1c0.1,0.1,0.1,0.1,0.2,0.2l0,0
		c0.2,0.2,0.3,0.4,0.3,0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0-0.1-0.1c-0.1-0.1-0.1-0.1-0.2-0.2c-0.1-0.1-0.2-0.2-0.3-0.3c0,0,0-0.1,0-0.1c0-0.1,0-0.1-0.1-0.2
		C18.4,410,18.4,409.8,18.4,409.7C18.4,409.7,18.4,409.7,18.4,409.7z M18.4,410.5C18.4,410.5,18.4,410.5,18.4,410.5
		C18.4,410.5,18.4,410.5,18.4,410.5C18.4,410.5,18.4,410.5,18.4,410.5C18.4,410.5,18.4,410.5,18.4,410.5z M20,411.6
		C20,411.7,20,411.7,20,411.6C20,411.7,20,411.7,20,411.6C20,411.7,20,411.6,20,411.6z M19.7,408.7
		C19.7,408.7,19.8,408.7,19.7,408.7C19.8,408.7,19.8,408.7,19.7,408.7C19.8,408.7,19.8,408.7,19.7,408.7
		C19.8,408.7,19.8,408.7,19.7,408.7C19.8,408.7,19.8,408.7,19.7,408.7c0,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c0,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2
		C19.7,408.5,19.7,408.6,19.7,408.7z M19.2,407.2C19.2,407.2,19.2,407.2,19.2,407.2L19.2,407.2C19.2,407.1,19.2,407.1,19.2,407.2
		L19.2,407.2C19.2,407.1,19.2,407.1,19.2,407.2z M18.2,408.4L18.2,408.4L18.2,408.4L18.2,408.4z M18.5,411.1L18.5,411.1
		C18.5,411.1,18.5,411.1,18.5,411.1L18.5,411.1z M20.8,410.1C20.8,410.1,20.8,410.1,20.8,410.1C20.8,410.1,20.8,410.1,20.8,410.1
		L20.8,410.1C20.8,410.1,20.8,410.1,20.8,410.1z M20,409.5L20,409.5L20,409.5z M19.3,407.1L19.3,407.1L19.3,407.1L19.3,407.1
		L19.3,407.1z M18.4,410.2L18.4,410.2C18.4,410.2,18.4,410.2,18.4,410.2C18.4,410.2,18.4,410.2,18.4,410.2
		C18.4,410.2,18.4,410.2,18.4,410.2z M20.8,411.2C20.8,411.2,20.7,411.3,20.8,411.2C20.7,411.3,20.7,411.3,20.8,411.2
		C20.7,411.3,20.7,411.3,20.8,411.2C20.7,411.3,20.7,411.3,20.8,411.2C20.7,411.3,20.7,411.3,20.8,411.2
		C20.7,411.3,20.7,411.3,20.8,411.2C20.7,411.3,20.7,411.3,20.8,411.2c-0.1,0.1-0.1,0.1-0.1,0.1c0,0-0.1,0-0.1,0
		c-0.1,0-0.2,0-0.3,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0
		c0.2,0,0.4,0,0.5-0.1c0,0,0.1,0,0.1-0.1c0,0.1,0,0.3,0,0.4C20.8,411.1,20.8,411.2,20.8,411.2z M20.9,410.7L20.9,410.7
		C20.9,410.7,20.9,410.7,20.9,410.7C20.9,410.7,20.9,410.7,20.9,410.7C20.9,410.7,20.9,410.7,20.9,410.7z M20.7,410.6
		C20.7,410.6,20.7,410.6,20.7,410.6L20.7,410.6C20.7,410.6,20.7,410.6,20.7,410.6C20.7,410.6,20.7,410.7,20.7,410.6
		c-0.1,0.1-0.1,0.1-0.2,0.1c-0.1,0-0.3,0-0.4,0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.1,0.2c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0v0h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.2c0-0.1,0-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.2,0c0.1,0,0.3,0,0.4-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2C20.8,410.4,20.8,410.5,20.7,410.6z M20.7,409.5c-0.1,0-0.2,0-0.2,0c-0.1,0-0.2,0-0.2,0
		l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.1,0.1
		c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0-0.1,0-0.1,0.1-0.1c0,0,0,0,0,0
		c0,0,0.1,0,0.1-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0.1,0,0.3,0,0.4-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2-0.1,0.2-0.1
		C20.9,409,20.8,409.2,20.7,409.5C20.7,409.5,20.7,409.5,20.7,409.5z M19.7,407.5C19.7,407.5,19.7,407.5,19.7,407.5
		C19.7,407.5,19.7,407.5,19.7,407.5C19.7,407.5,19.7,407.5,19.7,407.5z M19.2,407.6L19.2,407.6C19.2,407.6,19.2,407.6,19.2,407.6
		L19.2,407.6C19.2,407.6,19.2,407.6,19.2,407.6z M18.1,409.2L18.1,409.2L18.1,409.2z M18,411.4C18.1,411.4,18.1,411.4,18,411.4
		L18,411.4C18.1,411.4,18.1,411.4,18,411.4C18.1,411.4,18.1,411.4,18,411.4C18.1,411.4,18.1,411.4,18,411.4
		C18.1,411.4,18.1,411.4,18,411.4c0.4,0.2,0.6,0.2,0.9,0.2c0.1,0,0.3,0,0.4,0.1c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0,0.3,0.1,0.4,0.1c0.2,0,0.3,0.1,0.5,0.2c0.1,0,0.2,0.1,0.3,0.1c0.2,0.1,0.3,0.1,0.5,0.2c0,0,0,0,0,0
		c0,0,0,0.1,0.1,0.1c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0.1,0.1,0.1c-0.2-0.1-0.3-0.2-0.5-0.2c-0.2-0.1-0.4-0.1-0.5-0.2c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0v0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.4-0.1-0.8-0.2-1.1-0.2l0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c-0.2,0-0.3-0.1-0.5-0.1
		c-0.1,0-0.2-0.1-0.3-0.1c0,0-0.1,0-0.1,0C18.2,411.7,18.1,411.6,18,411.4C18,411.4,18,411.4,18,411.4z M19.1,412.3
		C19.1,412.3,19.1,412.3,19.1,412.3C19.1,412.3,19.1,412.3,19.1,412.3C19.1,412.3,19.1,412.3,19.1,412.3
		C19.1,412.3,19.1,412.3,19.1,412.3c0.1,0,0.2,0,0.2,0c0.1,0,0.2,0,0.3,0.1c0.2,0,0.4,0.1,0.6,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0.1,0,0.1,0,0.2,0.1c0.1,0,0.2,0.1,0.3,0.1c0.1,0.1,0.3,0.1,0.4,0.2c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0
		c0,0.1,0.1,0.2,0.1,0.3c0,0.1,0.1,0.2,0.1,0.3c-0.4-0.2-0.8-0.3-1.1-0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.4-0.1-0.8-0.2-1.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.2-0.1
		c-0.1,0-0.3-0.1-0.4-0.2c-0.1-0.2-0.1-0.4-0.2-0.6C18.6,412.2,18.8,412.3,19.1,412.3z M22.1,415C22.1,415,22.1,415,22.1,415
		C22.1,415,22.1,415,22.1,415C22.1,415,22.1,415,22.1,415z M22.1,414.5c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0,0.2c-0.1-0.1-0.1-0.2-0.2-0.2
		c-0.1-0.1-0.2-0.3-0.3-0.4c0.1,0,0.1,0,0.2,0.1C21.9,414.4,21.9,414.4,22.1,414.5C22,414.4,22.1,414.5,22.1,414.5
		C22.1,414.5,22.1,414.5,22.1,414.5C22.1,414.5,22.1,414.5,22.1,414.5C22.1,414.5,22.1,414.5,22.1,414.5
		C22.1,414.5,22.1,414.5,22.1,414.5C22.1,414.5,22.1,414.5,22.1,414.5C22.1,414.5,22.1,414.5,22.1,414.5z M20.8,414
		C20.8,414,20.8,414,20.8,414c0.1,0,0.2,0,0.2,0.1c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.2,0.2,0.3,0.3,0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1
		c-0.1,0-0.1,0-0.2,0C21.3,414.7,21,414.3,20.8,414z M21.2,414.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0.2,0.3,0.4,0.6,0.6,0.8c-0.1,0-0.1,0-0.2,0C21.6,414.7,21.4,414.4,21.2,414.1z M19.7,413.8c0.1,0,0.2,0,0.2,0
		c0.3,0.4,0.6,0.8,0.9,1.3c-0.1,0-0.2,0-0.2,0C20.3,414.6,20,414.2,19.7,413.8z M20.9,415c-0.3-0.4-0.5-0.8-0.8-1.1c0,0,0,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0.3,0.4,0.6,0.8,0.8,1.2
		c-0.1,0-0.1,0-0.2,0C20.9,415.1,20.9,415,20.9,415z M21.1,414.9c-0.2-0.2-0.3-0.4-0.4-0.6c-0.1-0.1-0.1-0.2-0.2-0.3
		c0,0,0-0.1-0.1-0.1c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.2,0.3c0.1,0.1,0.1,0.2,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0-0.1,0v0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0-0.1,0-0.1,0C21.2,415,21.2,415,21.1,414.9z
		 M22.2,414.5C22.2,414.5,22.2,414.5,22.2,414.5C22.2,414.5,22.2,414.5,22.2,414.5C22.2,414.5,22.2,414.5,22.2,414.5z M21.8,413.6
		L21.8,413.6L21.8,413.6C21.8,413.6,21.8,413.6,21.8,413.6z M21.5,413L21.5,413C21.5,413,21.5,413,21.5,413L21.5,413
		C21.5,413,21.5,413,21.5,413z M20.6,408.2C20.6,408.2,20.6,408.2,20.6,408.2L20.6,408.2C20.6,408.2,20.6,408.2,20.6,408.2z
		 M20.8,406.7C20.8,406.7,20.8,406.7,20.8,406.7C20.8,406.7,20.8,406.7,20.8,406.7C20.8,406.7,20.8,406.7,20.8,406.7L20.8,406.7z
		 M20,408.1C20,408.1,20,408.1,20,408.1C20,408.1,20,408.1,20,408.1C20,408.1,20,408.1,20,408.1C20,408.1,20,408.1,20,408.1z
		 M19.8,407.5C19.8,407.5,19.8,407.5,19.8,407.5C19.8,407.4,19.8,407.4,19.8,407.5c-0.1-0.1-0.2,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0.1,0,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0v0c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0-0.1,0-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.1,0.2-0.1,0.3-0.1c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0
		C19.9,407.3,19.9,407.4,19.8,407.5C19.8,407.4,19.8,407.4,19.8,407.5z M19.3,407.1L19.3,407.1L19.3,407.1L19.3,407.1z M19.3,407.1
		L19.3,407.1L19.3,407.1C19.3,407.1,19.3,407.1,19.3,407.1z M19.1,406.7L19.1,406.7L19.1,406.7c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1,0-0.2,0-0.3c0,0,0-0.1,0-0.1C19.1,406.6,19.1,406.7,19.1,406.7L19.1,406.7C19.1,406.7,19.1,406.7,19.1,406.7z
		 M18.8,406.5c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0C18.9,406.4,18.9,406.4,18.8,406.5c0.1,0,0.1,0.2,0,0.3c0,0.1,0,0.1,0,0.2
		c0,0,0,0,0,0.1l0,0c-0.1,0.1-0.3,0.1-0.4,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0.1c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		C18.7,406.6,18.8,406.6,18.8,406.5C18.8,406.5,18.8,406.5,18.8,406.5z M17.8,410.9L17.8,410.9L17.8,410.9L17.8,410.9L17.8,410.9z
		 M22.4,417.2c0.2,0.2,0.4,0.4,0.7,0.6c-0.1,0-0.2,0-0.2-0.1c-0.2-0.2-0.4-0.3-0.6-0.5C22.3,417.2,22.3,417.2,22.4,417.2z
		 M23.8,418.9C23.8,418.9,23.8,418.9,23.8,418.9C23.8,418.8,23.8,418.8,23.8,418.9C23.8,418.8,23.8,418.8,23.8,418.9
		C23.8,418.8,23.8,418.8,23.8,418.9c0.1,0,0.2,0,0.2,0c0.1,0,0.2,0,0.3,0.1c0.2,0,0.4,0.1,0.6,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0.4,0,0.7,0.1,1,0c0.5,0,1-0.1,1.4-0.2c0.1,0.1,0.1,0.1,0.2,0.1c-0.3,0.1-0.7,0.1-1.1,0.1c-0.4,0-0.8,0-1.3,0
		c-0.2,0-0.4,0-0.6-0.1c-0.1,0-0.2,0-0.3-0.1c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0-0.2-0.1C23.9,418.9,23.9,418.9,23.8,418.9C23.9,418.9,23.8,418.9,23.8,418.9C23.8,418.9,23.8,418.9,23.8,418.9z
		 M31.9,416.2C31.9,416.2,31.9,416.2,31.9,416.2C31.9,416.2,31.9,416.2,31.9,416.2C31.9,416.2,31.9,416.2,31.9,416.2
		C31.9,416.2,31.9,416.2,31.9,416.2z M32,415.2L32,415.2C32,415.2,32,415.2,32,415.2C32,415.2,32,415.2,32,415.2z M29.3,409
		C29.3,409,29.3,409,29.3,409C29.3,409,29.3,409,29.3,409C29.3,409,29.3,409,29.3,409C29.3,409,29.3,409,29.3,409
		C29.3,409,29.3,408.9,29.3,409c-0.1-0.1-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.2,0.1,0.3,0.1v0c0,0,0,0,0,0v0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c-0.1,0-0.1-0.1-0.2-0.1c0,0-0.1,0-0.1-0.1v0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1
		c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1C29.4,409.2,29.4,409.1,29.3,409z M29,408.3L29,408.3
		C29,408.3,29,408.3,29,408.3C29,408.3,29,408.3,29,408.3c0.2,0.1,0.4,0.1,0.5,0.2l0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1
		c0.1,0.1,0.2,0.3,0.2,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1-0.1-0.2-0.1-0.2-0.2c0,0,0,0,0,0v0c0,0,0,0,0,0c-0.2-0.1-0.3-0.1-0.5-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.1-0.1-0.2-0.2c0-0.1-0.1-0.1-0.1-0.2C28.8,408.2,28.9,408.3,29,408.3z
		 M29.2,408.9C29.2,408.9,29.2,408.9,29.2,408.9L29.2,408.9C29.2,408.9,29.2,408.9,29.2,408.9z M29.9,410.9
		C29.8,410.9,29.8,410.9,29.9,410.9C29.9,410.9,29.8,410.9,29.9,410.9c0-0.1-0.1-0.2-0.1-0.2c0-0.1-0.1-0.2-0.1-0.4c0,0,0-0.1,0-0.1
		c0.1,0.2,0.1,0.3,0.2,0.5C29.8,410.8,29.8,410.9,29.9,410.9C29.9,410.9,29.9,410.9,29.9,410.9z M20.5,407.1c0,0.1-0.1,0.2-0.1,0.3
		c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0-0.1,0
		c0.1-0.2,0.2-0.5,0.3-0.7C20.5,407,20.5,407,20.5,407.1z M19.9,407.9C19.9,407.9,19.9,407.9,19.9,407.9L19.9,407.9
		C19.9,408,19.9,408,19.9,407.9L19.9,407.9c0.1,0.2,0.1,0.2,0.1,0.3c0,0,0,0,0,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0-0.1
		c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0.1-0.3
		C19.8,407.7,19.8,407.8,19.9,407.9z M20.9,405.9L20.9,405.9C20.9,405.9,20.9,405.9,20.9,405.9C20.9,405.9,20.9,405.9,20.9,405.9z
		 M20,405.9C20.1,405.9,20.1,405.9,20,405.9c0.1-0.1,0.2-0.1,0.2-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0v0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2,0.1,0.3,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.1-0.1,0.1-0.2,0.2c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0
		c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0
		c0,0,0,0,0,0c0,0,0,0,0,0C19.9,406,19.9,406,20,405.9C20,406,20,406,20,405.9C20,406,20,406,20,405.9C20,406,20,406,20,405.9
		C20,406,20,406,20,405.9C20,406,20,406,20,405.9C20,406,20,406,20,405.9C20,406,20,406,20,405.9C20,405.9,20,405.9,20,405.9
		C20,405.9,20,405.9,20,405.9z M19.5,406.5C19.5,406.5,19.5,406.5,19.5,406.5C19.5,406.5,19.5,406.5,19.5,406.5
		C19.5,406.5,19.5,406.5,19.5,406.5z M19.6,406.6L19.6,406.6c0,0-0.1,0-0.1,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0.1-0.1c0-0.1,0.1-0.1,0.2-0.1c0.1,0,0.1-0.1,0.2,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0.1,0.2,0.1,0.4,0.1c0,0,0,0,0,0.1c-0.1,0.1-0.1,0.1-0.2,0.2C20.1,406.7,19.9,406.7,19.6,406.6z M21,405.8
		C21,405.8,21,405.8,21,405.8C21,405.8,21,405.8,21,405.8C21,405.8,21,405.8,21,405.8C21,405.8,21,405.8,21,405.8
		c-0.2,0-0.3-0.1-0.5-0.1c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0.1v0c0,0,0,0,0-0.1c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.1,0.1-0.1,0.2-0.2c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.3,0,0.5,0.1c0,0,0,0,0,0c0,0,0,0,0,0v0c0.1,0,0.2,0.1,0.3,0.1c0,0-0.1,0.1-0.1,0.1c-0.1,0-0.1,0.1-0.2,0.1
		C21.1,405.8,21,405.8,21,405.8C21,405.8,21,405.8,21,405.8z M17.7,406.6C17.7,406.6,17.7,406.6,17.7,406.6L17.7,406.6
		C17.7,406.6,17.7,406.7,17.7,406.6c0.1,0.1,0.1,0.1,0.1,0.2c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0,0,0,0l0,0c0,0,0,0,0,0l0,0
		c0.1,0.1,0.1,0.2,0.1,0.3c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.2
		c0-0.1-0.1-0.1-0.1-0.2l0,0c0,0-0.1-0.1-0.1-0.2c0,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0-0.3,0-0.4C17.6,406.4,17.6,406.5,17.7,406.6
		C17.7,406.6,17.7,406.6,17.7,406.6C17.7,406.6,17.7,406.6,17.7,406.6z M17.3,407.7C17.3,407.7,17.3,407.7,17.3,407.7
		C17.3,407.7,17.3,407.7,17.3,407.7L17.3,407.7z M17.9,408.3C17.9,408.3,17.9,408.3,17.9,408.3L17.9,408.3
		C17.9,408.3,17.9,408.3,17.9,408.3c0.1,0.1,0.2,0.2,0.2,0.4c0,0,0,0,0,0c0,0.1,0,0.2,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0-0.1-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.2-0.2c0-0.1-0.1-0.1-0.1-0.2c0,0-0.1-0.1-0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0-0.1-0.1-0.1-0.1-0.2c0-0.1-0.1-0.2-0.1-0.3
		C17.5,408,17.7,408.1,17.9,408.3z M17.6,408.8C17.6,408.8,17.6,408.8,17.6,408.8C17.6,408.8,17.6,408.8,17.6,408.8
		C17.6,408.8,17.6,408.8,17.6,408.8c0,0,0.1,0.1,0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0.1,0.1,0.2,0.3,0.3,0.4c0,0.1,0,0.2,0.1,0.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0
		l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1l0,0h0c0,0,0,0,0,0c-0.2-0.2-0.4-0.4-0.5-0.6
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0-0.1-0.1-0.1-0.1-0.2c0-0.1,0-0.2-0.1-0.3C17.5,408.6,17.5,408.7,17.6,408.8z
		 M17.5,409.1C17.5,409.1,17.5,409.1,17.5,409.1c0.1,0.1,0.1,0.2,0.2,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0.1,0.1,0.2,0.2,0.3,0.3l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0.1,0.1
		c0,0,0,0.1,0.1,0.1c0,0.1,0.1,0.1,0.1,0.2c0,0.1,0,0.2,0,0.3c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c-0.1-0.1-0.1-0.1-0.2-0.2c-0.1-0.1-0.2-0.2-0.3-0.3c0,0,0-0.1,0-0.1c0-0.1-0.1-0.1-0.1-0.2
		C17.6,409.4,17.5,409.3,17.5,409.1C17.5,409.1,17.5,409.1,17.5,409.1z M17.6,409.8C17.6,409.8,17.6,409.8,17.6,409.8
		c0.1,0.1,0.1,0.2,0.2,0.2c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.1,0.1,0.2,0.2l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0.1,0.2,0.2,0.2,0.3c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0.1,0,0.1c0,0,0,0-0.1-0.1l0,0c0,0-0.1-0.1-0.1-0.1
		c-0.1-0.1-0.1-0.1-0.2-0.2c-0.1-0.1-0.2-0.2-0.3-0.3c0,0,0,0,0,0l0,0h0C17.7,410.2,17.7,410,17.6,409.8
		C17.6,409.8,17.6,409.8,17.6,409.8z M17.8,410.5C17.8,410.5,17.8,410.5,17.8,410.5C17.8,410.5,17.8,410.5,17.8,410.5
		c0.1,0,0.1,0.1,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0.1,0.1,0.1,0.1
		c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0.1,0.1c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0c-0.1,0-0.2,0-0.3-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0
		C17.8,410.7,17.8,410.6,17.8,410.5C17.7,410.5,17.8,410.5,17.8,410.5z M19.4,414.3c0-0.1,0-0.1,0-0.1c0.1,0.1,0.2,0.3,0.3,0.4
		c0.1,0.1,0.1,0.2,0.2,0.3c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c-0.1-0.1-0.3-0.1-0.4-0.2C19.4,414.5,19.4,414.4,19.4,414.3z M22.6,417.8
		C22.6,417.8,22.7,417.8,22.6,417.8L22.6,417.8c0.1,0,0.2,0.1,0.3,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0.1,0,0.2,0,0.3,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2,0,0.3,0c0.1,0,0.1,0.1,0.2,0.1v0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.3,0.1,0.5,0,0.7,0.1c0,0,0.1,0,0.1,0c-0.3,0-0.5,0-0.8-0.1c-0.2,0-0.4-0.1-0.7-0.1c-0.1,0-0.2-0.1-0.3-0.1c-0.1,0-0.1,0-0.2-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0C22.7,417.9,22.7,417.9,22.6,417.8
		C22.6,417.8,22.6,417.8,22.6,417.8z M22.9,418c0,0,0.1,0,0.1,0c0,0,0,0,0,0v0l0,0v0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.3,0.1,0.7,0.2,1,0.3c0.3,0.1,0.7,0.1,1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c-0.3,0-0.7,0-1-0.1c-0.2,0-0.4-0.1-0.7-0.1c-0.1,0-0.2,0-0.3-0.1
		c-0.1,0-0.1,0-0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0C23,418.1,23,418.1,22.9,418
		C22.9,418.1,22.9,418.1,22.9,418C22.9,418.1,22.9,418.1,22.9,418C22.9,418.1,22.9,418.1,22.9,418C22.9,418.1,22.9,418.1,22.9,418
		C22.9,418.1,22.9,418.1,22.9,418C22.9,418.1,22.8,418,22.9,418C22.8,418,22.9,418,22.9,418z M23.2,418.3
		C23.2,418.3,23.2,418.3,23.2,418.3L23.2,418.3C23.2,418.3,23.2,418.3,23.2,418.3L23.2,418.3C23.2,418.3,23.2,418.3,23.2,418.3
		c0.7,0.2,1.5,0.3,2.1,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0.1,0.1,0.1,0.1c-0.7,0-1.4-0.1-2.1-0.2c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0C23.3,418.4,23.2,418.4,23.2,418.3C23.2,418.3,23.2,418.3,23.2,418.3
		C23.2,418.3,23.2,418.3,23.2,418.3c-0.1,0-0.1,0-0.1,0C23.2,418.3,23.2,418.3,23.2,418.3z M32.3,415.9
		C32.3,415.9,32.2,415.9,32.3,415.9c-0.1,0.1-0.1,0.1-0.2,0.2c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c-0.1,0-0.2-0.1-0.2-0.1c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0.1c0,0,0,0,0,0C32.3,415.8,32.3,415.9,32.3,415.9z M32.3,415.5L32.3,415.5
		L32.3,415.5C32.3,415.5,32.3,415.5,32.3,415.5L32.3,415.5c-0.1,0.1-0.2,0.1-0.3,0.1c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0h0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0-0.1,0-0.1c0-0.1,0.1-0.1,0.1-0.2c0.1-0.1,0.1-0.1,0.2-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0h0v0c0.1,0,0.1,0,0.2-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0C32.5,415.3,32.4,415.4,32.3,415.5z M32.5,414.8c0,0,0,0.1-0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c-0.1,0-0.2,0.1-0.3,0.1c-0.1,0-0.1,0-0.2,0
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2,0-0.2c0,0,0-0.1,0.1-0.1c0,0,0,0,0.1,0
		c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2,0,0.3-0.1l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1C32.6,414.6,32.6,414.7,32.5,414.8z M32.7,414.5C32.7,414.5,32.7,414.5,32.7,414.5
		C32.7,414.5,32.7,414.5,32.7,414.5C32.7,414.5,32.7,414.5,32.7,414.5z M32.6,414.3C32.6,414.3,32.5,414.4,32.6,414.3
		c-0.2,0.2-0.4,0.3-0.6,0.3v0c0,0-0.1,0-0.1,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0.1-0.2c0.1-0.1,0.1-0.2,0.3-0.2l0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0.2,0,0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.1-0.1,0.2-0.1c0,0.1,0,0.2-0.1,0.2C32.7,414.2,32.6,414.3,32.6,414.3z M32.6,413.7C32.6,413.7,32.6,413.8,32.6,413.7
		C32.6,413.8,32.6,413.8,32.6,413.7C32.6,413.8,32.6,413.8,32.6,413.7C32.6,413.8,32.6,413.8,32.6,413.7c-0.1,0.1-0.1,0.1-0.1,0.1
		c0,0-0.1,0.1-0.1,0.1c0,0-0.1,0-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1
		c0.2-0.1,0.4,0,0.5-0.1c0,0.1,0,0.2-0.1,0.3C32.7,413.6,32.7,413.6,32.6,413.7z M32.7,412.1c0,0.1,0,0.1,0,0.2
		c0,0.1-0.1,0.2-0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0C32.6,412.4,32.7,412.2,32.7,412.1z M30.9,409.6c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.2-0.1,0.3-0.2,0.5c0,0,0,0,0,0c0,0,0,0.1,0,0.2c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1-0.1-0.1-0.1-0.2c0-0.1,0-0.1,0-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1,0.2-0.1,0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0.1,0,0.2,0.1,0.2
		C30.8,409.4,30.9,409.5,30.9,409.6z M29.5,407.5C29.5,407.5,29.5,407.5,29.5,407.5C29.5,407.5,29.5,407.5,29.5,407.5
		C29.5,407.5,29.5,407.5,29.5,407.5C29.5,407.5,29.5,407.5,29.5,407.5c0.1,0.3,0.1,0.4,0,0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0
		c-0.1-0.1-0.1-0.2-0.1-0.3c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0,0,0,0.1,0.1,0.1c0.1,0.1,0.1,0.2,0.2,0.3C29.4,407.4,29.4,407.4,29.5,407.5z M28.9,407.1C28.9,407.1,28.9,407.1,28.9,407.1
		c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1C28.8,407,28.8,407,28.9,407.1z M28.6,407
		C28.6,407,28.6,407,28.6,407C28.6,407,28.6,407,28.6,407C28.6,407,28.6,407,28.6,407C28.6,407,28.7,407,28.6,407
		c0.1,0.1,0.1,0.1,0.1,0.1c0.1,0.1,0.2,0.1,0.3,0.2c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0,0.1,0.1,0.2c-0.1-0.1-0.2-0.1-0.3-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.2,0c0,0,0,0,0-0.1
		c0,0,0-0.1-0.1-0.1c0,0,0-0.1,0-0.1c0-0.1,0-0.3-0.1-0.4C28.5,406.9,28.5,407,28.6,407z M26.6,404.8
		C26.6,404.8,26.6,404.7,26.6,404.8C26.6,404.8,26.6,404.8,26.6,404.8C26.6,404.8,26.6,404.8,26.6,404.8z M28.5,407.3L28.5,407.3
		C28.4,407.2,28.4,407.2,28.5,407.3C28.4,407.2,28.4,407.2,28.5,407.3L28.5,407.3z M28.4,407.3c0,0,0,0.1,0,0.1
		c-0.1-0.1-0.2-0.2-0.3-0.3c0,0,0.1,0.1,0.1,0.1C28.3,407.2,28.4,407.3,28.4,407.3z M28.7,407.7C28.7,407.7,28.7,407.7,28.7,407.7
		C28.8,407.7,28.8,407.7,28.7,407.7c0.1,0,0.2,0,0.2,0.1c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0.1,0.1,0.2,0.3,0.3,0.4c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0v0c0,0,0,0,0,0c-0.1,0-0.2-0.1-0.3-0.1c0,0-0.1,0-0.1-0.1c-0.1,0-0.2-0.1-0.2-0.1c0,0,0,0,0,0
		c-0.1-0.1-0.1-0.2-0.2-0.2l0,0c0,0-0.1-0.1-0.1-0.1C28.4,407.7,28.6,407.7,28.7,407.7z M26.3,405.9L26.3,405.9
		C26.3,405.9,26.3,405.9,26.3,405.9C26.3,405.9,26.3,405.9,26.3,405.9z M29.9,410.4C29.9,410.4,29.9,410.4,29.9,410.4L29.9,410.4
		C29.9,410.4,29.9,410.4,29.9,410.4z M21.8,405.3C21.8,405.3,21.8,405.3,21.8,405.3C21.7,405.3,21.7,405.3,21.8,405.3
		C21.7,405.3,21.7,405.3,21.8,405.3c-0.1,0-0.1,0-0.1,0C21.7,405.4,21.7,405.4,21.8,405.3C21.8,405.4,21.8,405.4,21.8,405.3
		c-0.1,0.1-0.1,0-0.1,0c-0.1,0-0.1,0.1-0.2,0.1c-0.1,0-0.1,0-0.2,0c-0.1,0-0.1,0-0.2-0.1c-0.1,0-0.2-0.1-0.3-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0.1c0.1-0.1,0.2-0.2,0.3-0.2c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0,0,0.1,0,0.1,0.1c0,0,0.1,0,0.1,0
		C21.6,405.2,21.7,405.3,21.8,405.3z M21.7,404.9c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0C21.8,404.9,21.8,405,21.7,404.9
		C21.7,405,21.7,405,21.7,404.9z M21.6,404.8C21.6,404.9,21.6,404.9,21.6,404.8c0,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.1-0.1-0.2-0.1c-0.1,0-0.2,0-0.3,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0.1,0,0.2,0,0.3,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.1,0,0.2,0C21.6,404.6,21.6,404.7,21.6,404.8z M21.4,404.4C21.4,404.4,21.4,404.4,21.4,404.4
		C21.4,404.4,21.4,404.4,21.4,404.4c-0.1,0-0.1,0-0.1,0C21.3,404.3,21.4,404.3,21.4,404.4C21.4,404.3,21.4,404.3,21.4,404.4z
		 M19.5,405.3C19.5,405.3,19.5,405.3,19.5,405.3C19.5,405.3,19.5,405.3,19.5,405.3C19.5,405.3,19.5,405.3,19.5,405.3
		C19.5,405.3,19.5,405.3,19.5,405.3z M19.4,405c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.3,0,0.3c0,0.1,0,0.1-0.1,0.2
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0.1-0.1,0.1-0.1,0.2c0-0.1,0-0.1,0-0.2h0c-0.1-0.2-0.1-0.4-0.2-0.6c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1,0-0.2,0.1-0.3C19.3,405.3,19.3,405.2,19.4,405C19.4,405.1,19.4,405.1,19.4,405z M18.1,406.3
		C18.1,406.3,18.1,406.3,18.1,406.3c0.1,0.1,0.1,0.2,0.1,0.3c0,0.1,0,0.2,0,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.3-0.3c0-0.1-0.1-0.1-0.1-0.2
		c0,0,0-0.1,0-0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.2c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0.1
		C17.8,406.1,18,406.2,18.1,406.3z M17.6,407.1C17.6,407.1,17.6,407.1,17.6,407.1C17.6,407.1,17.6,407.1,17.6,407.1
		C17.6,407.1,17.6,407.1,17.6,407.1C17.6,407.1,17.6,407.1,17.6,407.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.3c0-0.1,0-0.1,0-0.2C17.5,406.9,17.5,407,17.6,407.1z
		 M17.7,410.5C17.7,410.5,17.7,410.5,17.7,410.5C17.7,410.6,17.7,410.5,17.7,410.5C17.7,410.5,17.7,410.6,17.7,410.5
		C17.7,410.5,17.7,410.5,17.7,410.5L17.7,410.5z M19.4,414C19.4,414,19.4,414,19.4,414C19.4,414,19.4,414,19.4,414
		C19.4,414,19.4,414,19.4,414z M19.4,414.7L19.4,414.7L19.4,414.7L19.4,414.7z M32.9,413.2C32.9,413.2,32.9,413.2,32.9,413.2
		C32.9,413.2,32.9,413.2,32.9,413.2C32.9,413.2,32.9,413.2,32.9,413.2C32.9,413.2,32.9,413.2,32.9,413.2z M32.4,411.1
		C32.4,411.1,32.4,411.1,32.4,411.1C32.4,411.1,32.4,411,32.4,411.1c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.3c0,0,0,0.1,0,0.1
		c0,0,0,0.1,0,0.1c0,0,0,0.1-0.1,0.1c-0.1,0.1-0.2,0.1-0.3,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.3,0-0.4c0-0.1,0.1-0.1,0.1-0.2
		C32.1,411.2,32.3,411.2,32.4,411.1C32.4,411.1,32.4,411.1,32.4,411.1C32.4,411.1,32.4,411.1,32.4,411.1z M31.9,409.5
		C31.9,409.5,31.9,409.5,31.9,409.5L31.9,409.5C31.9,409.5,31.9,409.5,31.9,409.5C31.9,409.5,31.9,409.5,31.9,409.5z M30.8,408.1
		C30.8,408.1,30.8,408.1,30.8,408.1L30.8,408.1C30.8,408.1,30.8,408.1,30.8,408.1C30.8,408.1,30.8,408.1,30.8,408.1z M28.1,405.3
		C28.1,405.3,28.1,405.3,28.1,405.3L28.1,405.3L28.1,405.3C28.1,405.3,28.1,405.3,28.1,405.3z M27.2,404.8
		C27.2,404.8,27.2,404.8,27.2,404.8L27.2,404.8C27.2,404.8,27.2,404.8,27.2,404.8L27.2,404.8z M28.4,407.2
		C28.4,407.2,28.4,407.2,28.4,407.2C28.4,407.2,28.4,407.2,28.4,407.2C28.4,407.2,28.4,407.2,28.4,407.2
		C28.4,407.2,28.4,407.2,28.4,407.2z M26.4,405.4C26.4,405.4,26.4,405.4,26.4,405.4L26.4,405.4C26.4,405.4,26.4,405.4,26.4,405.4
		C26.4,405.4,26.4,405.4,26.4,405.4z M24.6,405.3c0.1,0,0.2,0.1,0.3,0.1c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0v0
		c0.7,0.3,1.4,0.6,2,1.1c0.1,0.1,0.2,0.2,0.3,0.3c0.1,0.1,0.3,0.2,0.4,0.3c0.3,0.2,0.5,0.5,0.7,0.7c0,0,0.1,0.1,0.1,0.1
		c0.1,0.1,0.1,0.2,0.2,0.2c0.1,0.1,0.2,0.3,0.3,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.2,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.2,0.2,0.4,0.3,0.6c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.3,0.2,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0.1,0,0.1c0-0.1-0.1-0.1-0.2-0.2c-0.1-0.3-0.2-0.6-0.3-0.9
		c-0.1-0.2-0.2-0.4-0.3-0.7c-0.1-0.1-0.1-0.2-0.2-0.3c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c-0.5-0.7-1-1.4-1.6-1.9
		c-0.7-0.7-1.6-1.2-2.4-1.5c-0.7-0.2-1.4-0.3-2-0.3c-0.8,0.1-1.5,0.4-2,0.8c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1
		c-0.2,0.2-0.4,0.6-0.6,0.9c-0.1,0.2-0.1,0.3-0.2,0.5c0,0-0.1,0.1-0.1,0.1c0,0,0-0.1,0-0.1c0,0,0.1-0.1,0.1-0.1
		c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1c0.1-0.1,0.2-0.1,0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.2-0.1,0.3-0.2,0.4-0.4c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1-0.1,0.2-0.1,0.2-0.2c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.2-0.1,0.3-0.2c0.1,0,0.1-0.1,0.2-0.1c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2-0.1,0.3-0.1c0,0,0,0,0.1,0c0.1,0,0.2,0,0.3-0.1c0.2,0,0.4-0.1,0.6-0.1
		c0.1,0,0.2,0,0.3-0.1c0.2,0,0.5,0,0.7,0C24.1,405.3,24.3,405.3,24.6,405.3z M23.7,404.5L23.7,404.5
		C23.7,404.5,23.7,404.5,23.7,404.5C23.7,404.5,23.7,404.5,23.7,404.5C23.7,404.5,23.7,404.5,23.7,404.5z M21.7,404.9L21.7,404.9
		L21.7,404.9C21.7,404.9,21.7,404.9,21.7,404.9C21.7,404.9,21.7,404.9,21.7,404.9C21.7,404.9,21.7,404.9,21.7,404.9
		C21.7,404.9,21.7,404.9,21.7,404.9z M23.6,403.7C23.6,403.7,23.6,403.7,23.6,403.7C23.6,403.7,23.6,403.7,23.6,403.7
		C23.6,403.7,23.6,403.7,23.6,403.7C23.6,403.7,23.6,403.7,23.6,403.7L23.6,403.7z M22.9,403.3C22.9,403.3,22.9,403.3,22.9,403.3
		C22.9,403.3,22.9,403.3,22.9,403.3C22.9,403.3,22.9,403.3,22.9,403.3C22.9,403.3,22.9,403.3,22.9,403.3z M20,404.7
		C20,404.7,20,404.7,20,404.7C20,404.7,20,404.7,20,404.7C20,404.7,20,404.7,20,404.7z"/>
	<line class="st9" x1="18.1" y1="409.2" x2="18.1" y2="409.2"/>
	<path class="st5" d="M18.6,408.6C18.6,408.6,18.6,408.6,18.6,408.6C18.5,408.6,18.5,408.6,18.6,408.6
		C18.5,408.6,18.5,408.6,18.6,408.6C18.5,408.6,18.5,408.6,18.6,408.6C18.5,408.6,18.5,408.6,18.6,408.6
		C18.5,408.6,18.5,408.6,18.6,408.6C18.5,408.6,18.5,408.6,18.6,408.6c-0.1,0-0.1,0-0.1,0c0,0,0.1,0.1,0.1,0.1
		C18.6,408.7,18.6,408.6,18.6,408.6C18.6,408.6,18.6,408.6,18.6,408.6z"/>
	<polygon class="st5" points="17.5,407.3 17.5,407.3 17.5,407.3 	"/>
	<path class="st5" d="M17.5,407.7C17.5,407.7,17.5,407.7,17.5,407.7C17.5,407.7,17.6,407.8,17.5,407.7c0.1,0.2,0.1,0.2,0.2,0.3
		c0.1,0.1,0.1,0.2,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.1,0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.2-0.1-0.4-0.2-0.6
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.1-0.3-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.1-0.2
		c0,0.1,0,0.1,0,0.2c0,0.1,0,0.2,0.1,0.3C17.5,407.6,17.5,407.6,17.5,407.7C17.5,407.7,17.5,407.7,17.5,407.7
		C17.5,407.7,17.5,407.7,17.5,407.7z"/>
	<polygon class="st5" points="17.9,408.3 17.9,408.3 17.9,408.3 	"/>
	<path class="st5" d="M18.3,408.3C18.3,408.3,18.3,408.3,18.3,408.3C18.3,408.3,18.3,408.3,18.3,408.3
		C18.3,408.4,18.3,408.4,18.3,408.3c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0l0,0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.2-0.1,0.3-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1,0-0.3,0-0.4c0,0,0,0,0,0c0,0-0.1,0.1-0.2,0.1c-0.1,0-0.1,0-0.2,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1
		c0,0,0,0.1-0.1,0.1C18.3,408.1,18.3,408.2,18.3,408.3C18.3,408.3,18.3,408.3,18.3,408.3z"/>
	<polygon class="st5" points="18.8,408.3 18.8,408.3 18.8,408.3 	"/>
	<path class="st5" d="M17.6,406.3c0,0.1,0,0.3,0,0.4c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.2l0,0c0.1,0.1,0.1,0.1,0.1,0.2c0-0.1,0-0.2,0-0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0-0.1-0.1-0.2-0.1-0.3l0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c-0.1-0.1-0.1-0.1-0.2-0.2c0,0,0,0,0-0.1c0,0-0.1-0.1-0.1-0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		C17.6,406.5,17.6,406.4,17.6,406.3z"/>
	<path class="st5" d="M19,407.2C19,407.2,19,407.2,19,407.2C19,407.1,19,407.2,19,407.2C19,407.2,19,407.2,19,407.2z"/>
	<polygon class="st5" points="18.2,407.9 18.2,407.9 18.2,407.9 18.2,407.9 	"/>
	<path class="st5" d="M18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9c0.1,0,0.1-0.1,0.2-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.2,0,0.4,0,0.4-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.1-0.1,0.1-0.2,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0
		c0,0-0.1,0.1-0.1,0.2c0,0.1,0,0.1,0,0.2C18.2,407.8,18.2,407.8,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9
		C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9z"/>
	<path class="st5" d="M18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9
		C18.2,407.9,18.2,407.9,18.2,407.9C18.2,407.9,18.2,407.9,18.2,407.9L18.2,407.9z"/>
	<line class="st9" x1="18.2" y1="407.9" x2="18.2" y2="407.9"/>
	<polygon class="st2" points="18.2,407.9 18.2,407.9 18.2,407.9 18.2,407.9 	"/>
	<path class="st5" d="M18.9,406.4C18.9,406.4,18.9,406.4,18.9,406.4C18.9,406.4,18.9,406.4,18.9,406.4
		C18.9,406.4,18.9,406.4,18.9,406.4z"/>
	<path class="st5" d="M18.8,406.5C18.8,406.6,18.7,406.6,18.8,406.5c-0.1,0.1-0.1,0.1-0.1,0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.1,0.3,0,0.4-0.2l0,0c0,0,0,0,0-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0-0.4c0,0,0,0,0,0c0,0,0,0,0,0
		C18.9,406.4,18.9,406.4,18.8,406.5C18.8,406.5,18.8,406.5,18.8,406.5z"/>
	<path class="st5" d="M18.3,406.1c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1-0.1,0.2-0.1c0-0.1,0-0.2-0.1-0.3
		c0-0.1-0.1-0.2-0.1-0.3C18.5,406,18.4,406,18.3,406.1z"/>
	<path class="st5" d="M17.8,405.9C17.8,405.9,17.8,405.9,17.8,405.9c0,0,0,0,0,0.1c0,0.1,0,0.2,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0.1,0.2c0.1,0.1,0.2,0.2,0.3,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0.1-0.2,0-0.4c0-0.1-0.1-0.2-0.1-0.3
		c0,0,0,0,0,0C18,406.2,17.8,406.1,17.8,405.9z"/>
	<polygon class="st5" points="18.2,407.5 18.2,407.5 18.2,407.5 18.2,407.5 	"/>
	<path class="st5" d="M17.5,409.1C17.5,409.1,17.5,409.1,17.5,409.1C17.5,409.1,17.4,409.1,17.5,409.1
		C17.4,409.1,17.5,409.1,17.5,409.1z"/>
	<path class="st5" d="M17.7,409.7C17.7,409.7,17.7,409.8,17.7,409.7c0.1,0.2,0.2,0.3,0.3,0.4c0.1,0.1,0.1,0.1,0.2,0.2
		c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0-0.1,0-0.2,0-0.3
		c0-0.1,0-0.1-0.1-0.2c0,0,0-0.1-0.1-0.1c0,0,0,0-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0c-0.1-0.1-0.2-0.2-0.3-0.3l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0.1,0.1,0.3,0.1,0.4C17.6,409.6,17.6,409.6,17.7,409.7z"/>
	<polygon class="st5" points="18.4,410.5 18.4,410.5 18.4,410.5 18.4,410.5 	"/>
	<path class="st5" d="M17.6,409.8C17.6,409.8,17.6,409.8,17.6,409.8C17.6,409.8,17.6,409.8,17.6,409.8
		C17.6,409.8,17.6,409.8,17.6,409.8z"/>
	<path class="st5" d="M17.9,410.4L17.9,410.4C17.9,410.4,17.9,410.4,17.9,410.4c0.1,0.1,0.2,0.2,0.3,0.3c0.1,0.1,0.1,0.1,0.2,0.2
		c0,0,0.1,0.1,0.1,0.1l0,0c0,0,0,0,0.1,0.1c0,0,0-0.1,0-0.1c0-0.1-0.1-0.2-0.1-0.3c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0
		c0,0,0,0,0,0l0,0c-0.1-0.1-0.1-0.1-0.2-0.2c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		C17.7,410,17.7,410.2,17.9,410.4L17.9,410.4z"/>
	<polygon class="st5" points="18.5,411.1 18.5,411.1 18.5,411.1 	"/>
	<path class="st5" d="M17.5,409c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.2,0.3,0.4,0.5,0.6c0,0,0,0,0,0h0l0,0
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.2-0.1-0.3
		c-0.1-0.2-0.1-0.3-0.3-0.4l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1-0.1-0.1-0.1c0,0-0.2-0.1-0.2-0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.2c0,0.1,0,0.2,0.1,0.3C17.5,408.9,17.5,408.9,17.5,409z"/>
	<path class="st5" d="M18.2,409.9L18.2,409.9C18.3,409.9,18.3,409.9,18.2,409.9C18.3,409.9,18.3,409.9,18.2,409.9
		C18.3,409.9,18.3,409.9,18.2,409.9C18.3,409.9,18.2,409.9,18.2,409.9z"/>
	<polygon class="st5" points="18.3,409.9 18.3,409.9 18.3,409.9 18.3,409.9 	"/>
	<polygon class="st5" points="18.2,409.9 18.2,409.9 18.3,409.9 18.3,409.9 	"/>
	<polygon class="st5" points="18.4,410.2 18.4,410.2 18.4,410.2 18.4,410.2 	"/>
	<line class="st9" x1="18.2" y1="409.9" x2="18.3" y2="409.9"/>
	<polygon class="st2" points="18.3,409.9 18.3,409.9 18.3,409.9 	"/>
	<path class="st5" d="M20.7,409C20.7,409,20.7,409,20.7,409C20.7,409,20.7,409,20.7,409C20.7,409,20.7,409,20.7,409
		c-0.1,0.1-0.3,0.1-0.4,0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1c0,0.1,0,0.1,0,0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0-0.1,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0.1,0,0.2,0,0.2,0c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0
		c0.1-0.2,0.2-0.4,0.3-0.6C20.9,408.9,20.8,408.9,20.7,409z"/>
	<path class="st5" d="M21,409.4C21,409.4,21,409.4,21,409.4C21,409.4,21,409.4,21,409.4C21,409.4,21,409.4,21,409.4z"/>
	<path class="st5" d="M20.7,409.6c-0.1,0-0.3,0-0.5,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0-0.1,0.1-0.1,0.1
		c-0.1,0.1-0.1,0.3-0.1,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.2-0.1,0.5,0,0.7-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0-0.1,0.1-0.2,0.1-0.3C20.9,409.5,20.8,409.6,20.7,409.6z"/>
	<polygon class="st5" points="20,408.7 20,408.7 20,408.7 	"/>
	<polygon class="st5" points="20,408.7 20,408.7 20,408.7 	"/>
	<path class="st5" d="M19.7,407.5C19.7,407.5,19.7,407.5,19.7,407.5C19.7,407.5,19.7,407.5,19.7,407.5
		C19.7,407.5,19.7,407.5,19.7,407.5z"/>
	<path class="st5" d="M19.7,407.6c0,0.1,0,0.2-0.1,0.3c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0.1,0.1,0.1,0.1,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1,0.1,0.1c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0-0.1,0-0.1,0-0.2c0,0,0,0,0-0.1c0-0.1,0-0.2-0.1-0.2l0,0c0,0,0,0,0-0.1l0,0c0,0,0,0,0,0C19.8,407.8,19.8,407.7,19.7,407.6z"/>
	<path class="st5" d="M20.5,408.5C20.5,408.4,20.5,408.4,20.5,408.5c-0.2,0-0.3,0-0.3,0.1c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0,0.3-0.1,0.4l0,0c0,0,0,0,0,0.1c0,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0.1,0,0.1,0,0.2,0c0.2,0,0.3-0.1,0.3-0.3h0c0.1-0.1,0.1-0.3,0.2-0.4c-0.1,0.1-0.1,0.2-0.2,0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0C20.7,408.5,20.6,408.5,20.5,408.5z"/>
	<path class="st5" d="M20.2,409C20.2,409,20.2,409,20.2,409C20.2,409,20.2,409,20.2,409C20.2,409,20.2,409,20.2,409
		C20.2,409,20.2,409,20.2,409z"/>
	<path class="st5" d="M20.8,406.7C20.8,406.7,20.8,406.7,20.8,406.7L20.8,406.7C20.8,406.7,20.8,406.7,20.8,406.7
		C20.8,406.7,20.8,406.7,20.8,406.7z"/>
	<path class="st5" d="M20.4,407.6C20.4,407.6,20.4,407.6,20.4,407.6C20.4,407.6,20.3,407.6,20.4,407.6L20.4,407.6
		C20.3,407.6,20.4,407.6,20.4,407.6z"/>
	<path class="st5" d="M20.4,407.7C20.4,407.7,20.4,407.6,20.4,407.7C20.4,407.6,20.4,407.6,20.4,407.7
		C20.4,407.7,20.4,407.7,20.4,407.7C20.4,407.7,20.4,407.7,20.4,407.7z"/>
	<path class="st5" d="M20,407.9c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0c0,0.1,0.1,0.2,0.1,0.3c0.1,0,0.1-0.1,0.2-0.1v0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.2,0c0-0.1,0-0.2,0-0.3c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0-0.1-0.1-0.2,0-0.3
		c-0.1,0.1-0.2,0.1-0.2,0.2C20.1,407.8,20,407.9,20,407.9C20,407.9,20,407.9,20,407.9z"/>
	<path class="st5" d="M20,408.1C20,408.1,20,408.1,20,408.1C20,408.1,20,408.1,20,408.1C20,408.1,20,408.1,20,408.1
		C20,408.1,20,408.1,20,408.1z"/>
	<path class="st5" d="M20.6,408C20.6,408,20.6,408,20.6,408C20.6,408,20.6,408,20.6,408C20.6,408,20.6,408,20.6,408
		C20.6,407.9,20.6,408,20.6,408z"/>
	<polygon class="st5" points="20.6,408.1 20.6,408.1 20.5,408.1 20.6,408.1 	"/>
	<polygon class="st5" points="20.6,408.1 20.5,408.1 20.5,408.1 20.6,408.1 	"/>
	<polygon class="st5" points="20.5,407.9 20.5,407.9 20.5,407.9 	"/>
	<path class="st5" d="M19.6,408.5c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0,0.2c0,0.1,0,0.1,0,0.2
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0-0.1-0.1C19.7,408.6,19.7,408.5,19.6,408.5z"/>
	<polygon class="st5" points="19.5,408.3 19.5,408.3 19.5,408.3 	"/>
	<line class="st9" x1="20" y1="409.5" x2="20" y2="409.5"/>
	<path class="st5" d="M20.9,410.1C20.9,410.1,20.9,410.1,20.9,410.1C20.9,410.1,20.9,410.1,20.9,410.1L20.9,410.1
		C20.9,410.1,20.9,410.1,20.9,410.1C20.9,410.1,20.9,410.1,20.9,410.1C20.9,410.1,20.9,410.1,20.9,410.1
		C20.9,410.1,20.9,410.1,20.9,410.1c-0.1,0.1-0.3,0.2-0.4,0.2c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.1,0.2c0,0.1,0,0.2,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0h0v0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0.1c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.3,0,0.4-0.1c0,0,0.1,0,0.1,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0v0
		c0,0,0,0,0,0c0-0.1,0.1-0.2,0.1-0.4C20.9,410.2,20.9,410.1,20.9,410.1z"/>
	<polygon class="st5" points="20.8,410.1 20.8,410.1 20.8,410.1 20.8,410.1 	"/>
	<polygon class="st5" points="18.2,408.4 18.1,408.4 18.1,408.4 	"/>
	<path class="st5" d="M18.3,408.7c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0.1,0.1,0.2,0.2,0.3c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2
		c0,0-0.1-0.1-0.1-0.2c-0.1-0.1-0.2-0.2-0.2-0.3c0,0,0,0,0,0c-0.1-0.1-0.1-0.1-0.2-0.2c-0.1-0.1-0.2-0.2-0.2-0.4c0,0,0,0,0,0
		C18.2,408.5,18.2,408.6,18.3,408.7z"/>
	<path class="st5" d="M18.5,410.2C18.5,410.2,18.5,410.3,18.5,410.2c0.1,0.2,0.2,0.3,0.3,0.4c0.1,0.1,0.1,0.1,0.2,0.2
		c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0.1,0.1,0.2c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.2-0.1-0.5-0.3-0.6l0,0c-0.1-0.1-0.1-0.1-0.2-0.2c0,0,0-0.1-0.1-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0.1,0,0.2,0.1,0.3C18.4,410.1,18.5,410.2,18.5,410.2z"/>
	<path class="st5" d="M19.9,410.7L19.9,410.7L19.9,410.7c0-0.1,0-0.3,0-0.5c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0.1-0.2,0.1-0.3,0.1c-0.1,0-0.1,0.1-0.1,0.2c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0.1,0,0.1,0.1,0.2
		c0-0.1,0.1-0.1,0.1-0.1l0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0C19.6,410.9,19.8,410.9,19.9,410.7C19.9,410.7,19.9,410.7,19.9,410.7z"/>
	<polygon class="st5" points="19.3,411.2 19.4,411.2 19.4,411.2 19.3,411.2 	"/>
	<path class="st5" d="M18.4,409.5c0,0.1,0,0.1,0.1,0.2c0,0,0,0.1,0,0.1c0.1,0.1,0.2,0.3,0.3,0.4c0.1,0.1,0.1,0.1,0.2,0.2
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.3-0.1-0.4c-0.1-0.1-0.2-0.2-0.3-0.3l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c-0.1-0.1-0.2-0.2-0.3-0.4l0,0c0,0,0,0,0,0h0h0c-0.1-0.1-0.1-0.2-0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0
		C18.3,409.2,18.3,409.3,18.4,409.5z"/>
	<path class="st5" d="M18.3,409.1C18.3,409.1,18.3,409.1,18.3,409.1C18.3,409.1,18.2,409.1,18.3,409.1
		C18.2,409.1,18.2,409.1,18.3,409.1z"/>
	<path class="st5" d="M19,408.3c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c0,0.1-0.1,0.2-0.1,0.3
		c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0.1-0.1,0.2-0.1,0.3-0.1c0,0,0-0.1,0-0.1c0-0.1-0.1-0.2-0.1-0.2
		C19.1,408.6,19,408.4,19,408.3z"/>
	<path class="st5" d="M19.2,407.2L19.2,407.2C19.2,407.2,19.2,407.2,19.2,407.2C19.2,407.1,19.2,407.1,19.2,407.2L19.2,407.2
		C19.2,407.1,19.2,407.1,19.2,407.2z"/>
	<polygon class="st5" points="18.9,408.4 18.9,408.4 18.9,408.4 	"/>
	<path class="st5" d="M18.8,408.4C18.8,408.4,18.8,408.4,18.8,408.4L18.8,408.4C18.8,408.4,18.8,408.4,18.8,408.4z"/>
	<path class="st5" d="M18.7,408.9C18.7,408.9,18.7,408.9,18.7,408.9L18.7,408.9L18.7,408.9C18.7,408.9,18.7,408.9,18.7,408.9z"/>
	<path class="st5" d="M19.2,409.3L19.2,409.3C19.2,409.3,19.2,409.3,19.2,409.3c0,0.1,0,0.1,0,0.2c0,0.1,0,0.3,0,0.4
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0.1-0.1c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1c0,0,0,0,0,0c0.1-0.1,0.2-0.3,0.2-0.5
		c0,0,0,0,0,0C19.7,409.2,19.3,409.1,19.2,409.3z"/>
	<path class="st5" d="M19.9,409C19.9,409,19.9,409,19.9,409C19.9,409,19.9,409,19.9,409C19.9,409,19.9,409,19.9,409z"/>
	<path class="st5" d="M19.9,409.5c0,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.2,0.1-0.2,0.1c-0.2,0.1-0.4,0.3-0.3,0.6c0,0,0,0.1,0,0.1c0-0.1,0.1-0.2,0.2-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0.1-0.1c0-0.1,0-0.1,0-0.2C19.9,409.8,19.9,409.6,19.9,409.5z"/>
	<path class="st5" d="M19.3,410.6C19.3,410.6,19.3,410.6,19.3,410.6C19.3,410.6,19.3,410.6,19.3,410.6
		C19.3,410.6,19.3,410.6,19.3,410.6C19.3,410.6,19.3,410.6,19.3,410.6z"/>
	<path class="st5" d="M19.5,410.4C19.5,410.4,19.5,410.4,19.5,410.4C19.5,410.4,19.5,410.4,19.5,410.4
		C19.5,410.4,19.5,410.4,19.5,410.4C19.5,410.4,19.5,410.4,19.5,410.4z"/>
	<polygon class="st5" points="18,411.2 18,411.2 18,411.2 18,411.2 	"/>
	<path class="st5" d="M17.9,411.2C18,411.2,18,411.2,17.9,411.2L17.9,411.2C18,411.2,18,411.2,17.9,411.2L17.9,411.2
		C18,411.2,17.9,411.1,17.9,411.2C17.9,411.1,17.9,411.1,17.9,411.2z"/>
	<polygon class="st5" points="18,411.2 18,411.2 18,411.2 18,411.2 	"/>
	<polygon class="st5" points="18,411.2 18,411.2 18,411.2 	"/>
	<polygon class="st2" points="18,411.2 18,411.2 18,411.2 18,411.2 18,411.2 	"/>
	<path class="st3" d="M22.1,414.5C22.1,414.5,22.1,414.5,22.1,414.5C22.1,414.5,22.1,414.5,22.1,414.5
		C22.1,414.5,22.1,414.5,22.1,414.5z"/>
	<path class="st3" d="M22.1,414.5C22.1,414.5,22.1,414.5,22.1,414.5C22.1,414.5,22.1,414.5,22.1,414.5
		C22.1,414.5,22,414.4,22.1,414.5c-0.2-0.1-0.2-0.1-0.3-0.2c-0.1,0-0.1-0.1-0.2-0.1c0.1,0.1,0.2,0.3,0.3,0.4
		c0.1,0.1,0.1,0.2,0.2,0.2c0-0.1,0-0.1,0-0.2C22.1,414.6,22.1,414.6,22.1,414.5C22.1,414.5,22.1,414.5,22.1,414.5z"/>
	<path class="st3" d="M24.5,403.9c0,0,0,0.1,0,0.1c0,0.1,0,0.1-0.1,0.2c0,0.1,0,0.2-0.1,0.3c0.1,0,0.2,0,0.3-0.1c0.1,0,0.2,0,0.2,0
		c0,0,0.1,0,0.1,0c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.2,0.1,0.2,0.2c0.1,0.1,0.2,0.2,0.3,0.3c0-0.1,0-0.3-0.1-0.4c0-0.1,0-0.2,0-0.3
		c0,0,0-0.1,0-0.1c0,0,0.1,0,0.1,0c0.1,0,0.1-0.1,0.2-0.1c0.1,0,0.2-0.1,0.3-0.1c-0.1-0.1-0.3-0.1-0.4-0.2c-0.1,0-0.2-0.1-0.3-0.1
		c0,0-0.1,0-0.1-0.1c0,0,0-0.1,0-0.1c0-0.1-0.1-0.2-0.1-0.3l-0.2-0.4c-0.1,0.1-0.1,0.2-0.2,0.3c0,0.1-0.1,0.1-0.1,0.2
		c0,0,0,0.1-0.1,0.1c0,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.3-0.1c-0.1,0-0.2-0.1-0.4-0.1c0.1,0.1,0.2,0.2,0.3,0.4l0.2,0.2
		C24.5,403.8,24.5,403.8,24.5,403.9z"/>
	<polygon class="st5" points="30.5,417.7 30.5,417.7 30.5,417.7 30.5,417.7 30.5,417.7 	"/>
	<path class="st5" d="M30.8,417.8c0,0-0.1-0.1-0.1-0.1c0,0-0.1,0-0.1-0.1l-0.1,0.1c-0.1,0.1-0.1,0.1-0.2,0.1
		c-0.1,0.1-0.3,0.2-0.4,0.3c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0.1,0,0.2,0.1,0.3,0.1c0,0,0,0,0,0c0.1-0.1,0.2-0.1,0.3-0.2
		c0.1-0.1,0.2-0.1,0.3-0.2C30.6,418,30.7,417.9,30.8,417.8C30.8,417.9,30.8,417.9,30.8,417.8z"/>
	<path class="st5" d="M27.8,419.1C27.8,419.1,27.7,419.1,27.8,419.1c-0.2,0-0.2,0-0.3,0c-0.3,0-0.5,0.1-0.8,0.1c0,0,0,0-0.1,0
		c0,0,0,0-0.1,0c-0.7,0-1.5,0-2.3-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0,0.1,0.1
		c0.9,0.1,1.7,0.2,2.5,0.1c0.3,0,0.6-0.1,0.9-0.1C27.9,419.2,27.8,419.2,27.8,419.1z"/>
	<path class="st5" d="M23.6,418.7c0,0,0.1,0,0.1,0c0.4,0.1,0.8,0.2,1.2,0.2c0.4,0,0.8,0,1.1,0c0,0,0.1,0,0.1,0c-0.1,0-0.1,0-0.2-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0-0.2,0-0.2,0c0,0,0,0-0.1,0c-0.4,0-0.7,0-1.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0c-0.1,0-0.2,0-0.3-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0
		c0,0,0,0,0,0L23.6,418.7C23.6,418.6,23.6,418.6,23.6,418.7c-0.1-0.1-0.1-0.1-0.1-0.1c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0C23.5,418.6,23.5,418.6,23.6,418.7C23.6,418.6,23.6,418.7,23.6,418.7z"/>
	<path class="st5" d="M29.3,417.9c0.3-0.2,0.5-0.3,0.7-0.5c-0.1,0-0.2-0.1-0.2-0.1c-0.3,0.2-0.6,0.4-0.9,0.6c0.1,0,0.1,0.1,0.2,0.1
		c0,0,0,0,0,0C29.2,418,29.2,418,29.3,417.9C29.3,418,29.3,418,29.3,417.9z"/>
	<path class="st5" d="M26.7,418.8c0,0,0,0.1,0,0.1c0.2,0,0.4-0.1,0.5-0.1c0.1,0,0.1,0,0.2,0c0,0-0.1-0.1-0.1-0.1
		C27.1,418.7,26.9,418.8,26.7,418.8z"/>
	<path class="st5" d="M27,418.4C27,418.4,27,418.4,27,418.4c-0.1,0-0.1,0-0.2,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0.1,0,0.3,0,0.4-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0C27.1,418.5,27,418.5,27,418.4z"/>
	<path class="st5" d="M28.8,417.7c0,0,0.1,0.1,0.1,0.1c0.1,0,0.2-0.1,0.2-0.1c0.1-0.1,0.2-0.1,0.3-0.2c0,0,0.1,0,0.1-0.1
		c0.1,0,0.1-0.1,0.2-0.1l0.1,0c0,0-0.1,0-0.1-0.1c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.2,0.1
		C28.8,417.5,28.8,417.6,28.8,417.7C28.7,417.6,28.7,417.6,28.8,417.7C28.7,417.6,28.7,417.6,28.8,417.7
		C28.7,417.7,28.7,417.7,28.8,417.7C28.7,417.7,28.7,417.7,28.8,417.7C28.7,417.7,28.7,417.7,28.8,417.7
		C28.7,417.7,28.7,417.7,28.8,417.7C28.8,417.7,28.8,417.7,28.8,417.7C28.8,417.7,28.8,417.7,28.8,417.7z"/>
	<path class="st5" d="M23.2,418.3C23.2,418.3,23.2,418.3,23.2,418.3c0.1,0.1,0.2,0.1,0.2,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0.7,0.2,1.4,0.3,2.1,0.2
		c0,0-0.1-0.1-0.1-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		C24.7,418.6,24,418.5,23.2,418.3C23.2,418.3,23.2,418.3,23.2,418.3L23.2,418.3C23.2,418.3,23.2,418.3,23.2,418.3L23.2,418.3
		C23.2,418.3,23.2,418.3,23.2,418.3C23.2,418.3,23.2,418.3,23.2,418.3C23.1,418.3,23.1,418.3,23.2,418.3
		C23.2,418.3,23.2,418.3,23.2,418.3z"/>
	<path class="st5" d="M28.5,417.5C28.5,417.5,28.6,417.5,28.5,417.5c0.3-0.1,0.6-0.3,0.8-0.5c0,0-0.1,0-0.1,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0v0l0,0c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1c0,0-0.1,0-0.1,0.1c0,0-0.1,0-0.1,0.1
		c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0-0.1,0.1-0.2,0.1c0,0-0.1,0.1-0.1,0.1C28.4,417.4,28.5,417.5,28.5,417.5z"/>
	<path class="st5" d="M22.9,418.1C22.9,418.1,22.9,418.1,22.9,418.1C22.9,418.1,22.9,418.1,22.9,418.1
		C22.9,418.1,22.9,418.1,22.9,418.1C22.9,418.1,22.9,418.1,22.9,418.1c0.1,0,0.1,0.1,0.2,0.1c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0.1c0.1,0,0.2,0.1,0.3,0.1c0.2,0,0.4,0.1,0.7,0.1c0.4,0.1,0.7,0.1,1,0.1c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.3,0-0.7,0-1-0.1c-0.3-0.1-0.7-0.1-1-0.3c0,0,0,0,0,0c0,0,0,0,0,0l0,0v0l0,0v0c0,0,0,0,0,0C23,418.1,22.9,418,22.9,418.1
		C22.9,418,22.8,418,22.9,418.1C22.8,418,22.9,418.1,22.9,418.1C22.9,418.1,22.9,418.1,22.9,418.1z"/>
	<path class="st5" d="M26.8,418.3C26.8,418.3,26.8,418.3,26.8,418.3C26.8,418.3,26.8,418.3,26.8,418.3
		C26.8,418.3,26.8,418.3,26.8,418.3z"/>
	<path class="st5" d="M22.8,417.9C22.8,417.9,22.8,417.9,22.8,417.9c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.1,0,0.2,0.1c0.1,0,0.2,0.1,0.3,0.1c0.2,0.1,0.5,0.1,0.7,0.1c0.3,0,0.5,0.1,0.8,0.1c0,0-0.1,0-0.1,0
		c-0.3-0.1-0.5,0-0.7-0.1c0,0,0,0,0,0c0,0,0,0,0,0v0c-0.1,0-0.1,0-0.2-0.1c-0.1,0-0.2,0-0.3,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.3-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.2-0.1-0.2-0.1l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0C22.7,417.9,22.7,417.9,22.8,417.9C22.8,417.9,22.8,417.9,22.8,417.9z"/>
	<path class="st5" d="M28.3,417.3c0.2-0.1,0.5-0.3,0.7-0.5c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c-0.1,0-0.1,0.1-0.2,0.1c-0.1,0-0.1,0.1-0.2,0.1c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		C28.2,417.2,28.2,417.2,28.3,417.3C28.2,417.3,28.2,417.3,28.3,417.3z"/>
	<path class="st5" d="M29.6,418.2c0.3-0.2,0.6-0.4,0.9-0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0
		c-0.3,0.2-0.6,0.4-0.9,0.6C29.4,418.2,29.5,418.2,29.6,418.2z"/>
	<path class="st5" d="M24,418.9c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.1,0,0.2,0c0.1,0,0.2,0,0.3,0.1c0.2,0,0.4,0.1,0.6,0.1c0.4,0,0.9,0,1.3,0c0.4,0,0.7-0.1,1.1-0.1c-0.1,0-0.1-0.1-0.2-0.1
		c-0.5,0.1-0.9,0.2-1.4,0.2c-0.3,0-0.7,0-1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c-0.2,0-0.4,0-0.6-0.1C24.2,418.9,24.2,418.9,24,418.9
		c0-0.1-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0C23.9,418.9,23.9,418.9,24,418.9z
		"/>
	<path class="st3" d="M28.2,416.9c0.1-0.1,0.2-0.1,0.3-0.2c0,0-0.1,0-0.1,0c-0.1,0-0.2-0.1-0.3-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.2C28.1,417,28.2,416.9,28.2,416.9z"/>
	<polygon class="st3" points="21.2,417 21.2,417 21.2,417 	"/>
	<polygon class="st3" points="24.3,415.5 24.3,415.5 24.3,415.5 	"/>
	<path class="st3" d="M22.1,417.1c0.3,0,0.6-0.1,0.8-0.2l0,0c0.1,0,0.3,0,0.4,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.2,0.1,0.4,0.2c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0.1,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0-0.1,0-0.2-0.1-0.3c0,0,0,0,0,0c0-0.1,0-0.3-0.1-0.4c0,0,0,0,0,0
		c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.3,0-0.4c0-0.1,0-0.2,0-0.3
		c0,0,0-0.1,0-0.1c-0.2-0.1-0.4-0.2-0.5-0.3c-0.1,0-0.1,0-0.2,0c-0.1,0-0.3-0.1-0.4-0.1c-0.1,0-0.2,0-0.4,0c-0.1,0-0.1,0-0.2,0
		c-0.1,0-0.3,0-0.4,0c-0.1,0-0.1,0-0.2,0c-0.2,0-0.4,0-0.6,0.1c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.4,0-0.9,0-1.3-0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2-0.1-0.4-0.2c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0.1,0.2,0.3,0.3,0.4,0.5c0.2,0.2,0.4,0.4,0.6,0.7
		c0,0,0,0,0,0c0.3,0.3,0.5,0.7,0.6,1C21.5,417.1,21.8,417.2,22.1,417.1z M23.4,415.8c0.1-0.1,0.2-0.1,0.3-0.2c0,0.2,0.1,0.5,0.1,0.7
		c0,0.1,0,0.3,0,0.4c0,0,0,0.1,0,0.1c-0.1,0-0.1,0-0.2,0c0-0.3-0.1-0.6-0.1-0.8c-0.1,0-0.1,0.1-0.2,0.1c0,0-0.1-0.1-0.1-0.1
		C23.3,415.8,23.4,415.8,23.4,415.8z M22.4,415.4c0.2-0.1,0.5,0,0.6,0.3c0,0.1,0,0,0,0c0,0.1,0,0.2,0,0.3c0.2,0.1,0.3,0.2,0.3,0.4
		c0,0.2-0.1,0.2-0.2,0.3c-0.1,0-0.3,0-0.4-0.2c-0.1-0.2-0.2-0.4,0-0.5C22.2,415.9,22.2,415.5,22.4,415.4z M21.4,415.9
		c0,0,0.1-0.4,0.1-0.4c0.1,0,0.1,0.1,0.2,0.1c-0.1,0.1-0.1,0.3-0.1,0.4c0.1,0,0.2-0.1,0.3,0c0.1,0.1,0.2,0.3,0.3,0.4
		c0.1,0.3-0.2,0.5-0.5,0.3C21.4,416.5,21.4,416.2,21.4,415.9z"/>
	<path class="st3" d="M19.8,414.8c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.3c-0.1-0.1-0.2-0.3-0.3-0.4
		c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.2C19.5,414.7,19.7,414.7,19.8,414.8z"/>
	<path class="st3" d="M23.5,417.1c0,0.1,0,0.1,0,0.2c0,0.1,0,0.1,0,0.2c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0v0l0,0l0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0h0l0,0c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.1-0.4-0.2c-0.1,0-0.2-0.1-0.2-0.1c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0C23.7,417.1,23.6,417.1,23.5,417.1z"/>
	<path class="st3" d="M25.6,416.8C25.6,416.8,25.6,416.8,25.6,416.8C25.6,416.8,25.6,416.8,25.6,416.8c-0.1-0.1-0.2-0.1-0.2-0.1
		c-0.1-0.1-0.2-0.1-0.3-0.1v0l0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1c-0.1,0-0.2-0.1-0.4-0.1c0,0,0,0,0,0
		c0,0.1,0,0.2,0,0.3c0,0.2,0.1,0.4,0.1,0.6c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0.1,0.2,0,0.3l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.1-0.3,0.1-0.4,0c0,0,0,0,0,0v0c0,0,0,0,0,0
		c-0.1,0-0.2-0.1-0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c0,0.1,0,0.1,0.1,0.2c0.1,0.1,0.3,0.2,0.4,0.2c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.2,0c0.1,0,0.3,0,0.4,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0.1,0,0.2,0.1,0.3,0.1v0c0,0,0,0,0,0v0c0,0,0,0,0,0
		c0.2,0.1,0.5,0.3,0.7,0.4c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.2,0c0.1,0,0.2-0.1,0.2-0.2c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0-0.1-0.1-0.2-0.1c-0.1,0-0.2-0.1-0.3-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1
		c0,0-0.1,0-0.1-0.1c0,0-0.1,0-0.1-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0-0.1,0.1-0.2,0.1-0.3c0,0,0,0,0,0
		C25.6,417.1,25.6,417,25.6,416.8z"/>
	<path class="st3" d="M24.5,416.4C24.5,416.4,24.5,416.4,24.5,416.4C24.5,416.4,24.5,416.4,24.5,416.4
		C24.5,416.4,24.5,416.4,24.5,416.4C24.5,416.4,24.5,416.4,24.5,416.4z"/>
	<path class="st3" d="M23.8,417.5C23.8,417.5,23.8,417.5,23.8,417.5C23.8,417.5,23.8,417.5,23.8,417.5
		C23.8,417.5,23.8,417.5,23.8,417.5C23.8,417.5,23.8,417.5,23.8,417.5z"/>
	<path class="st3" d="M24.7,417.5C24.7,417.5,24.7,417.5,24.7,417.5C24.6,417.5,24.6,417.5,24.7,417.5
		C24.7,417.5,24.7,417.5,24.7,417.5z"/>
	<polygon class="st3" points="28.9,419.8 28.9,419.8 28.9,419.8 	"/>
	<path class="st3" d="M30.5,418.7c0,0-0.1,0-0.1,0c-0.1,0-0.2-0.1-0.4-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.5-0.2-0.9-0.4-1.3-0.8l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.4-0.3-0.8-0.6-1.2-0.9c-0.4-0.3-0.8-0.6-1.2-0.7c-0.2-0.1-0.3-0.1-0.5-0.1c0,0,0,0,0,0.1
		c0,0.1,0,0.2,0,0.3c0,0.1,0,0.3,0,0.4c0,0.1,0,0.2,0,0.3c0,0.1,0,0.3-0.1,0.4c0,0.1,0,0.2-0.1,0.2c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.3,0.1,0.4,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.2,0.1,0.3,0.1c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.3,0.2,0.4,0.3c0,0,0,0,0,0l0,0c0,0,0,0,0,0l0,0
		c0.3,0.3,0.5,0.5,0.8,0.8c0.3,0.2,0.6,0.4,0.9,0.5c0.2-0.2,0.4-0.5,0.6-0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0.2-0.1,0.4-0.2,0.6-0.2C30.3,418.8,30.4,418.8,30.5,418.7z M26.2,417.5c0-0.3,0.1-0.5,0.1-0.8c-0.1,0-0.1,0-0.2,0
		c0,0-0.1-0.2-0.1-0.2c0.1,0,0.1,0,0.2,0c0.1,0,0.2-0.1,0.4-0.1c0,0.2-0.1,0.4-0.1,0.7c0,0.1,0,0.2-0.1,0.4c0,0,0,0.1,0,0.1
		C26.3,417.6,26.2,417.6,26.2,417.5z M27.1,417.9c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1-0.2-0.1-0.2c0.1,0,0.3,0,0.4-0.1
		c-0.2,0-0.3-0.2-0.3-0.3c0-0.1,0-0.3,0.1-0.4c0.2-0.1,0.6,0.1,0.7,0.4C27.7,417.7,27.4,417.8,27.1,417.9z M27.7,418.6
		c0-0.1,0.1-0.1,0.1-0.2l-0.4-0.3c0,0,0.2-0.2,0.2-0.2c0.1-0.1,0.3-0.1,0.4-0.2c0,0,0.1,0,0.1,0c0.1,0.1,0.1,0.1,0.2,0.2
		c-0.1,0.2-0.2,0.3-0.3,0.5c0.1,0,0.1,0.1,0.2,0.1c0,0-0.1,0.1-0.1,0.1c0,0-0.1-0.1-0.1-0.1c0,0.1-0.1,0.1-0.1,0.2
		C27.9,418.8,27.8,418.6,27.7,418.6z M29.1,419.3c0,0-0.1-0.1-0.1-0.1c0,0.1-0.1,0.1-0.1,0.2c0,0-0.2-0.1-0.2-0.1
		c0-0.1,0.1-0.1,0.1-0.2c0,0-0.1-0.1-0.2-0.1c-0.1,0-0.1-0.1-0.2-0.1c0,0-0.1,0-0.1-0.1c0,0,0.1-0.1,0.1-0.1
		c0.2-0.1,0.3-0.2,0.5-0.3c0,0,0.1,0,0.1-0.1c0,0,0.2,0.1,0.2,0.2c-0.1,0.2-0.2,0.4-0.2,0.6c0.1,0,0.1,0.1,0.2,0.1
		C29.1,419.2,29.1,419.3,29.1,419.3z"/>
	<path class="st3" d="M30.4,418.3c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.3,0,0.4,0c0,0,0-0.1,0-0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0C30.6,418.2,30.5,418.3,30.4,418.3z"/>
	<path class="st3" d="M30.7,418.6C30.7,418.6,30.7,418.6,30.7,418.6C30.7,418.6,30.7,418.6,30.7,418.6
		C30.7,418.6,30.7,418.6,30.7,418.6L30.7,418.6z"/>
	<line class="st10" x1="25.5" y1="417.8" x2="25.5" y2="417.8"/>
	<path class="st3" d="M25.9,417.9c-0.1,0-0.3-0.1-0.4-0.1c0,0.1,0,0.1,0,0.2c0.1,0.1,0.2,0.1,0.3,0.2v0c0.2,0,0.4,0.1,0.6,0.2
		c0.1,0,0.1,0.1,0.1,0.1c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2c-0.1-0.1-0.2-0.1-0.4-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0C26.1,417.9,26,417.9,25.9,417.9z"/>
	<path class="st3" d="M25.5,417.8C25.5,417.8,25.5,417.8,25.5,417.8C25.5,417.8,25.5,417.8,25.5,417.8
		C25.5,417.8,25.5,417.8,25.5,417.8L25.5,417.8L25.5,417.8z"/>
	<path class="st2" d="M22.9,415.8C22.9,415.8,23,415.9,22.9,415.8L22.9,415.8z"/>
	<path class="st2" d="M23.3,415.9c0,0,0.1,0.1,0.1,0.1c0.1,0,0.1-0.1,0.2-0.1c0,0.3,0.1,0.6,0.1,0.8c0.1,0,0.1,0,0.2,0
		c0,0,0-0.1,0-0.1c0-0.1,0-0.3,0-0.4c0-0.2-0.1-0.5-0.1-0.7c-0.1,0.1-0.2,0.1-0.3,0.2C23.4,415.8,23.3,415.8,23.3,415.9z"/>
	<path class="st2" d="M22.5,416c-0.1,0.1-0.1,0.3,0,0.5c0.1,0.1,0.3,0.2,0.4,0.2c0.1,0,0.3-0.1,0.2-0.3c0-0.2-0.1-0.3-0.3-0.4
		c0.1-0.1,0.1-0.2,0-0.3c-0.1-0.3-0.4-0.4-0.6-0.3C22.2,415.5,22.2,415.9,22.5,416z M22.6,416.3C22.6,416.3,22.7,416.4,22.6,416.3
		c0-0.1,0-0.2,0.1-0.2c0.1,0,0.2,0.1,0.2,0.1C23.1,416.5,22.7,416.5,22.6,416.3z M22.7,415.8c0,0.2-0.2,0.1-0.3,0c0,0,0,0,0,0
		c0,0,0,0,0,0C22.4,415.6,22.7,415.6,22.7,415.8z"/>
	<path class="st2" d="M21.7,416.7c0.3,0.2,0.6,0,0.5-0.3c0-0.1-0.1-0.3-0.3-0.4c-0.1-0.1-0.2-0.1-0.3,0c0-0.1,0.1-0.3,0.1-0.4
		c-0.1,0-0.1-0.1-0.2-0.1c0,0-0.1,0.3-0.1,0.4C21.4,416.2,21.4,416.5,21.7,416.7z M22,416.4C22,416.4,22,416.4,22,416.4
		C22,416.3,22,416.3,22,416.4C22,416.4,22,416.4,22,416.4c0.1,0.3-0.2,0.3-0.3,0C21.5,416.2,21.9,416.1,22,416.4z"/>
	<path class="st2" d="M26.4,417.6c0-0.1,0-0.2,0.1-0.4c0-0.2,0.1-0.4,0.1-0.7c-0.1,0-0.2,0.1-0.4,0.1c-0.1,0-0.1,0-0.2,0
		c0,0,0,0.1,0.1,0.2c0.1,0,0.1,0,0.2,0c0,0.3-0.1,0.5-0.1,0.8C26.2,417.6,26.3,417.6,26.4,417.6C26.4,417.6,26.4,417.6,26.4,417.6z"
		/>
	<path class="st2" d="M29,419.1c0.1-0.2,0.2-0.4,0.2-0.6c0,0-0.2-0.2-0.2-0.2c0,0-0.1,0-0.1,0.1c-0.2,0.1-0.3,0.2-0.5,0.3
		c0,0-0.1,0.1-0.1,0.1c0,0,0.1,0,0.1,0.1c0.1,0,0.1,0.1,0.2,0.1c0,0,0.2,0.1,0.2,0.1c0,0.1-0.1,0.1-0.1,0.2c0,0,0.2,0.1,0.2,0.1
		c0-0.1,0.1-0.1,0.1-0.2c0,0,0.1,0.1,0.1,0.1c0,0,0.1-0.1,0.1-0.1C29.1,419.1,29.1,419.1,29,419.1z M28.6,418.8
		c0.1,0,0.1-0.1,0.2-0.1c0,0,0.1-0.1,0.2-0.1l-0.1,0.3c0,0,0,0.1,0,0C28.7,418.9,28.7,418.8,28.6,418.8z"/>
	<path class="st2" d="M27.6,417.4c-0.1-0.3-0.5-0.5-0.7-0.4c-0.1,0.1-0.1,0.2-0.1,0.4c0,0.1,0.2,0.3,0.3,0.3c-0.1,0.1-0.3,0-0.4,0.1
		c0,0,0.1,0.2,0.1,0.2c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0C27.4,417.8,27.7,417.7,27.6,417.4z M27.3,417.2
		C27.2,417.2,27.2,417.2,27.3,417.2C27.3,417.2,27.3,417.2,27.3,417.2c0.2,0.2,0.1,0.5-0.1,0.3C26.9,417.3,27,417,27.3,417.2z"/>
	<path class="st2" d="M27.9,418.7c0-0.1,0.1-0.1,0.1-0.2c0,0,0.1,0.1,0.1,0.1c0,0,0.1-0.1,0.1-0.1c-0.1,0-0.1-0.1-0.2-0.1
		c0.1-0.2,0.2-0.3,0.3-0.5c-0.1-0.1-0.1-0.1-0.2-0.2c0,0-0.1,0-0.1,0c-0.1,0.1-0.3,0.1-0.4,0.2c0,0-0.3,0.1-0.2,0.2l0.4,0.3
		c0,0.1-0.1,0.1-0.1,0.2C27.8,418.6,27.9,418.8,27.9,418.7z M27.8,418.1c0.1-0.1,0.2-0.1,0.4-0.2c-0.1,0.1-0.1,0.2-0.2,0.3
		C27.9,418.2,27.8,418.2,27.8,418.1z"/>
	<path class="st3" d="M22.6,416.3C22.7,416.4,22.6,416.3,22.6,416.3L22.6,416.3z"/>
	<path class="st3" d="M22.9,416.3c0-0.1-0.1-0.1-0.2-0.1c-0.1,0-0.1,0.1-0.1,0.2C22.7,416.5,23.1,416.5,22.9,416.3z"/>
	<path class="st3" d="M22.5,415.8C22.4,415.7,22.4,415.7,22.5,415.8C22.5,415.8,22.5,415.8,22.5,415.8c0.1,0.2,0.3,0.2,0.3,0
		C22.7,415.6,22.4,415.6,22.5,415.8z"/>
	<path class="st3" d="M22,416.4C22,416.3,22,416.3,22,416.4L22,416.4z"/>
	<path class="st3" d="M22,416.4C22,416.4,22,416.4,22,416.4C22,416.4,22,416.4,22,416.4z"/>
	<path class="st3" d="M21.6,416.4c0.1,0.3,0.5,0.2,0.3,0C21.9,416.1,21.5,416.2,21.6,416.4z"/>
	<path class="st3" d="M27.1,417.5c0.2,0.2,0.4-0.1,0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0C27,417,26.9,417.3,27.1,417.5z"/>
	<path class="st3" d="M28.8,418.9l0.1-0.3c-0.1,0-0.1,0.1-0.2,0.1c-0.1,0-0.1,0.1-0.2,0.1C28.7,418.8,28.7,418.9,28.8,418.9
		C28.8,418.9,28.8,418.9,28.8,418.9z"/>
	<path class="st3" d="M28.1,417.9c-0.1,0.1-0.2,0.1-0.4,0.2c0.1,0,0.1,0.1,0.2,0.1C28,418.2,28.1,418,28.1,417.9z"/>
	<polygon class="st5" points="29.2,413.6 29.2,413.6 29.2,413.6 29.2,413.6 	"/>
	<path class="st5" d="M29.3,414.2c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.2,0.2,0.3,0.3c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2
		c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c-0.2-0.2-0.4-0.3-0.5-0.5c0,0-0.1-0.1-0.1-0.1c0,0.1,0,0.3,0,0.4
		C29.3,414.1,29.3,414.2,29.3,414.2z"/>
	<path class="st5" d="M29.4,414.9C29.4,414.9,29.4,414.9,29.4,414.9C29.4,414.9,29.4,414.9,29.4,414.9
		C29.4,414.9,29.4,414.9,29.4,414.9c0.1,0.1,0.1,0.2,0.1,0.2c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0.1c0,0,0.1,0,0.1,0
		c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.2-0.3-0.5-0.4-0.7-0.7c0,0.1,0,0.2,0.1,0.3
		C29.3,414.7,29.4,414.8,29.4,414.9z"/>
	<path class="st5" d="M30,415C29.9,415,29.9,415,30,415C29.9,415,29.9,415,30,415C30,415,30,415,30,415z"/>
	<path class="st5" d="M29.4,415C29.3,415,29.3,415,29.4,415L29.4,415L29.4,415C29.3,415,29.3,415,29.4,415c-0.1-0.1-0.1-0.1-0.1-0.2
		c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0C29.3,414.9,29.3,414.9,29.4,415C29.3,415,29.3,415,29.4,415C29.3,415,29.3,415,29.4,415z"
		/>
	<path class="st5" d="M29.3,414.9C29.2,414.9,29.2,414.9,29.3,414.9L29.3,414.9C29.2,414.9,29.2,414.9,29.3,414.9z"/>
	<path class="st5" d="M29.4,415L29.4,415C29.3,415,29.3,415,29.4,415C29.3,415,29.3,415,29.4,415z"/>
	<path class="st5" d="M30.7,415.4C30.7,415.4,30.7,415.4,30.7,415.4C30.7,415.4,30.7,415.3,30.7,415.4c0-0.1,0-0.1,0-0.1
		c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1
		c0,0,0-0.1-0.1-0.1c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0.1,0,0.2,0,0.3c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0.1c0,0,0,0.1,0.1,0.1
		c0,0,0.1,0.1,0.1,0.1c0.1,0,0.1,0.1,0.2,0.1C30.6,415.5,30.6,415.4,30.7,415.4z"/>
	<path class="st5" d="M31.7,415.1C31.7,415.1,31.7,415.1,31.7,415.1C31.6,415.1,31.6,415.1,31.7,415.1c-0.1,0-0.2,0-0.3,0.1
		c0,0-0.2,0-0.3,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1-0.1,0.1-0.1,0.2
		c0,0,0,0,0,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0l0,0c0,0,0.2,0,0.2,0
		c0.1,0,0.1,0,0.2,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0.1-0.1
		C31.6,415.3,31.6,415.2,31.7,415.1C31.7,415.1,31.7,415.1,31.7,415.1z"/>
	<path class="st5" d="M30.2,415.3c0,0,0-0.1-0.1-0.1C30.1,415.2,30.1,415.3,30.2,415.3C30.1,415.3,30.2,415.3,30.2,415.3z"/>
	<path class="st5" d="M31.4,415.9C31.4,415.9,31.4,415.9,31.4,415.9c0.1-0.1,0.1-0.2,0.1-0.3c0,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.3,0C31.1,415.8,31.2,415.9,31.4,415.9z"
		/>
	<polygon class="st5" points="31.9,416.2 31.9,416.2 31.9,416.2 31.9,416.2 	"/>
	<path class="st5" d="M32.4,415.7C32.4,415.7,32.4,415.7,32.4,415.7c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0-0.1,0.1-0.1,0.1c0.1,0,0.2,0.1,0.2,0.1c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0.1,0,0.1-0.1,0.2-0.2c0,0,0,0,0,0C32.3,415.9,32.3,415.8,32.4,415.7
		C32.4,415.7,32.4,415.7,32.4,415.7z"/>
	<path class="st5" d="M32.4,415.7C32.4,415.7,32.4,415.8,32.4,415.7C32.4,415.8,32.4,415.8,32.4,415.7
		C32.4,415.8,32.4,415.8,32.4,415.7z"/>
	<path class="st5" d="M32.1,416.4C32.1,416.4,32,416.4,32.1,416.4C32,416.4,32,416.4,32.1,416.4C32,416.4,32,416.4,32.1,416.4
		C32,416.4,32,416.4,32.1,416.4C32,416.4,32,416.4,32.1,416.4c-0.4-0.1-0.6-0.2-0.9-0.4c-0.1-0.1-0.3-0.1-0.4-0.2
		c-0.1,0-0.1-0.1-0.2-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c-0.1-0.1-0.3-0.1-0.4-0.2c-0.2-0.1-0.3-0.1-0.5-0.2c-0.1,0-0.2-0.1-0.3-0.1
		c-0.1,0-0.3-0.1-0.4-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0.1-0.1,0.1c0.2,0,0.3,0.1,0.5,0.1c0.1,0,0.2,0.1,0.4,0.1c0.1,0,0.2,0.1,0.3,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.4,0.2,0.8,0.4,1.1,0.6c0.2,0.1,0.3,0.2,0.5,0.2c0.1,0,0.2,0.1,0.2,0.1c0,0,0.1,0,0.1,0C32,416.6,32,416.5,32.1,416.4
		C32.1,416.4,32.1,416.4,32.1,416.4z"/>
	<polygon class="st5" points="32,416.4 32,416.4 32,416.4 	"/>
	<polygon class="st5" points="28.9,415.3 28.9,415.3 28.9,415.3 	"/>
	<polygon class="st3" points="31.4,417.8 31.4,417.8 31.4,417.8 	"/>
	<path class="st3" d="M31.6,417.4c-0.1,0-0.2,0-0.3-0.1c-0.2-0.1-0.3-0.1-0.5-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0l0,0
		c-0.2-0.1-0.4-0.2-0.6-0.4c-0.1-0.1-0.2-0.1-0.3-0.2c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.4-0.2-0.8-0.3-1.2-0.4c-0.1,0.1-0.2,0.2-0.3,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0
		c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0.4,0.1,0.8,0.3,1.2,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0.4,0.2,0.8,0.4,1.2,0.6c0,0,0,0,0,0v0
		c0.1,0,0.1,0.1,0.2,0.1c0,0,0.1,0,0.1,0.1c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0-0.1,0.1-0.1C31.5,417.5,31.5,417.5,31.6,417.4z"/>
	<path class="st6" d="M31.8,416.9c-0.3,0-0.5-0.2-0.8-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1
		c-0.1-0.1-0.2-0.1-0.3-0.2c-0.2-0.1-0.4-0.2-0.6-0.3c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0-0.1,0-0.2-0.1c-0.1,0-0.2-0.1-0.3-0.1
		c-0.1,0-0.3-0.1-0.4-0.1c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0.1-0.1,0.1-0.1,0.2c0,0.1-0.1,0.1-0.1,0.2c0.4,0.1,0.8,0.2,1.1,0.4l0,0
		l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.4,0.2,0.8,0.4,1.1,0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1
		c0.1,0,0.2,0.1,0.2,0.1c0.1,0.1,0.3,0.1,0.4,0.1C31.7,417.1,31.8,417,31.8,416.9z"/>
	<path class="st5" d="M29.2,406.9C29.2,407,29.2,407,29.2,406.9C29.2,407,29.2,407,29.2,406.9C29.2,407,29.2,407,29.2,406.9
		C29.2,407,29.2,407,29.2,406.9C29.2,407,29.2,407,29.2,406.9L29.2,406.9c0.1,0.2,0.1,0.3,0,0.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0.1,0.1,0.2,0.1,0.3
		c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.2,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.2,0.1-0.4,0-0.6c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1
		C29.3,407.2,29.3,407.1,29.2,406.9C29.2,407,29.2,407,29.2,406.9z"/>
	<path class="st5" d="M28.3,407.6c0,0,0.1,0.1,0.1,0.1l0,0c0.1,0.1,0.1,0.2,0.2,0.2c0,0,0,0,0,0c0.1,0.1,0.2,0.1,0.2,0.1
		c0,0,0.1,0,0.1,0.1c0.1,0,0.2,0.1,0.3,0.1c0,0,0,0,0,0v0c0,0,0,0,0,0c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.3-0.3-0.4c0,0,0,0,0,0c-0.1-0.1-0.1-0.1-0.2-0.1c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0C28.6,407.7,28.4,407.7,28.3,407.6z"/>
	<polygon class="st5" points="26.3,405.9 26.3,405.9 26.3,405.9 	"/>
	<polygon class="st5" points="29.2,408.2 29.3,408.2 29.2,408.2 	"/>
	<path class="st5" d="M26.6,404.8C26.6,404.8,26.6,404.8,26.6,404.8C26.6,404.8,26.6,404.8,26.6,404.8
		C26.6,404.7,26.6,404.8,26.6,404.8z"/>
	<path class="st5" d="M28.5,407.3C28.5,407.3,28.5,407.3,28.5,407.3c0,0.1,0.1,0.2,0.1,0.2c0,0,0,0,0,0.1c0.1,0,0.1,0,0.2,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2,0.1,0.3,0.1c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.3-0.2c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1C28.5,407,28.5,407.1,28.5,407.3z"/>
	<path class="st5" d="M30.8,408.1L30.8,408.1C30.8,408.1,30.8,408.1,30.8,408.1C30.8,408.1,30.8,408.1,30.8,408.1
		C30.8,408.1,30.8,408.1,30.8,408.1z"/>
	<path class="st5" d="M31,410.2C31,410.2,31,410.2,31,410.2C31,410.2,31,410.2,31,410.2C30.9,410.2,30.9,410.2,31,410.2
		C30.9,410.2,30.9,410.2,31,410.2c-0.1,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0-0.1l0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0.1-0.1,0.1-0.2,0.1-0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.3c0-0.1,0-0.2-0.1-0.3C31.1,409.8,31,410,31,410.2z"/>
	<polygon class="st5" points="29.2,408.9 29.2,408.9 29.2,408.9 	"/>
	<path class="st5" d="M29.6,409.4C29.6,409.4,29.6,409.4,29.6,409.4C29.6,409.4,29.6,409.4,29.6,409.4c0.1,0.1,0.1,0.1,0.2,0.1
		c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0v0c0,0,0,0,0,0v0c0,0,0.1,0,0.1,0.1c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0,0-0.1-0.1-0.1-0.1c0-0.1-0.1-0.1-0.2-0.2c0,0-0.1-0.1-0.1-0.1c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0v0
		c-0.1,0-0.2-0.1-0.3-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.2,0.3C29.5,409.3,29.6,409.4,29.6,409.4z"/>
	<path class="st5" d="M30.1,408.7C30.1,408.7,30.1,408.7,30.1,408.7C30.1,408.7,30.1,408.7,30.1,408.7
		C30.1,408.8,30.1,408.8,30.1,408.7C30.1,408.8,30.1,408.8,30.1,408.7C30.1,408.8,30.1,408.8,30.1,408.7
		C30.1,408.8,30.1,408.8,30.1,408.7C30.1,408.8,30.1,408.8,30.1,408.7c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0.2,0.1,0.3,0.2,0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		s0,0,0,0c0,0,0,0,0,0l0,0l0,0l0,0c0.1-0.2,0.2-0.2,0.1-0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1-0.1-0.2
		c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0.1,0,0.1l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0C30.3,408.6,30.1,408.6,30.1,408.7
		C30.1,408.7,30.1,408.7,30.1,408.7z"/>
	<path class="st5" d="M31,411c0,0-0.1,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2,0-0.3c0-0.1,0-0.1,0-0.2
		C31.1,410.9,31,410.9,31,411C31,411,31,411,31,411z"/>
	<path class="st5" d="M30.7,409.3C30.7,409.3,30.7,409.3,30.7,409.3C30.7,409.3,30.7,409.3,30.7,409.3
		C30.7,409.3,30.7,409.3,30.7,409.3C30.7,409.3,30.7,409.3,30.7,409.3C30.7,409.3,30.7,409.3,30.7,409.3c-0.1,0.1-0.2,0.1-0.2,0.2
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.2c0,0.1,0,0.1,0.1,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0.1,0.1,0.2,0.1,0.3c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0.1-0.1,0.1-0.3,0.2-0.5c0,0,0,0,0,0c0,0,0,0,0,0
		l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.2C30.9,409.5,30.8,409.4,30.7,409.3c0.1,0,0-0.1,0-0.2
		C30.8,409.1,30.8,409.2,30.7,409.3z"/>
	<path class="st5" d="M29.6,408.1C29.6,408.1,29.6,408.1,29.6,408.1C29.6,408.1,29.6,408.1,29.6,408.1
		C29.6,408.1,29.6,408.1,29.6,408.1L29.6,408.1c0,0.1,0,0.2,0,0.3c0,0.1,0.1,0.2,0.2,0.3c0.1,0.1,0.1,0.2,0.1,0.2c0-0.1,0-0.1,0-0.2
		c0,0,0,0,0,0c0-0.1,0.1-0.2,0.1-0.2c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1h0c0,0,0,0,0,0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0.1-0.1,0.1-0.1,0.2C29.7,408,29.6,408,29.6,408.1C29.6,408,29.6,408.1,29.6,408.1z"/>
	<path class="st5" d="M30.3,411.1C30.3,411.1,30.3,411.1,30.3,411.1C30.3,411.2,30.3,411.2,30.3,411.1c0,0,0.1,0,0.1,0.1
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0.1,0.3c0,0,0,0,0,0c0,0,0,0,0.1,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0-0.1,0-0.1-0.1-0.2c0,0,0,0,0-0.1c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.3-0.3c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1C30.2,411,30.3,411.1,30.3,411.1L30.3,411.1L30.3,411.1z"/>
	<polygon class="st5" points="30.9,411.8 30.9,411.8 30.9,411.8 30.9,411.8 30.9,411.8 	"/>
	<path class="st5" d="M28.8,407C28.8,407,28.8,407,28.8,407C28.8,407,28.8,407,28.8,407c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0
		c-0.1-0.1-0.1-0.1-0.2-0.2C28.7,406.9,28.8,407,28.8,407z"/>
	<path class="st5" d="M27.2,404.8L27.2,404.8C27.2,404.8,27.2,404.8,27.2,404.8L27.2,404.8C27.2,404.8,27.2,404.8,27.2,404.8z"/>
	<path class="st5" d="M28.8,407C28.8,407,28.8,407,28.8,407C28.8,407,28.8,407,28.8,407C28.8,407,28.8,407,28.8,407z"/>
	<polygon class="st5" points="28.7,407 28.7,407 28.7,407 	"/>
	<path class="st5" d="M28.8,407C28.8,407,28.8,407,28.8,407L28.8,407C28.8,407,28.8,407,28.8,407z"/>
	<polygon class="st5" points="29.1,407.3 29.1,407.3 29.1,407.3 	"/>
	<path class="st5" d="M28.5,407.4c0,0,0-0.1,0-0.1c-0.1,0-0.1-0.1-0.2-0.1c0,0-0.1-0.1-0.1-0.1C28.2,407.2,28.4,407.3,28.5,407.4z"
		/>
	<path class="st5" d="M28.4,407.2C28.4,407.2,28.4,407.2,28.4,407.2C28.4,407.2,28.4,407.2,28.4,407.2L28.4,407.2L28.4,407.2z"/>
	<path class="st5" d="M30.8,412.7c0,0,0.1-0.1,0.1-0.1c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1l0,0c0,0,0,0,0,0
		C30.8,412.6,30.8,412.7,30.8,412.7C30.8,412.7,30.8,412.7,30.8,412.7z"/>
	<path class="st5" d="M30.6,411.7c0,0.1,0,0.2,0,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0v0v0l0,0c0,0,0,0,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0,0,0,0-0.1c0,0,0,0,0,0h0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.2c0,0,0,0,0,0
		c0-0.1,0-0.1,0-0.2c0-0.1-0.1-0.1-0.1-0.2c0,0-0.1-0.1-0.1-0.1l0,0C30.7,411.8,30.6,411.7,30.6,411.7z"/>
	<path class="st5" d="M30.5,410.4C30.5,410.4,30.5,410.4,30.5,410.4L30.5,410.4L30.5,410.4C30.5,410.4,30.5,410.4,30.5,410.4
		L30.5,410.4L30.5,410.4C30.5,410.4,30.5,410.4,30.5,410.4C30.5,410.4,30.5,410.4,30.5,410.4L30.5,410.4L30.5,410.4
		c0.1,0,0.1,0.1,0.1,0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1-0.1-0.2
		c0-0.1-0.1-0.2-0.2-0.3c-0.1-0.1-0.1-0.2-0.2-0.2c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.2-0.1-0.4-0.2c0,0,0,0.1,0,0.1c0.1,0.1,0.1,0.2,0.2,0.3C30,410.2,30.3,410.3,30.5,410.4z"/>
	<polygon class="st5" points="30.8,411.2 30.8,411.2 30.8,411.2 	"/>
	<path class="st5" d="M30.1,410.6c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0,0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.3,0.3c0,0,0,0,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.2c0-0.1,0-0.2-0.1-0.3c0-0.1-0.1-0.1-0.1-0.2c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.2-0.1-0.4-0.2-0.5-0.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		C30,410.4,30.1,410.6,30.1,410.6z"/>
	<path class="st5" d="M28.9,408.3c0.1,0.1,0.1,0.2,0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.3,0.2,0.5,0.2c0,0,0,0,0,0v0c0,0,0,0,0,0c0.1,0,0.2,0.1,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.3-0.2-0.4c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0l0,0
		c-0.1-0.1-0.3-0.2-0.5-0.2c0,0,0,0,0,0c0,0,0,0,0,0v0c-0.1,0-0.2-0.1-0.3-0.2C28.8,408.2,28.8,408.3,28.9,408.3z"/>
	<path class="st5" d="M32.3,413.4c-0.1,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2
		c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0,0.2-0.1,0.2-0.1c0,0,0.1-0.1,0.1-0.1c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1
		c0-0.1,0.1-0.1,0.1-0.2c0-0.1,0.1-0.2,0.1-0.3C32.7,413.4,32.4,413.3,32.3,413.4z"/>
	<path class="st5" d="M31.6,413.2C31.6,413.2,31.6,413.2,31.6,413.2C31.6,413.2,31.6,413.2,31.6,413.2
		C31.6,413.2,31.6,413.2,31.6,413.2C31.6,413.2,31.6,413.2,31.6,413.2C31.6,413.2,31.6,413.2,31.6,413.2c-0.1,0-0.1-0.1-0.1-0.1
		C31.5,413.2,31.5,413.3,31.6,413.2C31.5,413.3,31.5,413.3,31.6,413.2C31.6,413.3,31.6,413.3,31.6,413.2
		C31.6,413.3,31.6,413.3,31.6,413.2z"/>
	<polygon class="st5" points="32,413.1 32,413.1 32,413.1 	"/>
	<path class="st5" d="M32.6,412.6C32.6,412.6,32.6,412.6,32.6,412.6C32.6,412.6,32.6,412.6,32.6,412.6
		C32.6,412.6,32.6,412.6,32.6,412.6C32.6,412.6,32.6,412.6,32.6,412.6L32.6,412.6C32.6,412.6,32.6,412.6,32.6,412.6
		c-0.1,0-0.2,0-0.3,0c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.2,0.1-0.2,0.2-0.2,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0.1-0.1,0.1-0.1l0,0l0,0c0,0,0,0,0,0
		c0.1,0,0.1,0,0.2-0.1c0,0,0.1-0.1,0.1-0.1c0,0,0-0.1,0.1,0l0,0h0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1
		c0-0.1,0.1-0.2,0.1-0.3c0-0.1,0-0.1,0-0.2C32.7,412.5,32.7,412.6,32.6,412.6z"/>
	<path class="st5" d="M31.7,412.6C31.7,412.6,31.7,412.6,31.7,412.6C31.7,412.6,31.6,412.6,31.7,412.6c-0.1-0.1-0.1-0.1-0.1-0.1
		c-0.1,0-0.1-0.1-0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0.2,0,0.3,0,0.5c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0.1,0.2,0.3,0.3,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0.1,0c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2-0.1-0.2c0,0,0-0.1-0.1-0.1C31.7,412.7,31.7,412.6,31.7,412.6z"/>
	<polygon class="st5" points="31.4,412.8 31.4,412.8 31.4,412.8 	"/>
	<path class="st5" d="M32.1,412C32.1,412,32.1,412,32.1,412c-0.1,0-0.1,0.1-0.1,0.2c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.2,0,0.3c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0
		c0,0,0.1,0,0.1-0.1c0.1,0,0.1-0.1,0.2-0.2l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2
		c0-0.1,0-0.3,0-0.4c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		C32.3,411.9,32.2,411.9,32.1,412z"/>
	<polygon class="st5" points="32,412.4 32,412.4 32,412.4 	"/>
	<path class="st5" d="M31.2,411.5C31.2,411.5,31.2,411.5,31.2,411.5c0,0.1,0,0.2,0,0.3c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.2,0.3,0.3,0.4,0.5c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.2,0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.2
		c0-0.1,0-0.1-0.1-0.2c0,0,0,0,0,0c0-0.1-0.1-0.1-0.2-0.2l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0C31.3,411.7,31.3,411.6,31.2,411.5C31.2,411.5,31.2,411.5,31.2,411.5
		C31.2,411.5,31.2,411.5,31.2,411.5z"/>
	<path class="st5" d="M31.2,411.5C31.2,411.5,31.2,411.5,31.2,411.5C31.2,411.5,31.2,411.5,31.2,411.5
		C31.2,411.5,31.2,411.5,31.2,411.5z"/>
	<polygon class="st5" points="31.9,412.7 31.9,412.7 31.9,412.7 31.9,412.7 	"/>
	<path class="st5" d="M31.9,412.7L31.9,412.7C31.9,412.7,31.9,412.7,31.9,412.7C31.9,412.7,31.9,412.7,31.9,412.7
		C31.9,412.7,31.9,412.7,31.9,412.7z"/>
	<path class="st5" d="M31.9,412.7C31.9,412.7,31.9,412.7,31.9,412.7L31.9,412.7C31.9,412.7,31.9,412.7,31.9,412.7
		C31.9,412.7,31.9,412.7,31.9,412.7z"/>
	<path class="st5" d="M31.9,412.7C31.9,412.7,31.9,412.7,31.9,412.7L31.9,412.7C31.9,412.7,31.9,412.7,31.9,412.7z"/>
	<polygon class="st5" points="31.9,412.7 31.9,412.7 31.9,412.7 31.9,412.7 	"/>
	<polygon class="st2" points="31.9,412.7 31.9,412.7 31.9,412.7 	"/>
	<polygon class="st2" points="31.9,412.7 31.9,412.7 31.9,412.7 	"/>
	<path class="st2" d="M31.9,412.7C31.9,412.7,31.9,412.7,31.9,412.7C31.9,412.7,31.9,412.7,31.9,412.7L31.9,412.7
		C31.9,412.7,31.9,412.7,31.9,412.7C31.9,412.7,31.9,412.7,31.9,412.7z"/>
	<path class="st5" d="M31.2,410.7C31.2,410.7,31.2,410.7,31.2,410.7L31.2,410.7C31.2,410.7,31.2,410.7,31.2,410.7
		C31.2,410.7,31.2,410.7,31.2,410.7C31.2,410.7,31.2,410.7,31.2,410.7z"/>
	<path class="st5" d="M31.3,410.9c0-0.1,0-0.1-0.1-0.2c0,0,0,0,0,0c0,0.1,0,0.2,0,0.4c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.2,0.3,0.3,0.4,0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0,0,0-0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0-0.1-0.1c0,0,0,0,0,0s0,0,0,0l0,0c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.2C31.3,410.9,31.3,410.9,31.3,410.9z"/>
	<path class="st5" d="M31.4,410.9c0,0.1,0.1,0.2,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1-0.1-0.1-0.1-0.2c-0.1-0.1-0.2-0.2-0.3-0.4
		c0,0.1,0,0.1-0.1,0.2C31.5,410.8,31.4,410.8,31.4,410.9z"/>
	<path class="st5" d="M32,411.2c-0.1,0-0.1,0.1-0.1,0.2c0,0.1,0,0.3,0,0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2-0.1,0.3-0.1
		c0,0,0.1-0.1,0.1-0.1c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.3c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0C32.3,411.2,32.1,411.2,32,411.2z"/>
	<polygon class="st5" points="31.9,412.3 31.9,412.3 31.9,412.3 31.9,412.3 	"/>
	<path class="st5" d="M32.4,414.7C32.4,414.7,32.4,414.7,32.4,414.7C32.4,414.7,32.4,414.7,32.4,414.7
		C32.4,414.7,32.4,414.7,32.4,414.7L32.4,414.7c-0.1,0-0.2,0.1-0.3,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0-0.1,0.1-0.1,0.1c0,0.1,0,0.2,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.2,0c0.1,0,0.2-0.1,0.3-0.1c0,0,0,0,0,0v0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0-0.1,0.1-0.2,0.1-0.3C32.6,414.6,32.5,414.6,32.4,414.7z"
		/>
	<path class="st5" d="M32.7,414.5C32.7,414.5,32.7,414.5,32.7,414.5C32.7,414.5,32.7,414.5,32.7,414.5
		C32.7,414.5,32.7,414.5,32.7,414.5z"/>
	<polygon class="st5" points="31.7,415.2 31.7,415.2 31.7,415.2 31.7,415.2 	"/>
	<path class="st5" d="M32.5,415.1c-0.1,0.1-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0.1v0h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2,0.1-0.2,0.1
		c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0.1,0c0,0,0,0,0,0h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.2,0
		c0.1,0,0.2-0.1,0.3-0.1l0,0c0,0,0,0,0,0l0,0l0,0C32.4,415.4,32.5,415.3,32.5,415.1C32.5,415.1,32.5,415.1,32.5,415.1z"/>
	<polygon class="st5" points="32,415.2 32,415.2 32,415.2 	"/>
	<path class="st5" d="M32.7,414c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c-0.1,0-0.2,0.1-0.3,0.2c0,0.1,0,0.1-0.1,0.2
		c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0v0c0.2,0,0.4-0.1,0.5-0.2c0,0,0.1-0.1,0.1-0.1c0,0,0.1-0.1,0.1-0.1C32.7,414.1,32.7,414,32.7,414z
		"/>
	<path class="st5" d="M31.9,414.7C31.9,414.7,31.9,414.7,31.9,414.7C31.9,414.7,31.9,414.7,31.9,414.7L31.9,414.7z"/>
	<polygon class="st5" points="30,413 30,413 30,413 	"/>
	<path class="st5" d="M29.7,412.7c0.1,0.1,0.2,0.1,0.3,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.1,0.2c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2,0-0.2
		c0,0,0-0.1,0-0.1c0,0,0-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.4-0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.3-0.3c0.1,0.3,0.2,0.6,0.3,0.8C29.5,412.6,29.6,412.7,29.7,412.7z"/>
	<path class="st5" d="M29.3,413c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0.2,0.3,0.5,0.4,0.7,0.7c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		c0,0,0,0.1,0.1,0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.2,0-0.3-0.1-0.5c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0-0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.3-0.2-0.5-0.4c-0.1-0.1-0.1-0.2-0.2-0.3c0,0.1,0.1,0.3,0.1,0.4
		C29.3,412.9,29.3,412.9,29.3,413z"/>
	<path class="st5" d="M29.2,412.3C29.2,412.3,29.2,412.3,29.2,412.3C29.2,412.3,29.2,412.3,29.2,412.3
		C29.2,412.3,29.2,412.3,29.2,412.3z"/>
	<path class="st5" d="M30.3,411.6C30.3,411.6,30.3,411.6,30.3,411.6L30.3,411.6C30.2,411.6,30.2,411.6,30.3,411.6L30.3,411.6
		C30.2,411.7,30.2,411.7,30.3,411.6c-0.1,0.1-0.1,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0,0,0,0.1,0c0,0,0.1,0,0.1-0.1c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.3c0-0.1,0-0.2-0.1-0.3C30.4,411.4,30.3,411.5,30.3,411.6z"/>
	<polygon class="st5" points="30.2,412.3 30.2,412.3 30.2,412.3 30.2,412.3 	"/>
	<polygon class="st5" points="30.2,412.3 30.2,412.3 30.2,412.3 	"/>
	<polygon class="st5" points="30.2,412.3 30.2,412.3 30.2,412.3 	"/>
	<polygon class="st5" points="30.2,411.7 30.2,411.7 30.2,411.7 	"/>
	<path class="st5" d="M30.4,411.3C30.4,411.3,30.4,411.3,30.4,411.3C30.4,411.3,30.4,411.3,30.4,411.3
		C30.4,411.3,30.4,411.3,30.4,411.3z"/>
	<polygon class="st2" points="30.2,412.3 30.2,412.3 30.2,412.3 30.2,412.3 	"/>
	<path class="st5" d="M29.3,411.6C29.3,411.6,29.3,411.6,29.3,411.6C29.3,411.6,29.3,411.6,29.3,411.6c0,0.2,0.1,0.3,0.3,0.5
		c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0-0.1,0-0.3-0.1-0.4c0,0,0,0,0,0c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.2c0,0-0.1,0-0.1-0.1
		c-0.1-0.1-0.2-0.1-0.3-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1-0.1-0.1-0.3-0.2-0.4C29.2,411.2,29.3,411.4,29.3,411.6z"/>
	<path class="st5" d="M29.4,411.4C29.4,411.4,29.3,411.4,29.4,411.4C29.3,411.4,29.4,411.4,29.4,411.4
		C29.4,411.4,29.4,411.4,29.4,411.4z"/>
	<path class="st5" d="M29.9,412.4C29.9,412.4,29.9,412.4,29.9,412.4C29.9,412.4,29.9,412.4,29.9,412.4
		C29.9,412.4,29.9,412.4,29.9,412.4z"/>
	<path class="st5" d="M29.3,409.7C29.3,409.7,29.3,409.7,29.3,409.7L29.3,409.7C29.4,409.7,29.4,409.7,29.3,409.7
		C29.4,409.7,29.3,409.7,29.3,409.7z"/>
	<path class="st5" d="M29.7,410.9C29.7,410.9,29.7,411,29.7,410.9C29.7,411,29.7,411,29.7,410.9C29.7,411,29.8,411,29.7,410.9
		C29.8,411,29.7,411,29.7,410.9L29.7,410.9C29.7,410.9,29.7,410.9,29.7,410.9z"/>
	<path class="st5" d="M29.8,411c0,0.1,0,0.2,0,0.2c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0,0.3c0.1,0,0.1,0.1,0.2,0.1
		c0,0,0,0,0,0c0.1,0.1,0.1,0.1,0.2,0.2c0-0.1,0-0.2,0.1-0.2c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0-0.1c0-0.1-0.1-0.1-0.1-0.2
		C29.9,411.2,29.8,411.1,29.8,411z"/>
	<polygon class="st5" points="30.1,411.5 30.1,411.6 30.2,411.6 	"/>
	<path class="st5" d="M30.1,411.7C30.1,411.7,30.1,411.7,30.1,411.7C30.1,411.7,30.1,411.7,30.1,411.7
		C30.1,411.7,30.1,411.7,30.1,411.7C30.1,411.7,30.1,411.7,30.1,411.7z"/>
	<polygon class="st5" points="29.6,411.3 29.6,411.3 29.6,411.3 	"/>
	<polygon class="st5" points="29.6,411.3 29.6,411.3 29.6,411.3 	"/>
	<path class="st5" d="M29.6,411.2C29.6,411.2,29.6,411.2,29.6,411.2C29.6,411.2,29.6,411.2,29.6,411.2
		C29.6,411.1,29.6,411.1,29.6,411.2C29.6,411.1,29.6,411.2,29.6,411.2z"/>
	<path class="st5" d="M29.6,411.1C29.6,411.1,29.6,411.1,29.6,411.1C29.6,411.1,29.6,411.1,29.6,411.1
		C29.6,411.1,29.6,411.1,29.6,411.1z"/>
	<polygon class="st5" points="29.6,411.1 29.6,411.1 29.6,411.1 	"/>
	<path class="st5" d="M30.4,412.4C30.4,412.4,30.4,412.5,30.4,412.4C30.4,412.5,30.4,412.5,30.4,412.4
		C30.4,412.5,30.4,412.5,30.4,412.4C30.4,412.5,30.3,412.5,30.4,412.4c-0.1,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0.1,0.1,0.1,0.2,0.2c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.1,0-0.2
		c0-0.1,0-0.2,0-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1C30.5,412.4,30.5,412.4,30.4,412.4z"/>
	<path class="st5" d="M30.6,412.2L30.6,412.2L30.6,412.2C30.6,412.2,30.6,412.2,30.6,412.2L30.6,412.2
		C30.6,412.2,30.6,412.2,30.6,412.2z"/>
	<path class="st5" d="M29.4,413.7C29.4,413.7,29.4,413.7,29.4,413.7c0.1,0.1,0.1,0.2,0.2,0.2c0.1,0.1,0.3,0.2,0.4,0.3l0,0
		c0,0,0,0,0,0c0.1,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.2c0-0.1,0-0.2-0.1-0.3c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.1-0.1-0.2-0.2c-0.1-0.1-0.3-0.3-0.4-0.4c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0.1,0,0.1,0,0.2C29.3,413.4,29.4,413.5,29.4,413.7z"/>
	<polygon class="st5" points="30.1,415 30.1,415 30.1,415 30.1,415 	"/>
	<polygon class="st5" points="29.3,413.1 29.3,413.1 29.3,413.1 29.3,413.1 	"/>
	<path class="st5" d="M31.9,413.2c0,0.1-0.1,0.2-0.2,0.2c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c-0.1,0-0.2,0.1-0.2,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.2,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0l0,0c0,0,0.1,0,0.1-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0.1-0.1,0.1-0.2C31.9,413.5,31.9,413.4,31.9,413.2
		C31.9,413.3,31.9,413.2,31.9,413.2z"/>
	<path class="st5" d="M31.8,414.5C31.8,414.5,31.8,414.5,31.8,414.5C31.7,414.5,31.7,414.5,31.8,414.5
		C31.7,414.5,31.7,414.5,31.8,414.5C31.7,414.5,31.7,414.5,31.8,414.5C31.7,414.5,31.7,414.5,31.8,414.5
		C31.7,414.5,31.7,414.5,31.8,414.5C31.7,414.5,31.7,414.5,31.8,414.5C31.7,414.5,31.7,414.5,31.8,414.5
		C31.7,414.5,31.7,414.5,31.8,414.5c-0.1,0.1-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0.1c0,0,0,0,0,0c-0.2,0-0.3,0.2-0.3,0.3c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.2,0c0.1,0,0.2-0.1,0.3-0.1c0,0,0,0,0-0.1
		c0,0,0-0.1,0.1-0.1C31.7,414.7,31.8,414.6,31.8,414.5C31.8,414.5,31.8,414.5,31.8,414.5z"/>
	<polygon class="st5" points="31.6,415 31.6,414.9 31.6,414.9 	"/>
	<path class="st5" d="M31.8,414.5L31.8,414.5L31.8,414.5C31.8,414.5,31.8,414.5,31.8,414.5C31.8,414.5,31.8,414.5,31.8,414.5z"/>
	<path class="st5" d="M30.6,415C30.6,415,30.6,415,30.6,415L30.6,415C30.6,415,30.6,415,30.6,415c0,0.1,0.1,0.1,0.1,0.2
		c0,0,0-0.1,0.1-0.1c0,0,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0-0.1c0-0.1,0-0.2-0.1-0.3c0,0,0,0,0,0l0,0c0,0,0,0,0,0
		c-0.1-0.1-0.2-0.2-0.3-0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.2c0,0.2,0,0.3,0,0.5l0,0l0,0c0,0,0,0,0,0l0,0
		C30.3,414.6,30.5,414.8,30.6,415z"/>
	<path class="st5" d="M31.7,414L31.7,414C31.7,414,31.7,414,31.7,414C31.7,414,31.7,414,31.7,414C31.7,414,31.7,414,31.7,414
		c-0.1,0.1-0.2,0.1-0.3,0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.2,0.1c-0.1,0.1-0.1,0.2-0.1,0.4c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.2,0c0.1,0,0.2-0.1,0.3-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1
		c0-0.1,0.1-0.2,0.1-0.3c0,0,0,0,0,0C31.8,413.9,31.7,414,31.7,414z"/>
	<polygon class="st5" points="31.9,413.9 31.9,413.9 31.9,413.9 	"/>
	<polygon class="st5" points="31.3,414.1 31.3,414.1 31.3,414.1 31.3,414.1 	"/>
	<polygon class="st5" points="31.1,414.7 31.1,414.7 31.1,414.7 31.1,414.7 	"/>
	<path class="st5" d="M30.9,412.8c0,0-0.1,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0.1,0.1,0.2,0.2,0.3,0.4c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.2-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0-0.1,0-0.2-0.1-0.4c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.2-0.1-0.3
		C31.1,412.7,31,412.8,30.9,412.8z"/>
	<path class="st5" d="M31.1,412.5L31.1,412.5L31.1,412.5L31.1,412.5C31.1,412.5,31.1,412.5,31.1,412.5z"/>
	<polygon class="st5" points="31.4,413.4 31.4,413.4 31.4,413.4 31.4,413.4 	"/>
	<path class="st5" d="M31.4,413.4C31.4,413.4,31.4,413.4,31.4,413.4C31.4,413.4,31.4,413.4,31.4,413.4
		C31.4,413.4,31.4,413.4,31.4,413.4z"/>
	<path class="st5" d="M31.2,413.5C31.2,413.5,31.2,413.5,31.2,413.5C31.2,413.5,31.2,413.5,31.2,413.5z"/>
	<path class="st5" d="M30.3,412.7C30.3,412.7,30.3,412.7,30.3,412.7c0,0.2,0,0.4,0.2,0.6c0,0,0,0,0,0.1c0,0,0.1,0.1,0.1,0.1
		c0.1,0.1,0.1,0.1,0.2,0.2l0,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1
		c0,0,0,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.3,0-0.4
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0C30.8,413.2,30.4,413,30.3,412.7z"/>
	<path class="st5" d="M30.2,412.7C30.2,412.7,30.2,412.7,30.2,412.7C30.2,412.7,30.2,412.7,30.2,412.7
		C30.2,412.7,30.2,412.7,30.2,412.7z"/>
	<path class="st5" d="M30.3,413.6c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2
		c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.2,0.3c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.3-0.1-0.6-0.3-0.9c-0.1-0.1-0.2-0.2-0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1-0.1-0.1-0.1-0.1-0.2C30.3,413.3,30.3,413.4,30.3,413.6z"/>
	<path class="st5" d="M32.2,416.2C32.2,416.2,32.2,416.2,32.2,416.2C32.1,416.2,32.1,416.2,32.2,416.2L32.2,416.2
		C32.2,416.2,32.2,416.2,32.2,416.2C32.2,416.2,32.2,416.2,32.2,416.2z"/>
	<path class="st5" d="M32.1,416.2C32.1,416.2,32.1,416.2,32.1,416.2L32.1,416.2L32.1,416.2C32.1,416.2,32.1,416.2,32.1,416.2z"/>
	<polygon class="st5" points="32.1,416.2 32.1,416.2 32.1,416.2 	"/>
	<polygon class="st5" points="32.1,416.2 32.1,416.2 32.1,416.2 32.1,416.2 	"/>
	<rect x="31.9" y="416.2" transform="matrix(0.7071 -0.7071 0.7071 0.7071 -284.9712 144.4508)" class="st5" width="0" height="0"/>
	<polygon class="st5" points="32.1,416.3 32.1,416.2 32.1,416.2 	"/>
	<path class="st5" d="M32.2,416.3C32.2,416.3,32.2,416.3,32.2,416.3C32.2,416.3,32.2,416.3,32.2,416.3
		C32.2,416.3,32.2,416.3,32.2,416.3z"/>
	<polygon class="st2" points="32.1,416.2 32.1,416.2 32.1,416.2 	"/>
	<polygon class="st2" points="32.1,416.2 32.1,416.2 32.1,416.2 32.1,416.2 	"/>
	<path class="st11" d="M26.2,410.4C26.2,410.4,26.2,410.4,26.2,410.4"/>
	<path class="st5" d="M22.7,406.3C22.7,406.3,22.7,406.2,22.7,406.3c0-0.1,0-0.1-0.1-0.1C22.6,406.2,22.5,406.2,22.7,406.3
		C22.6,406.3,22.7,406.3,22.7,406.3z"/>
	<path class="st5" d="M23.7,406.9C23.7,406.9,23.7,406.9,23.7,406.9C23.7,406.9,23.7,406.8,23.7,406.9
		C23.7,406.8,23.7,406.9,23.7,406.9z"/>
	<path class="st5" d="M23.9,407.1c0,0,0-0.1-0.1-0.1C23.8,407,23.8,407.1,23.9,407.1z"/>
	<path class="st5" d="M23.7,406.7C23.7,406.7,23.8,406.7,23.7,406.7C23.8,406.7,23.7,406.7,23.7,406.7z"/>
	<path class="st5" d="M24.1,407.3C24.1,407.3,24.1,407.3,24.1,407.3C24,407.3,24,407.2,24.1,407.3C24,407.2,24,407.3,24.1,407.3z"/>
	<path class="st5" d="M23.4,406.9C23.4,406.8,23.5,406.8,23.4,406.9C23.5,406.8,23.5,406.8,23.4,406.9
		C23.5,406.8,23.4,406.8,23.4,406.9C23.4,406.9,23.4,406.9,23.4,406.9z"/>
	<path class="st5" d="M24.1,407.6C24.1,407.6,24.2,407.6,24.1,407.6C24.2,407.6,24.1,407.6,24.1,407.6z"/>
	<path class="st5" d="M23.8,406.6C23.8,406.6,23.8,406.6,23.8,406.6C23.8,406.6,23.8,406.6,23.8,406.6z"/>
	<path class="st5" d="M23.6,406.7C23.6,406.7,23.5,406.7,23.6,406.7C23.5,406.7,23.6,406.7,23.6,406.7z"/>
	<path class="st5" d="M24.9,406.6c0,0,0.1,0,0.1,0C25,406.6,25,406.6,24.9,406.6z"/>
	<path class="st5" d="M24.6,406.6C24.6,406.6,24.6,406.6,24.6,406.6c0,0,0.1,0,0.1,0C24.7,406.6,24.6,406.6,24.6,406.6z"/>
	<path class="st5" d="M25.1,406.6C25.1,406.6,25.1,406.6,25.1,406.6C25.2,406.6,25.2,406.6,25.1,406.6
		C25.2,406.6,25.2,406.6,25.1,406.6z"/>
	<path class="st5" d="M24.4,406.6C24.4,406.6,24.4,406.7,24.4,406.6C24.4,406.6,24.4,406.6,24.4,406.6
		C24.4,406.6,24.4,406.6,24.4,406.6z"/>
	<path class="st5" d="M24.4,406.9C24.4,406.9,24.4,407,24.4,406.9C24.4,406.9,24.4,406.9,24.4,406.9
		C24.4,406.9,24.4,406.9,24.4,406.9z"/>
	<path class="st5" d="M24.5,406.5C24.4,406.6,24.4,406.6,24.5,406.5C24.4,406.6,24.5,406.6,24.5,406.5
		C24.5,406.6,24.5,406.5,24.5,406.5z"/>
	<path class="st5" d="M24,406.5c-0.1,0-0.1,0-0.1,0C23.9,406.5,23.9,406.5,24,406.5C24,406.5,24,406.5,24,406.5z"/>
	<path class="st5" d="M23.1,405.9C23.1,405.9,23.1,405.9,23.1,405.9C23.1,405.9,23.1,405.9,23.1,405.9z"/>
	<path class="st5" d="M22.3,406.5c0,0,0-0.1,0-0.1C22.3,406.4,22.3,406.5,22.3,406.5z"/>
	<path class="st5" d="M23,407.6C23,407.6,23,407.7,23,407.6C23,407.7,23,407.6,23,407.6C23,407.6,23,407.6,23,407.6z"/>
	<path class="st5" d="M22.8,407.3C22.8,407.3,22.8,407.3,22.8,407.3C22.8,407.3,22.7,407.2,22.8,407.3
		C22.7,407.2,22.7,407.3,22.8,407.3z"/>
	<path class="st5" d="M22.8,407.3C22.8,407.3,22.8,407.3,22.8,407.3C22.8,407.4,22.8,407.3,22.8,407.3
		C22.8,407.3,22.8,407.3,22.8,407.3z"/>
	<polygon class="st5" points="22.5,407.5 22.5,407.5 22.5,407.5 	"/>
	<path class="st5" d="M22.6,407.6C22.6,407.6,22.7,407.6,22.6,407.6C22.7,407.6,22.6,407.6,22.6,407.6z"/>
	<path class="st5" d="M22.7,407.7C22.7,407.7,22.7,407.7,22.7,407.7c0,0,0,0.1,0,0.1C22.7,407.8,22.7,407.7,22.7,407.7z"/>
	<path class="st5" d="M23.2,406C23.2,406,23.2,406,23.2,406C23.2,406,23.2,406,23.2,406C23.2,406,23.2,406,23.2,406z"/>
	<path class="st5" d="M23.5,406.2C23.5,406.2,23.5,406.3,23.5,406.2C23.5,406.3,23.5,406.2,23.5,406.2z"/>
	<path class="st5" d="M23.5,406.3C23.5,406.3,23.5,406.3,23.5,406.3C23.5,406.3,23.5,406.3,23.5,406.3
		C23.5,406.3,23.5,406.3,23.5,406.3z"/>
	<path class="st5" d="M23.6,406.4C23.6,406.4,23.6,406.5,23.6,406.4C23.6,406.5,23.6,406.4,23.6,406.4z"/>
	<path class="st5" d="M25.3,406.6c0,0,0.1,0,0.1,0C25.4,406.6,25.3,406.6,25.3,406.6z"/>
	<path class="st5" d="M23.6,406.5C23.6,406.6,23.6,406.6,23.6,406.5C23.6,406.6,23.6,406.6,23.6,406.5z"/>
	<path class="st5" d="M22.6,406C22.6,406,22.6,406,22.6,406c0,0,0.1,0,0.1,0C22.6,406,22.6,406,22.6,406z"/>
	<path class="st5" d="M22.4,406.1C22.4,406.1,22.4,406.1,22.4,406.1c0,0,0.1-0.1,0.1-0.1C22.4,406,22.4,406.1,22.4,406.1z"/>
	<path class="st5" d="M27.5,408.3C27.5,408.3,27.5,408.3,27.5,408.3C27.5,408.3,27.6,408.3,27.5,408.3
		C27.6,408.3,27.6,408.3,27.5,408.3z"/>
	<path class="st5" d="M24.4,407.1C24.4,407.1,24.4,407.1,24.4,407.1C24.4,407.1,24.4,407.1,24.4,407.1z"/>
	<path class="st5" d="M24.4,407.4C24.4,407.5,24.4,407.5,24.4,407.4c0,0.1,0,0.1,0,0.1c0,0,0,0,0,0
		C24.4,407.5,24.4,407.5,24.4,407.4z"/>
	<path class="st5" d="M24.2,407.3c0,0,0.1,0,0.1,0.1c0,0,0,0,0.1,0c0,0,0,0,0,0C24.3,407.4,24.2,407.4,24.2,407.3z"/>
	<path class="st5" d="M24.3,407.2C24.3,407.2,24.3,407.1,24.3,407.2C24.3,407.1,24.3,407.2,24.3,407.2
		C24.3,407.2,24.3,407.2,24.3,407.2z"/>
	<path class="st5" d="M26.5,408.4c0-0.1,0-0.2,0-0.4C26.5,408.2,26.5,408.3,26.5,408.4C26.5,408.4,26.5,408.4,26.5,408.4z"/>
	<path class="st5" d="M24.9,406.7C24.8,406.7,24.8,406.7,24.9,406.7C24.8,406.6,24.8,406.7,24.9,406.7
		C24.9,406.7,24.9,406.7,24.9,406.7z"/>
	<path class="st5" d="M25.8,406.8c0,0-0.1,0-0.1,0C25.7,406.8,25.7,406.8,25.8,406.8C25.7,406.8,25.7,406.8,25.8,406.8z"/>
	<path class="st5" d="M23.7,407.3c-0.1-0.1-0.2-0.2-0.3-0.3C23.4,407,23.6,407.2,23.7,407.3C23.6,407.3,23.7,407.3,23.7,407.3z"/>
	<path class="st5" d="M23.4,406.9C23.4,406.9,23.4,406.9,23.4,406.9C23.4,406.9,23.4,406.9,23.4,406.9
		C23.4,406.9,23.4,406.9,23.4,406.9z"/>
	<path class="st5" d="M23.4,406.2C23.4,406.2,23.4,406.2,23.4,406.2C23.4,406.3,23.4,406.3,23.4,406.2
		C23.4,406.3,23.4,406.3,23.4,406.2z"/>
	<path class="st5" d="M24,407.6C24,407.6,24,407.6,24,407.6C24,407.6,24,407.6,24,407.6C24,407.6,24,407.6,24,407.6z"/>
	<path class="st5" d="M24.4,407.6C24.3,407.6,24.3,407.6,24.4,407.6C24.3,407.6,24.3,407.7,24.4,407.6
		C24.4,407.7,24.4,407.6,24.4,407.6z"/>
	<path class="st5" d="M24.4,407.6C24.4,407.6,24.4,407.6,24.4,407.6C24.4,407.6,24.4,407.6,24.4,407.6z"/>
	<path class="st5" d="M25.4,406.7c0.1,0,0.1,0.1,0.2,0.1C25.5,406.7,25.5,406.7,25.4,406.7z"/>
	<path class="st5" d="M23.8,407.5c0,0-0.1-0.1-0.1-0.1C23.7,407.4,23.8,407.4,23.8,407.5z"/>
	<path class="st5" d="M26.5,408.3C26.5,408.4,26.5,408.4,26.5,408.3L26.5,408.3C26.5,408.4,26.5,408.4,26.5,408.3z"/>
	<path class="st5" d="M23.3,406.2C23.3,406.2,23.3,406.2,23.3,406.2C23.3,406.2,23.3,406.2,23.3,406.2
		C23.3,406.2,23.3,406.2,23.3,406.2z"/>
	<path class="st5" d="M26.9,408.1C27,408.1,27,408.1,26.9,408.1C27,408.1,27,408.1,26.9,408.1z"/>
	<path class="st5" d="M26.5,408.3C26.5,408.3,26.5,408.3,26.5,408.3L26.5,408.3z"/>
	<path class="st5" d="M26.1,406.9c-0.1,0-0.2,0-0.2,0C25.9,406.8,26,406.9,26.1,406.9C26.1,406.9,26.1,406.9,26.1,406.9z"/>
	<path class="st5" d="M26.5,407.7C26.5,407.7,26.5,407.7,26.5,407.7c0,0.1,0,0.2,0,0.3C26.5,407.9,26.5,407.8,26.5,407.7z"/>
	<path class="st5" d="M26.3,407.1C26.2,407.1,26.2,407.1,26.3,407.1c0,0.1,0,0.1,0.1,0.2C26.3,407.2,26.3,407.1,26.3,407.1z"/>
	<path class="st5" d="M28.1,409.4L28.1,409.4c0,0.1-0.1,0.2-0.2,0.3C28,409.5,28.1,409.4,28.1,409.4z"/>
	<polygon class="st5" points="26.5,408.4 26.5,408.4 26.5,408.4 	"/>
	<path class="st5" d="M28.1,409.3c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2-0.1-0.3c0,0.1,0.1,0.2,0.1,0.3C28.1,409.2,28.1,409.2,28.1,409.3z"
		/>
	<path class="st5" d="M27.9,408.6c0,0,0.1,0.1,0.1,0.2C28,408.7,28,408.7,27.9,408.6z"/>
	<path class="st5" d="M27.7,408.4c0,0,0.1,0.1,0.1,0.1C27.8,408.5,27.8,408.4,27.7,408.4z"/>
	<path class="st5" d="M22.3,407.4C22.3,407.4,22.3,407.4,22.3,407.4C22.3,407.4,22.3,407.4,22.3,407.4z"/>
	<path class="st5" d="M27.2,408.1c0,0,0.1,0,0.1,0C27.3,408.2,27.2,408.1,27.2,408.1z"/>
	<path class="st5" d="M26.7,408.2C26.7,408.2,26.7,408.2,26.7,408.2C26.7,408.2,26.7,408.2,26.7,408.2z"/>
	<path class="st5" d="M26.1,413.8C26.1,413.8,26.1,413.8,26.1,413.8C26.2,413.8,26.2,413.8,26.1,413.8
		C26.2,413.8,26.2,413.8,26.1,413.8z"/>
	<path class="st5" d="M25.6,412.5C25.6,412.5,25.6,412.5,25.6,412.5C25.6,412.5,25.6,412.5,25.6,412.5
		C25.6,412.5,25.6,412.5,25.6,412.5z"/>
	<path class="st5" d="M26.7,413.7c0,0,0-0.1,0-0.1C26.7,413.6,26.7,413.6,26.7,413.7z"/>
	<path class="st5" d="M26.3,413.9C26.3,413.9,26.3,413.9,26.3,413.9C26.3,413.9,26.3,413.9,26.3,413.9z"/>
	<path class="st5" d="M25.8,414.6C25.8,414.6,25.8,414.6,25.8,414.6C25.8,414.6,25.8,414.6,25.8,414.6
		C25.8,414.6,25.8,414.6,25.8,414.6z"/>
	<path class="st5" d="M25.7,413.9C25.7,413.9,25.7,413.9,25.7,413.9C25.7,413.9,25.7,413.9,25.7,413.9z"/>
	<path class="st5" d="M26,413.7C26,413.7,26,413.7,26,413.7C26,413.7,26,413.7,26,413.7z"/>
	<path class="st5" d="M25.7,414.2C25.7,414.2,25.7,414.2,25.7,414.2C25.7,414.2,25.7,414.2,25.7,414.2z"/>
	<path class="st5" d="M24.7,413.9C24.7,413.9,24.7,413.9,24.7,413.9C24.7,413.9,24.7,413.9,24.7,413.9
		C24.7,413.9,24.7,413.9,24.7,413.9z"/>
	<path class="st5" d="M24.5,413.9C24.5,413.9,24.5,413.9,24.5,413.9C24.5,413.9,24.4,413.9,24.5,413.9
		C24.4,413.9,24.5,413.9,24.5,413.9z"/>
	<path class="st5" d="M25,412.6C25,412.6,25,412.6,25,412.6C25,412.6,25,412.6,25,412.6z"/>
	<path class="st5" d="M24.4,414C24.4,414,24.4,414,24.4,414C24.4,414,24.4,414,24.4,414C24.4,414,24.4,414,24.4,414z"/>
	<path class="st5" d="M25.2,412.9c0-0.1-0.1-0.1-0.1-0.2c0.1,0.1,0.2,0.3,0.2,0.4C25.2,413,25.2,413,25.2,412.9z"/>
	<path class="st5" d="M25.2,413.2C25.2,413.2,25.2,413.2,25.2,413.2C25.2,413.2,25.2,413.2,25.2,413.2
		C25.2,413.2,25.2,413.2,25.2,413.2z"/>
	<path class="st5" d="M24.7,413.6C24.7,413.6,24.7,413.6,24.7,413.6C24.7,413.6,24.7,413.7,24.7,413.6
		C24.7,413.7,24.7,413.7,24.7,413.6z"/>
	<path class="st5" d="M27.3,415.2c0,0-0.1,0-0.1,0C27.3,415.3,27.3,415.3,27.3,415.2z"/>
	<path class="st5" d="M27.5,410.7C27.5,410.7,27.4,410.7,27.5,410.7C27.4,410.7,27.5,410.7,27.5,410.7z"/>
	<path class="st5" d="M27.4,411c0,0.1,0,0.2,0.1,0.3C27.4,411.2,27.4,411.1,27.4,411z"/>
	<path class="st5" d="M27.4,411.5c0-0.1,0-0.1,0-0.2C27.5,411.4,27.4,411.5,27.4,411.5C27.4,411.5,27.4,411.5,27.4,411.5z"/>
	<path class="st5" d="M27,415.3C27,415.3,27.1,415.3,27,415.3C27.1,415.3,27,415.3,27,415.3C27,415.3,27,415.3,27,415.3z"/>
	<path class="st5" d="M27.9,413C27.9,413,27.9,413,27.9,413C27.9,413,27.9,413,27.9,413C27.9,413,27.9,413,27.9,413z"/>
	<path class="st5" d="M27.9,410.1C27.9,410.1,27.9,410.1,27.9,410.1c0,0.1-0.1,0.2-0.2,0.2C27.8,410.3,27.9,410.2,27.9,410.1z"/>
	<path class="st5" d="M27.6,410.5C27.6,410.5,27.6,410.5,27.6,410.5C27.6,410.6,27.6,410.6,27.6,410.5
		C27.6,410.6,27.6,410.6,27.6,410.5z"/>
	<path class="st5" d="M28.1,409.6c0,0.2-0.1,0.3-0.2,0.4C28,409.9,28,409.8,28.1,409.6z"/>
	<path class="st5" d="M27.5,415.2C27.5,415.1,27.5,415.1,27.5,415.2C27.5,415.1,27.5,415.2,27.5,415.2
		C27.4,415.2,27.5,415.2,27.5,415.2z"/>
	<path class="st5" d="M24.2,414.1C24.2,414.1,24.2,414.1,24.2,414.1C24.2,414.1,24.1,414.1,24.2,414.1
		C24.1,414.1,24.1,414.1,24.2,414.1z"/>
	<path class="st5" d="M27.9,413.1c0,0.1,0,0.1,0,0.2C28,413.2,28,413.1,27.9,413.1z"/>
	<path class="st5" d="M27.7,414.9C27.7,414.9,27.6,414.9,27.7,414.9C27.6,414.9,27.7,414.9,27.7,414.9z"/>
	<path class="st5" d="M27.6,414.5C27.6,414.5,27.6,414.5,27.6,414.5C27.6,414.5,27.6,414.5,27.6,414.5
		C27.6,414.5,27.6,414.5,27.6,414.5z"/>
	<path class="st5" d="M27.7,414.8C27.7,414.8,27.7,414.8,27.7,414.8C27.7,414.8,27.7,414.8,27.7,414.8
		C27.7,414.8,27.7,414.8,27.7,414.8z"/>
	<path class="st5" d="M23.9,412.7C24,412.7,24,412.7,23.9,412.7C24,412.7,24,412.7,23.9,412.7z"/>
	<path class="st5" d="M23.3,409.3C23.3,409.3,23.3,409.3,23.3,409.3C23.3,409.3,23.3,409.3,23.3,409.3z"/>
	<path class="st5" d="M23.1,409.3C23.1,409.3,23.1,409.2,23.1,409.3C23.1,409.2,23.1,409.3,23.1,409.3z"/>
	<path class="st5" d="M22.6,409.1C22.6,409.1,22.6,409.1,22.6,409.1C22.6,409,22.6,409,22.6,409.1C22.6,409,22.6,409,22.6,409.1z"/>
	<path class="st5" d="M23.4,409.3C23.4,409.3,23.4,409.3,23.4,409.3C23.4,409.3,23.4,409.3,23.4,409.3z"/>
	<path class="st5" d="M24.1,409.9C24.1,409.9,24.2,409.9,24.1,409.9C24.1,409.9,24.1,409.8,24.1,409.9
		C24.1,409.8,24.1,409.8,24.1,409.9z"/>
	<path class="st5" d="M23.8,409.5c0,0,0.1,0.1,0.1,0.1c-0.1-0.1-0.1-0.2-0.2-0.2C23.8,409.4,23.8,409.5,23.8,409.5z"/>
	<path class="st5" d="M21.9,407.6C21.9,407.6,21.9,407.6,21.9,407.6C21.9,407.6,21.9,407.6,21.9,407.6z"/>
	<path class="st5" d="M24.7,410.4C24.8,410.4,24.8,410.4,24.7,410.4C24.8,410.4,24.7,410.4,24.7,410.4
		C24.7,410.3,24.7,410.4,24.7,410.4z"/>
	<path class="st5" d="M22,407.6C22,407.6,22,407.6,22,407.6C22,407.6,22,407.6,22,407.6C22,407.6,22,407.6,22,407.6z"/>
	<path class="st5" d="M22.1,408.7C22.1,408.7,22.1,408.7,22.1,408.7C22.1,408.7,22.1,408.7,22.1,408.7z"/>
	<path class="st5" d="M22.1,407.5C22.1,407.4,22.1,407.4,22.1,407.5C22.1,407.4,22.1,407.4,22.1,407.5z"/>
	<path class="st5" d="M21.8,407.7C21.8,407.7,21.8,407.7,21.8,407.7C21.8,407.7,21.8,407.7,21.8,407.7
		C21.8,407.7,21.8,407.7,21.8,407.7z"/>
	<path class="st5" d="M22,408.7C22,408.7,22,408.7,22,408.7C22,408.7,22,408.7,22,408.7C22,408.7,22,408.7,22,408.7z"/>
	<path class="st5" d="M22,408.6c0,0,0-0.1,0-0.1C22,408.5,22,408.5,22,408.6z"/>
	<path class="st5" d="M22.8,412.6C22.8,412.6,22.8,412.6,22.8,412.6C22.8,412.6,22.8,412.6,22.8,412.6z"/>
	<path class="st5" d="M23,412.5c-0.1,0-0.1,0-0.1,0C22.9,412.5,23,412.5,23,412.5C23.1,412.5,23,412.5,23,412.5z"/>
	<path class="st5" d="M23.9,414c-0.1,0-0.1,0-0.2-0.1C23.8,414,23.8,414,23.9,414z"/>
	<path class="st5" d="M23.1,412.5C23.2,412.5,23.2,412.6,23.1,412.5C23.2,412.6,23.2,412.5,23.1,412.5z"/>
	<path class="st5" d="M23.1,413.7C23.1,413.7,23.1,413.7,23.1,413.7C23.1,413.7,23.1,413.7,23.1,413.7
		C23.1,413.7,23.1,413.7,23.1,413.7z"/>
	<path class="st5" d="M23.5,413.9C23.5,413.9,23.5,413.9,23.5,413.9C23.5,413.9,23.5,413.9,23.5,413.9
		C23.5,413.9,23.5,413.9,23.5,413.9z"/>
	<path class="st5" d="M22.7,412.7C22.7,412.7,22.7,412.7,22.7,412.7C22.7,412.7,22.7,412.7,22.7,412.7z"/>
	<path class="st5" d="M23.8,412.9C23.8,412.9,23.8,412.9,23.8,412.9C23.8,412.9,23.8,412.9,23.8,412.9z"/>
	<path class="st5" d="M24.8,410.8c0,0,0.1,0,0.1,0C24.9,410.8,24.9,410.8,24.8,410.8z"/>
	<path class="st5" d="M22.2,407.4C22.2,407.4,22.2,407.4,22.2,407.4C22.2,407.4,22.2,407.4,22.2,407.4
		C22.2,407.4,22.2,407.4,22.2,407.4z"/>
	<path class="st5" d="M23.5,411.1c0,0,0.1-0.1,0.2-0.1C23.6,411,23.5,411.1,23.5,411.1z"/>
	<path class="st5" d="M24.5,410.8C24.5,410.8,24.5,410.8,24.5,410.8C24.5,410.8,24.5,410.8,24.5,410.8
		C24.5,410.8,24.5,410.8,24.5,410.8z"/>
	<path class="st5" d="M23.8,410.9C23.8,410.9,23.8,410.9,23.8,410.9C23.8,410.9,23.8,410.9,23.8,410.9z"/>
	<path class="st5" d="M23.9,412.4C23.9,412.4,23.9,412.4,23.9,412.4C23.9,412.4,23.9,412.4,23.9,412.4z"/>
	<path class="st5" d="M23.4,411.2C23.4,411.2,23.5,411.1,23.4,411.2C23.5,411.1,23.4,411.2,23.4,411.2z"/>
	<path class="st5" d="M26.1,414.4c-0.1,0,0,0.1,0,0.2c0,0,0.1,0.1,0.1,0.1c0.1,0,0,0,0-0.1c0-0.1,0-0.1,0-0.1c0,0,0-0.1,0-0.1
		C26.3,414.4,26.2,414.4,26.1,414.4z"/>
	<path class="st5" d="M22.8,406c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0C22.9,406.2,22.8,406.1,22.8,406z"/>
	<path class="st5" d="M23,406.7c0-0.2-0.1-0.6-0.2-0.4C22.9,406.4,22.9,406.6,23,406.7z"/>
	<path class="st5" d="M23.6,408.1c0-0.1-0.1-0.1-0.1-0.2c0-0.1,0.1-0.1,0.2-0.1c0,0,0.1,0,0.1-0.1c0,0,0-0.1-0.1-0.1
		c-0.1-0.1-0.1-0.2-0.2-0.2c-0.1-0.2-0.3-0.3-0.2-0.5c0-0.1,0.1-0.2,0.1-0.3c0,0,0-0.1,0-0.1c0-0.1-0.1-0.1-0.2-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0.2,0.1,0.6,0,0.7c-0.1-0.1-0.2-0.3-0.3-0.5c0,0,0-0.1-0.1-0.1c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2-0.1
		c0,0.1,0,0.2,0,0.3c0,0.1,0,0.1,0.1,0.2c0,0.1,0.1,0.1,0.1,0.1c0.1,0.1,0.1,0.2,0.2,0.2c0.1,0.1,0.1,0.1,0.1,0.2c0,0,0,0.1,0,0.1
		c0,0,0.1,0.1,0.1,0.1c0.1,0,0.2,0.1,0.2,0.2C23.4,407.8,23.4,408,23.6,408.1z"/>
	<path class="st5" d="M22.8,406.2C22.8,406.1,22.8,406.1,22.8,406.2L22.8,406.2z"/>
	<path class="st5" d="M23.6,408.3c0.1,0.1,0.3,0.2,0.4,0.1C23.9,408.1,23.6,408.1,23.6,408.3z"/>
	<path class="st5" d="M23.1,406.1C23.1,406.1,23.1,406.2,23.1,406.1c0,0.1,0.1,0.1,0.1,0.1C23.2,406.2,23.2,406.1,23.1,406.1z"/>
	<path class="st5" d="M23.4,406.7c0.2-0.1,0.1-0.3-0.1-0.4C23.4,406.4,23.4,406.5,23.4,406.7z"/>
	<path class="st5" d="M22.1,407.8C22.1,407.8,22.1,407.8,22.1,407.8C22.1,407.7,22,407.7,22.1,407.8c-0.1-0.1-0.1-0.1-0.1,0
		C22,407.8,22.1,407.8,22.1,407.8z"/>
	<path class="st5" d="M22,408c-0.1,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0C22.1,408.2,22.1,408.1,22,408z"/>
	<path class="st5" d="M22.6,407.8c0,0,0-0.1,0-0.1c0,0-0.1,0-0.1,0C22.4,407.7,22.5,407.7,22.6,407.8z"/>
	<path class="st5" d="M22.2,408.4C22.2,408.4,22.1,408.4,22.2,408.4c-0.1,0-0.1,0.1-0.1,0.1C22.1,408.6,22.2,408.5,22.2,408.4
		C22.2,408.5,22.2,408.5,22.2,408.4z"/>
	<path class="st5" d="M24.1,408.4C24.1,408.4,24.1,408.4,24.1,408.4C24.1,408.4,24.1,408.4,24.1,408.4z"/>
	<path class="st5" d="M22.3,407.5c0,0-0.1,0-0.1,0C22.2,407.5,22.2,407.5,22.3,407.5c-0.1,0-0.1,0-0.1,0
		C22.3,407.6,22.3,407.6,22.3,407.5z"/>
	<path class="st5" d="M22.1,408C22.1,408,22.1,408,22.1,408C22.2,408,22.2,408,22.1,408z"/>
	<path class="st5" d="M24.7,409.5c0.1-0.1,0.1-0.2,0.1-0.3c-0.1-0.1-0.3-0.1-0.4-0.2c0-0.1,0-0.1,0-0.1c-0.1,0-0.3-0.1-0.4-0.1
		c-0.1,0-0.1,0-0.1-0.1c0-0.1-0.1-0.1-0.1-0.1c-0.2,0-0.5,0-0.7-0.1c-0.2-0.1-0.3-0.2-0.5-0.4c-0.1-0.1-0.1-0.4-0.3-0.4
		c-0.1,0-0.1,0.1-0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0.1,0.1,0.2,0.1,0.2c0.1,0,0.2,0.1,0.2,0.2
		c-0.2-0.1-0.6-0.3-0.4,0c0.1,0.1,0.2,0.2,0.3,0.3c0.2,0.1,0.2,0.1,0.4,0c0,0,0.1,0,0.2,0c0.1,0,0,0.1,0,0.2c0,0.1,0.1,0.1,0.1,0.1
		c0.1,0,0.1,0,0.1-0.1c0-0.1,0.4,0.2,0.4,0.2c0.2,0.1,0.3,0.2,0.5,0.2C24.5,409.5,24.6,409.6,24.7,409.5z"/>
	<path class="st5" d="M22.1,408.2c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.1,0c0-0.1-0.1-0.1-0.1-0.1c0,0,0,0,0,0
		C22.1,408.1,22.1,408.1,22.1,408.2z"/>
	<path class="st5" d="M26.3,410.5C26.3,410.5,26.3,410.4,26.3,410.5C26.3,410.4,26.3,410.5,26.3,410.5
		C26.3,410.5,26.3,410.5,26.3,410.5z"/>
	<path class="st5" d="M26.3,410.4C26.3,410.4,26.3,410.4,26.3,410.4C26.3,410.4,26.3,410.4,26.3,410.4z"/>
	<path class="st5" d="M26.5,409.5C26.5,409.5,26.5,409.5,26.5,409.5C26.5,409.5,26.5,409.5,26.5,409.5z"/>
	<path class="st5" d="M26.5,411.3c-0.1-0.1-0.2-0.3-0.2-0.5C26.3,410.9,26.4,411.1,26.5,411.3z"/>
	<path class="st5" d="M23,405.9c-0.1,0-0.1,0-0.2,0C22.9,405.9,22.9,405.9,23,405.9z"/>
	<path class="st5" d="M24,408c0,0,0,0.1-0.1,0.1c0,0,0,0.1,0.1,0.1c0.1,0.1,0.2,0.1,0.2,0.1c0.1,0,0.2-0.1,0.1-0.1
		C24.3,408.2,24.2,408.1,24,408c0.2,0,0.2-0.1,0.3-0.1c0,0,0.1,0,0.1,0.1c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0.1,0.1,0.1
		c0.1,0.1,0.2,0.1,0.3,0.1c0.1,0,0.1,0,0.1-0.1c0.1,0,0.2-0.1,0.1,0.1c0,0.1-0.2,0.1-0.3,0.1c-0.1,0-0.1,0-0.1,0.1
		c0,0.1,0.2,0.2,0.3,0.2c0.2,0,0.3-0.1,0.3-0.2c0,0,0.1,0,0.1,0c0,0,0,0.1,0,0.1c0,0-0.1,0.1,0,0.2c0.1,0,0.2,0.1,0.3,0.1
		c0.1,0,0.2-0.1,0.1-0.2c-0.1,0-0.1,0-0.2-0.1c0.1-0.1,0-0.3,0.1-0.2c0,0,0,0.1,0,0.1c0,0,0.1,0.1,0.1,0.1c0.1,0,0.1,0.1,0.2,0.1
		c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0.1,0c0,0-0.1,0.2-0.1,0.2c0,0-0.1,0-0.1,0c0,0-0.1,0.1-0.1,0.1c-0.1,0.1-0.1,0.1-0.2,0.2
		c0.2,0.1,0.3,0.1,0.4,0c0,0,0-0.1,0.1-0.1c0,0,0.1,0,0.1,0c0,0,0,0.1-0.1,0.1c-0.1,0.1-0.2,0.2-0.4,0.1c-0.1,0-0.1-0.1-0.2,0
		c-0.1,0-0.1,0.1-0.2,0.1c0,0-0.1,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0.1,0.1c0.1,0,0.2,0,0.3-0.1c0.1-0.1,0.2-0.3,0.3-0.1
		c-0.1,0-0.1,0.1-0.2,0.2c0,0.1,0,0.3,0.1,0.3c0.1-0.1,0-0.4,0.2-0.4c0,0.1,0,0.2-0.1,0.3c0,0.1,0,0.1,0,0.2c0,0.1,0.2,0.2,0.2,0.1
		c0.1-0.4,0.2-0.9,0.2-1.4c0-0.2,0-0.5,0-0.7c0-0.1,0-0.2-0.1-0.3c0-0.1-0.1,0-0.2,0c0,0-0.1,0-0.2-0.1c0,0,0,0,0-0.1
		c0-0.1,0,0,0.1,0c0.1,0,0.2-0.2,0.1-0.3c-0.1,0-0.1,0-0.2,0c-0.1,0-0.1,0-0.2,0c-0.1-0.1-0.2-0.1-0.3-0.2c-0.1,0-0.2-0.1-0.2,0
		c-0.1,0.1,0.1,0.1,0.2,0.1c0.1,0,0.1,0,0.2,0.1c0,0.1,0,0-0.1,0c-0.1,0-0.1,0-0.1,0.1c0,0.1-0.1,0.1-0.2,0
		c-0.1-0.1-0.1-0.2-0.1-0.2c-0.1-0.1-0.2-0.1-0.3-0.1c-0.1,0-0.2-0.1-0.3-0.1c-0.1,0,0,0.2,0,0.2c0,0.1,0.2,0.1,0.3,0.2
		c0.1,0.1,0.4,0.1,0.4,0.3c0.1,0.2-0.4,0.2-0.5,0c0,0-0.1-0.1-0.1-0.1c0,0.1,0,0.1,0,0.2c0,0.1,0.3,0.1,0.4,0.2
		c0.2,0.1,0.3,0.2,0.5,0.2c0.2,0,0.2-0.1,0.2-0.2c0,0.2,0,0.4-0.2,0.4c-0.2,0-0.4-0.2-0.6-0.3c-0.2-0.1-0.5-0.1-0.7-0.1
		c-0.2,0-0.4,0-0.5,0.2C23.9,408.1,23.9,408,24,408z"/>
	<path class="st5" d="M26.4,410c0-0.2,0-0.4,0.1-0.6C26.4,409.6,26.4,409.8,26.4,410z"/>
	<path class="st5" d="M25.3,408.9c-0.2-0.1-0.3,0-0.3,0.3C25.1,409.1,25.4,409.2,25.3,408.9z"/>
	<path class="st5" d="M25,408.9C25,408.9,25,408.9,25,408.9c0.1-0.1,0-0.1,0-0.2c-0.1,0-0.2-0.1-0.3-0.1c-0.1,0-0.1,0.2-0.1,0.2
		C24.7,409,24.9,409,25,408.9z"/>
	<path class="st5" d="M24.7,407.2c0.1,0,0.2,0.1,0.2,0.1C24.9,407.3,24.7,407.1,24.7,407.2z"/>
	<path class="st5" d="M24.1,408.4c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0.1,0.1c0.1,0,0.2,0.1,0.2,0.1c0,0,0,0,0.1,0c0,0-0.1-0.1-0.1-0.1
		C24.3,408.5,24.2,408.5,24.1,408.4C24.1,408.4,24.1,408.4,24.1,408.4z"/>
	<path class="st5" d="M24.6,407.1C24.5,407.1,24.5,407.2,24.6,407.1C24.6,407.2,24.6,407.2,24.6,407.1z"/>
	<path class="st5" d="M24.8,407.5C24.8,407.5,24.8,407.5,24.8,407.5C24.8,407.5,24.8,407.5,24.8,407.5z"/>
	<path class="st5" d="M25,407.5c0,0-0.1-0.1-0.1-0.1c0,0-0.1,0-0.1,0c0,0,0,0.1,0,0.1C24.8,407.5,24.9,407.5,25,407.5z"/>
	<path class="st5" d="M28.1,409.4c0,0.1,0,0.2,0,0.3C28.1,409.5,28.1,409.5,28.1,409.4z"/>
	<path class="st5" d="M28,408.9c-0.1-0.2-0.3-0.5-0.5-0.6c-0.3-0.1-0.5-0.1-0.7,0.1c-0.3,0.2-0.3,0.7-0.2,1.1
		c0.1,0.2,0.1,0.4,0.2,0.7c0.1,0.2,0.2,0.5,0.3,0.7c0.1,0.3,0,0.6-0.2,0.7c-0.3,0.1-0.6-0.3-0.7-0.6c-0.2-0.3-0.4-0.8-0.4-1.1
		c-0.1,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.1,0c0-0.1-0.1-0.3-0.2-0.3c-0.1,0-0.2-0.1-0.3-0.1c0,0-0.1,0-0.1-0.1c0,0,0-0.1,0-0.1
		c0-0.1-0.1,0.1-0.1,0.1c0,0.1,0,0.2,0,0.2c0,0.1-0.1,0.1-0.2,0c-0.2-0.1-0.3-0.2-0.5-0.2c0.3,0.5,0.8,0.8,1.1,1.2
		c0.2,0.3,0.3,0.5,0.4,0.8c0.1,0.3,0.1,0.5,0.1,0.8c0,0.1,0,0.3,0.1,0.4c0.1,0.1,0.2,0.1,0.2,0.2c0.2,0.1,0.4,0.1,0.5,0.3
		c0.3,0.3,0.4,0.7,0.3,1c0,0.1-0.1,0.3-0.3,0.2c-0.2-0.1-0.4-0.3-0.6-0.2c-0.1,0-0.1,0.2,0,0.2c0.1,0,0.1,0,0.2,0
		c0.1,0,0.2,0.1,0.3,0.1c0.1,0,0.1,0,0.1,0.1c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c-0.1,0,0,0.1,0,0.2c0.1,0,0.1,0,0.2,0
		c0.1,0,0.2,0.1,0.2,0.2c0,0.1,0,0.2,0.1,0.2c0.1,0,0.2,0,0.3,0c0.1,0,0.2-0.1,0.2-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0.1,0
		c0.1,0,0.2,0,0.1-0.1c0-0.1-0.2-0.1-0.2-0.2c0.1-0.3,0.1-0.5,0.2-0.7c0-0.1,0.1-0.2,0.1-0.3c0-0.1,0.1-0.2,0-0.3
		c-0.1-0.2-0.4-0.2-0.5-0.3c-0.1,0-0.2-0.1-0.3-0.2c-0.1-0.1-0.1-0.2-0.1-0.4c0-0.1,0-0.2,0-0.2c0-0.1,0-0.2-0.1-0.2
		c0.5,0.1,0.7-0.4,0.5-0.9c-0.1-0.3-0.2-0.5-0.3-0.8c-0.1-0.3-0.2-0.5-0.3-0.8c0-0.2,0-0.5,0.1-0.6c0.1-0.1,0.2-0.3,0.4-0.3
		c0.2,0,0.4,0.3,0.3,0.4c0,0.1-0.1,0.1-0.2,0.1c-0.1,0.1-0.2,0.1-0.2,0.2c0,0.1,0,0.2,0,0.3c0.2,0,0.4-0.2,0.5-0.4
		c0.1,0.3-0.3,0.3-0.4,0.5c0,0.1,0,0.1,0,0.2c0.1,0,0.1,0,0.2,0c0.1-0.1,0.2-0.2,0.2-0.3c0,0,0,0.1,0,0.1c0,0.1-0.1,0.1-0.1,0.2
		c-0.1,0.1-0.2,0.2-0.2,0.3c0.2,0,0.3-0.1,0.4-0.3C27.9,409.6,28.1,409.3,28,408.9z M25.4,410.3c0,0.1-0.1,0.2-0.2,0.1
		C25.2,410.3,25.3,410.3,25.4,410.3c-0.2-0.3-0.3-0.2-0.4-0.2c0,0-0.1,0-0.1-0.1c0,0,0,0,0.1,0c0.1,0,0.2,0,0.2-0.1
		c0-0.1-0.2-0.3,0-0.2C25.4,409.8,25.5,410.2,25.4,410.3z M27.4,413.4c0,0,0-0.1,0.1-0.1c0-0.1,0-0.2,0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0.1,0,0.2,0,0.2c0,0-0.1,0.2-0.2,0.1C27.4,413.5,27.4,413.4,27.4,413.4z"/>
	<path class="st5" d="M26.9,409.4C26.9,409.4,26.9,409.4,26.9,409.4C26.9,409.4,26.9,409.4,26.9,409.4z"/>
	<path class="st5" d="M26.5,414.8c0,0.1-0.1,0.1,0,0.1C26.7,415.1,26.8,414.8,26.5,414.8z"/>
	<path class="st5" d="M25.8,414.3C25.8,414.3,25.8,414.3,25.8,414.3C25.8,414.3,25.8,414.3,25.8,414.3c0,0,0.1,0.1,0.1,0
		c0,0,0-0.1,0-0.1C25.9,414.1,25.8,414.2,25.8,414.3z"/>
	<path class="st5" d="M26.2,414.1c0.1-0.1-0.2-0.1-0.2-0.1c0.1,0,0,0.1,0,0c0,0,0,0.1,0,0.1C26,414.1,26.1,414.1,26.2,414.1z"/>
	<path class="st5" d="M26.7,411.5C26.7,411.5,26.7,411.5,26.7,411.5C26.7,411.5,26.7,411.5,26.7,411.5z"/>
	<path class="st5" d="M26,414.6c0,0,0,0.2,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.1-0.1C26.1,414.7,26.1,414.6,26,414.6z"/>
	<path class="st5" d="M27,409.5C27.1,409.6,27.1,409.6,27,409.5C27.1,409.6,27,409.6,27,409.5z"/>
	<path class="st5" d="M26.9,409.4c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0.1C26.9,409.3,26.9,409.3,26.9,409.4z"/>
	<path class="st5" d="M27.3,408.9c-0.1,0.1-0.2,0.1-0.3,0.2c0,0,0.1-0.1,0.1-0.1C27.1,409,27.2,408.9,27.3,408.9z"/>
	<path class="st5" d="M27.8,409.9c0.1-0.1,0.1-0.1,0.1-0.2C27.9,409.7,27.8,409.8,27.8,409.9z"/>
	<path class="st5" d="M27,409.7C27,409.7,27,409.7,27,409.7C27,409.7,27,409.7,27,409.7C27,409.7,27,409.7,27,409.7z"/>
	<path class="st5" d="M27.2,408.5C27.2,408.5,27.2,408.5,27.2,408.5C27.2,408.5,27.2,408.5,27.2,408.5z"/>
	<path class="st5" d="M27.4,408.8C27.4,408.8,27.4,408.8,27.4,408.8C27.4,408.8,27.4,408.8,27.4,408.8
		C27.4,408.8,27.4,408.8,27.4,408.8z"/>
	<path class="st5" d="M27.1,408.5C27.1,408.5,27.1,408.5,27.1,408.5C27.1,408.5,27.1,408.5,27.1,408.5
		C27.1,408.5,27.1,408.5,27.1,408.5z"/>
	<path class="st5" d="M23.2,412.8c0,0,0.1,0.1,0.1,0.1C23.3,412.8,23.3,412.8,23.2,412.8c0-0.1-0.2-0.2-0.1,0c0,0,0,0,0,0
		C23.1,412.8,23.1,412.8,23.2,412.8z"/>
	<path class="st5" d="M22.9,413c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0.1,0,0.1-0.1C23,413.1,23,413,22.9,413
		C22.9,412.9,22.9,413,22.9,413z"/>
	<path class="st5" d="M22.9,413.2C22.9,413.2,22.9,413.2,22.9,413.2C22.9,413.2,22.9,413.2,22.9,413.2z"/>
	<path class="st5" d="M23.1,413.4C23.1,413.4,23.1,413.4,23.1,413.4C23.1,413.4,23.1,413.4,23.1,413.4c0,0-0.1,0.1-0.1,0.1
		c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0C23.2,413.5,23.1,413.5,23.1,413.4z"/>
	<path class="st5" d="M23,412.8C23,412.7,22.9,412.7,23,412.8C23,412.8,23,412.8,23,412.8z"/>
	<path class="st5" d="M22.3,408.6C22.3,408.6,22.3,408.6,22.3,408.6L22.3,408.6z"/>
	<path class="st5" d="M23.5,413.3C23.5,413.3,23.5,413.3,23.5,413.3C23.5,413.3,23.5,413.3,23.5,413.3c-0.1-0.1-0.1-0.1-0.2-0.1
		c-0.1,0-0.2,0-0.2,0.1c0,0.1,0.1,0.2,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0C23.3,413.4,23.4,413.3,23.5,413.3z"/>
	<path class="st5" d="M23,412.8C23,412.7,23,412.7,23,412.8c-0.1-0.1-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		C22.9,412.8,22.9,412.8,23,412.8C23,412.9,23,412.8,23,412.8z"/>
	<path class="st5" d="M25.9,414C25.9,413.9,25.9,413.9,25.9,414c-0.1-0.1-0.1,0-0.1,0C25.9,414,25.9,414,25.9,414z"/>
	<path class="st5" d="M25.4,411.9c-0.1-0.2,0-0.3,0-0.4c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.1-0.3c-0.1-0.1-0.2-0.1-0.3-0.1c-0.2,0-0.4,0-0.6,0c-0.2,0-0.4,0-0.5,0.1c-0.1,0-0.3,0.1-0.3,0.3
		c0,0.2,0.1,0.4,0.3,0.6c0.1,0.2,0.3,0.5,0.3,0.7c0,0.2-0.2,0.4-0.3,0.4c-0.1,0-0.2,0.1-0.3,0c-0.1,0-0.1,0-0.1-0.1
		c-0.1-0.1-0.2-0.1-0.2-0.1c-0.1,0-0.2,0-0.2,0c0,0,0,0.2,0.1,0.2c0.1,0,0.3,0,0.4,0.1c0,0,0.2,0,0.2,0.1c0,0.1,0,0.1,0,0.2
		c-0.1,0-0.3-0.1-0.2,0.1c0.1,0,0.2,0,0.3,0.1c0,0.1,0,0.1,0.1,0.2c0,0.1,0.1,0.1,0.2,0.1c0.1,0,0.2,0,0.3,0c0.1-0.1,0-0.1,0-0.3
		c0-0.2,0.3,0.2,0.2,0c0-0.1,0-0.2,0-0.2c0.1-0.1,0.2-0.1,0.2-0.1c0.2-0.1,0.3-0.2,0.2-0.4c-0.1-0.2-0.2-0.4-0.2-0.6
		c0.1-0.2,0.3-0.2,0.5-0.1c0.1,0,0.2,0,0.3,0C25.6,411.9,25.4,411.9,25.4,411.9z M24.6,412.9c0-0.1,0.1-0.1,0.1-0.2
		C24.9,412.8,24.8,413,24.6,412.9z"/>
	<path class="st5" d="M25.2,410.9c0,0.1,0.1,0.2,0.1,0.3c0,0,0.1,0.2,0.1,0.2c0,0,0-0.2,0-0.2C25.4,411.1,25.3,411,25.2,410.9z"/>
	<path class="st5" d="M23.5,413.6L23.5,413.6C23.5,413.6,23.5,413.6,23.5,413.6z"/>
	<path class="st5" d="M25.4,411.8c0.1,0.1,0.1-0.2,0.1-0.2C25.5,411.4,25.4,411.7,25.4,411.8z"/>
	<path class="st5" d="M23.5,413.6L23.5,413.6C23.5,413.6,23.5,413.6,23.5,413.6z"/>
	<path class="st5" d="M23.7,413.8c0-0.1-0.1-0.2-0.2-0.2c0,0,0,0,0,0c0,0,0,0.1,0,0.1C23.5,413.8,23.6,413.8,23.7,413.8z"/>
	<path class="st5" d="M26.6,411.4c0,0-0.1-0.1-0.1-0.1C26.5,411.3,26.6,411.4,26.6,411.4z"/>
	<path class="st5" d="M23.4,411.3C23.4,411.3,23.4,411.3,23.4,411.3c0,0.2,0.1,0.4,0.3,0.6C23.5,411.7,23.4,411.5,23.4,411.3z"/>
	<path class="st5" d="M24,412.5C24,412.6,24,412.6,24,412.5C24,412.6,24,412.6,24,412.5C24,412.6,24,412.5,24,412.5z"/>
	<path class="st5" d="M25,410.7C25,410.7,25,410.7,25,410.7C25,410.7,25,410.7,25,410.7C25,410.7,25,410.7,25,410.7z"/>
	<path class="st5" d="M25,410.6C25,410.6,25,410.6,25,410.6C25,410.6,25,410.6,25,410.6z"/>
	<path class="st5" d="M23.5,409.3c0,0,0.1,0,0.1,0c0,0,0,0,0,0C23.6,409.3,23.5,409.3,23.5,409.3z"/>
	<path class="st5" d="M23.9,412.8C23.9,412.8,23.9,412.8,23.9,412.8C23.9,412.8,23.9,412.8,23.9,412.8
		C23.9,412.8,23.9,412.8,23.9,412.8z"/>
	<path class="st5" d="M24.9,410.5C24.9,410.5,24.9,410.5,24.9,410.5C24.9,410.5,24.9,410.5,24.9,410.5
		C24.9,410.5,24.9,410.5,24.9,410.5z"/>
	<path class="st5" d="M22.8,413.3c0,0,0,0.1,0,0.1C22.8,413.4,22.8,413.4,22.8,413.3C22.8,413.3,22.8,413.3,22.8,413.3z"/>
	<path class="st5" d="M23.3,413.8C23.3,413.8,23.3,413.8,23.3,413.8C23.3,413.8,23.3,413.8,23.3,413.8
		C23.3,413.8,23.3,413.8,23.3,413.8z"/>
	<path class="st5" d="M24.5,413.8C24.5,413.8,24.5,413.8,24.5,413.8C24.5,413.8,24.5,413.8,24.5,413.8z"/>
	<path class="st5" d="M22.9,413.5c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0C23,413.6,22.9,413.6,22.9,413.5C22.9,413.5,22.9,413.5,22.9,413.5z
		"/>
	<path class="st5" d="M22.8,413c0,0,0,0.1,0,0.1c0,0,0,0,0,0C22.8,413.1,22.8,413.1,22.8,413C22.8,413,22.8,413,22.8,413z"/>
	<path class="st5" d="M23.4,412.8C23.5,412.8,23.5,412.8,23.4,412.8C23.5,412.8,23.5,412.8,23.4,412.8c0,0-0.1,0-0.1-0.1
		c0,0,0,0,0,0C23.3,412.7,23.4,412.7,23.4,412.8z"/>
	<path class="st5" d="M23.7,412.9C23.7,412.9,23.7,412.9,23.7,412.9C23.7,412.9,23.7,412.9,23.7,412.9
		C23.7,412.9,23.7,412.9,23.7,412.9z"/>
	<path class="st5" d="M24.7,413.6C24.7,413.6,24.7,413.6,24.7,413.6C24.7,413.6,24.7,413.6,24.7,413.6z"/>
	<path class="st5" d="M22.1,408.7C22.2,408.7,22.2,408.7,22.1,408.7C22.2,408.7,22.2,408.7,22.1,408.7
		C22.2,408.7,22.2,408.7,22.1,408.7z"/>
	<path class="st5" d="M23.1,407.8C23.2,407.8,23.2,407.8,23.1,407.8C23.2,407.8,23.2,407.8,23.1,407.8
		C23.2,407.8,23.1,407.8,23.1,407.8z"/>
	<path class="st5" d="M23.3,408.1C23.3,408.1,23.3,408.2,23.3,408.1C23.3,408.2,23.3,408.1,23.3,408.1z"/>
	<path class="st5" d="M23.3,408.2C23.3,408.2,23.3,408.3,23.3,408.2C23.3,408.3,23.3,408.3,23.3,408.2
		C23.3,408.3,23.3,408.2,23.3,408.2z"/>
	<path class="st5" d="M22.8,407.4c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0C22.9,407.5,22.9,407.5,22.8,407.4
		C22.8,407.4,22.8,407.4,22.8,407.4z"/>
	<path class="st5" d="M22.8,405.9C22.8,405.9,22.8,405.9,22.8,405.9C22.8,405.9,22.7,405.9,22.8,405.9
		C22.7,405.9,22.8,405.9,22.8,405.9z"/>
	<path class="st5" d="M23,408.3c0.1,0,0.1,0,0.2,0c0,0,0,0-0.1,0c-0.1,0-0.3,0-0.4-0.1C22.9,408.3,23,408.3,23,408.3z"/>
	<path class="st5" d="M22.4,406.8C22.4,406.8,22.4,406.8,22.4,406.8c0,0.1,0.1,0.1,0.1,0.2C22.5,406.9,22.4,406.9,22.4,406.8
		C22.4,406.8,22.4,406.8,22.4,406.8z"/>
	<path class="st5" d="M22.7,408c0,0,0-0.1,0-0.2C22.7,407.9,22.7,407.9,22.7,408z"/>
	<path class="st5" d="M21.9,407.9C21.9,407.9,21.9,407.9,21.9,407.9C21.9,408,21.9,408,21.9,407.9C21.9,408,21.9,407.9,21.9,407.9z"
		/>
	<path class="st5" d="M21.9,407.8C21.9,407.8,21.9,407.8,21.9,407.8C21.9,407.9,21.9,407.9,21.9,407.8
		C21.9,407.9,21.9,407.9,21.9,407.8C21.9,407.9,21.9,407.8,21.9,407.8z"/>
	<path class="st5" d="M22.8,408.2c0,0,0-0.1,0-0.1C22.7,408.1,22.7,408.1,22.8,408.2C22.7,408.1,22.8,408.2,22.8,408.2z"/>
	<path class="st5" d="M21.8,408.2C21.8,408.2,21.8,408.2,21.8,408.2C21.8,408.3,21.9,408.3,21.8,408.2
		C21.9,408.3,21.9,408.3,21.8,408.2C21.8,408.2,21.8,408.2,21.8,408.2z"/>
	<path class="st5" d="M21.9,408.3C21.9,408.4,21.9,408.4,21.9,408.3C22,408.4,21.9,408.4,21.9,408.3
		C21.9,408.3,21.9,408.3,21.9,408.3z"/>
	<path class="st5" d="M26.9,411.5C26.9,411.5,26.9,411.5,26.9,411.5C26.9,411.5,26.8,411.5,26.9,411.5
		C26.8,411.5,26.9,411.5,26.9,411.5z"/>
	<path class="st5" d="M22.1,407.5C22.1,407.5,22.1,407.6,22.1,407.5C22.1,407.6,22.1,407.6,22.1,407.5
		C22.1,407.5,22.1,407.5,22.1,407.5z"/>
	<path class="st5" d="M27.6,414.1c0-0.1,0.1-0.3,0.2-0.4c0,0.1-0.1,0.2-0.1,0.3C27.6,414,27.6,414,27.6,414.1z"/>
	<path class="st5" d="M27.9,413.5c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0.1,0,0.1C27.9,413.4,27.9,413.4,27.9,413.5z"/>
	<path class="st5" d="M27.6,414.3c0,0,0-0.1,0-0.1C27.6,414.2,27.6,414.3,27.6,414.3C27.6,414.3,27.6,414.3,27.6,414.3z"/>
	<path class="st5" d="M27.8,412.9c-0.1,0-0.1,0-0.2-0.1c-0.1,0-0.2-0.1-0.4-0.2c0,0,0,0,0,0C27.5,412.8,27.6,412.8,27.8,412.9z"/>
	<path class="st5" d="M24.7,413.5C24.7,413.5,24.7,413.5,24.7,413.5C24.7,413.5,24.7,413.5,24.7,413.5
		C24.7,413.5,24.7,413.5,24.7,413.5z"/>
	<path class="st5" d="M27.6,414.4C27.6,414.4,27.6,414.4,27.6,414.4C27.6,414.4,27.6,414.4,27.6,414.4
		C27.6,414.4,27.6,414.4,27.6,414.4z"/>
	<path class="st5" d="M26.6,415.1c0.1,0,0.1,0,0.1,0.1c0,0,0,0,0,0C26.8,415.2,26.7,415.1,26.6,415.1
		C26.6,415.1,26.6,415.1,26.6,415.1z"/>
	<path class="st5" d="M26.3,415c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0C26.4,415.1,26.4,415.1,26.3,415C26.3,415,26.3,415,26.3,415z"/>
	<path class="st5" d="M24.1,407.1C24,407.1,24,407.1,24.1,407.1C24.1,407.2,24.1,407.2,24.1,407.1z"/>
	<path class="st5" d="M23.9,406.8c0,0.2,0.1,0.3,0.2,0.4c0,0,0,0,0.1,0C24,407.1,23.9,407,23.9,406.8z"/>
	<path class="st5" d="M27,411.2c0,0,0,0.1-0.1,0.1C27,411.3,27,411.3,27,411.2z"/>
	<path class="st5" d="M27.2,412.7C27.2,412.7,27.2,412.6,27.2,412.7C27.2,412.6,27.2,412.7,27.2,412.7z"/>
	<path class="st5" d="M27.1,412.6C27.1,412.6,27.1,412.5,27.1,412.6C27.1,412.5,27.1,412.5,27.1,412.6
		C27.1,412.6,27.1,412.6,27.1,412.6z"/>
	<path class="st5" d="M27.3,410.6C27.3,410.6,27.3,410.6,27.3,410.6c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0
		C27.4,410.6,27.3,410.6,27.3,410.6C27.3,410.6,27.3,410.6,27.3,410.6z"/>
	<path class="st5" d="M27.1,412.3C27.1,412.3,27.1,412.2,27.1,412.3c0-0.1,0-0.2,0-0.2c0,0,0,0,0,0C27,412.2,27.1,412.2,27.1,412.3z
		"/>
	<path class="st5" d="M26.1,414.9C26.1,414.9,26.1,414.9,26.1,414.9C26.1,414.9,26.1,414.9,26.1,414.9
		C26.2,414.9,26.2,414.9,26.1,414.9C26.1,414.9,26.1,414.9,26.1,414.9z"/>
	<path class="st5" d="M25.6,412.5c0,0,0,0.1,0,0.1c0,0.1,0.1,0.2,0.2,0.3c0,0,0.1,0,0.1,0C25.7,412.9,25.6,412.8,25.6,412.5z"/>
	<path class="st5" d="M26,414.8C26,414.8,26,414.8,26,414.8C26,414.8,26,414.8,26,414.8C26,414.8,26,414.8,26,414.8z"/>
	<path class="st5" d="M26.4,413.2c-0.1,0-0.2-0.1-0.3-0.1c0.1,0,0.3,0.1,0.4,0.2c0.1,0,0.1,0.1,0.1,0.2c0,0,0,0,0-0.1
		C26.6,413.3,26.5,413.3,26.4,413.2z"/>
	<path class="st5" d="M26.7,413.8c0,0,0,0.1,0,0.1C26.7,413.9,26.7,413.9,26.7,413.8C26.7,413.8,26.7,413.8,26.7,413.8z"/>
	<path class="st5" d="M24.8,413.4c0.1,0,0.2-0.1,0.3-0.1c0,0,0.1,0,0.1-0.1c-0.1,0-0.2,0.1-0.2,0.1
		C24.9,413.4,24.8,413.4,24.8,413.4z"/>
	<path class="st5" d="M25.3,412.3C25.4,412.3,25.4,412.3,25.3,412.3C25.4,412.3,25.4,412.3,25.3,412.3
		C25.3,412.3,25.3,412.3,25.3,412.3z"/>
	<path class="st5" d="M25,412.5c0,0,0-0.1,0-0.1c0,0,0-0.1,0.1-0.1C25,412.3,24.9,412.4,25,412.5z"/>
	<polygon class="st5" points="25.5,412.4 25.5,412.4 25.5,412.4 	"/>
	<path class="st5" d="M25.9,413.8C25.9,413.8,25.9,413.8,25.9,413.8c-0.1,0-0.1,0-0.1,0.1c0,0,0,0,0,0
		C25.8,413.8,25.8,413.8,25.9,413.8C25.9,413.8,25.9,413.8,25.9,413.8z"/>
	<path class="st5" d="M25.7,414C25.7,414,25.7,414.1,25.7,414c0,0.1,0,0.1,0,0.1C25.7,414.1,25.7,414,25.7,414
		C25.7,414,25.7,414,25.7,414z"/>
	<path class="st5" d="M26.7,413.9c0,0.1,0,0.1-0.1,0.2C26.7,414.1,26.7,414,26.7,413.9z"/>
	<path class="st5" d="M25.7,414.3c0,0,0,0.1,0,0.1C25.7,414.4,25.7,414.4,25.7,414.3C25.7,414.3,25.7,414.3,25.7,414.3z"/>
	<path class="st5" d="M26.5,414.1C26.5,414.1,26.5,414.1,26.5,414.1C26.5,414.1,26.5,414.1,26.5,414.1z"/>
	<path class="st5" d="M26.6,414.1C26.6,414.1,26.6,414.1,26.6,414.1C26.6,414.1,26.6,414.1,26.6,414.1
		C26.6,414.1,26.6,414.1,26.6,414.1z"/>
	<path class="st5" d="M22.7,412.8C22.7,412.9,22.7,412.9,22.7,412.8c0,0.1,0,0.1,0,0.1C22.8,413,22.8,412.9,22.7,412.8
		C22.7,412.9,22.7,412.9,22.7,412.8z"/>
	<path class="st9" d="M22.2,407.5C22.2,407.5,22.2,407.5,22.2,407.5"/>
	<path class="st9" d="M23.1,413.4C23.1,413.4,23.1,413.4,23.1,413.4"/>
	<path class="st9" d="M21.9,408.1C21.9,408.1,21.9,408.1,21.9,408.1"/>
	<path class="st9" d="M22.8,412.8C22.8,412.8,22.8,412.8,22.8,412.8"/>
	<path class="st9" d="M26.1,414.8C26.1,414.8,26.1,414.8,26.1,414.8"/>
	<path class="st9" d="M25.8,414.3C25.8,414.3,25.8,414.3,25.8,414.3"/>
	<polygon class="st2" points="28.1,409.4 28.1,409.4 28.1,409.4 	"/>
	<path class="st2" d="M28.1,409.4C28.2,409.3,28.2,409.3,28.1,409.4L28.1,409.4z"/>
	<path class="st2" d="M26.6,408.3C26.6,408.3,26.6,408.3,26.6,408.3L26.6,408.3z"/>
	<polygon class="st2" points="23.5,413.6 23.5,413.6 23.5,413.6 	"/>
	<path class="st2" d="M23,412.8C23,412.8,23,412.8,23,412.8C23.1,412.8,23.1,412.8,23,412.8z"/>
	<path class="st2" d="M24.1,407.1C24.1,407.2,24.1,407.2,24.1,407.1C24.1,407.2,24.1,407.2,24.1,407.1z"/>
	<path class="st2" d="M26.5,408.4L26.5,408.4L26.5,408.4C26.5,408.4,26.6,408.4,26.5,408.4C26.6,408.4,26.6,408.4,26.5,408.4
		L26.5,408.4L26.5,408.4C26.5,408.4,26.5,408.4,26.5,408.4L26.5,408.4z"/>
	<path class="st2" d="M25.4,411.4C25.4,411.4,25.4,411.4,25.4,411.4C25.4,411.4,25.4,411.4,25.4,411.4z"/>
	<path class="st2" d="M24.1,408.4C24.1,408.4,24.1,408.4,24.1,408.4C24.1,408.4,24.1,408.4,24.1,408.4z"/>
	<path class="st2" d="M26,413.9C26,414,26.1,413.9,26,413.9L26,413.9z"/>
	<path class="st2" d="M22.2,408C22.1,408,22.1,408,22.2,408C22.1,408,22.1,408,22.2,408z"/>
	<path class="st2" d="M22.9,413.1C22.9,413.2,22.9,413.2,22.9,413.1C22.9,413.1,22.9,413.1,22.9,413.1z"/>
	<path class="st2" d="M25.4,411.5C25.4,411.5,25.4,411.5,25.4,411.5C25.4,411.5,25.4,411.5,25.4,411.5
		C25.4,411.5,25.4,411.5,25.4,411.5z"/>
	<path class="st2" d="M28,409.6c0.1-0.1,0.1-0.2,0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2-0.1-0.3
		c0,0,0-0.1,0-0.1c0-0.1-0.1-0.1-0.1-0.2c0,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1
		c0,0,0,0,0,0c-0.1,0-0.1,0-0.2-0.1c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0.1c0,0,0,0-0.1,0
		c-0.1,0-0.1,0.1-0.2,0.2l0,0l0,0c0,0,0,0,0,0c0-0.1,0-0.2,0-0.4c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0-0.3c0,0,0,0,0,0
		c0-0.1-0.1-0.2-0.1-0.3c0,0,0-0.1,0-0.1c0-0.1,0-0.1-0.1-0.2c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.2c-0.1,0-0.2-0.1-0.3-0.1
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.2c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.1-0.1
		c-0.1-0.2-0.2-0.4-0.1-0.5c0,0,0,0,0,0c-0.1,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0,0,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1
		c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.1-0.1-0.2-0.1c-0.1,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.2-0.2-0.3-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0-0.1
		c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0,0,0-0.1-0.1-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1
		c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0.1,0,0.2,0.1,0.3c0,0,0,0,0,0c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0
		c0.1,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0.1,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0-0.1,0-0.2,0
		c-0.1,0-0.1,0-0.2-0.1c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1l0,0c0,0.1,0.1,0.1,0.2,0.2
		c0,0,0.1,0,0.1,0.1c0,0,0,0,0.1,0c0.1,0,0.2,0.1,0.3,0.1c0.1,0,0.1,0,0.2,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.2,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0.1,0.1,0.1,0.2,0.2,0.2c0,0.1,0.1,0.1,0.1,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0.1,0.1,0.1,0.1c0.1,0.1,0.2,0.2,0.3,0.3
		c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.3,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.2,0-0.4,0-0.6,0.1c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0.1c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0,0.2,0.1,0.4,0.3,0.6
		c0.1,0.1,0.1,0.2,0.2,0.3c0,0.1,0.1,0.1,0.1,0.2c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0
		c0,0,0,0-0.1,0c0,0-0.1,0-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0.1,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0.1,0c0,0,0,0,0,0c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0.1,0,0.1,0.1,0.2,0.1
		c0.1,0,0.1,0,0.2,0c0,0,0.1,0,0.1,0c0.1,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2-0.1c0.1,0,0.2-0.1,0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0-0.1-0.1-0.3-0.2-0.4c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0-0.1,0-0.2,0.1-0.2
		c0,0,0,0,0,0c0.1,0,0.2,0,0.3,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0.2,0.1,0.4,0.3,0.5c0,0,0.1,0,0.1,0.1c0,0,0.1,0,0.1,0c0.1,0,0.2,0.1,0.3,0.1c0.1,0,0.2,0.1,0.3,0.2
		c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1-0.1,0.2
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0,0,0,0,0-0.1c0,0,0,0-0.1-0.1c0,0-0.1,0-0.1-0.1
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1-0.1c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0-0.1,0
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0
		c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0.1c0,0,0.1,0,0.1,0.1c0,0,0,0,0.1,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1-0.1c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0-0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0-0.1,0-0.1
		c0-0.1,0.1-0.2,0.1-0.3c0-0.1,0.1-0.1,0.1-0.2c0,0,0-0.1,0.1-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0-0.1
		c0,0,0,0-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.2-0.1-0.3-0.1-0.5-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0.1-0.1c0.1-0.1,0.1-0.1,0.2-0.2
		c0.1-0.1,0.1-0.2,0.1-0.3c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1,0-0.2-0.1-0.3c0-0.1-0.1-0.3-0.1-0.4c0,0,0,0,0,0
		c0,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0
		c0,0,0.1-0.1,0.1-0.2c0.1-0.1,0.1-0.2,0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0.1-0.1,0.1-0.3,0.2-0.4c0,0,0,0,0,0c0-0.1,0-0.2,0-0.3
		c0,0,0,0,0,0c0,0,0,0,0,0C28.1,409.4,28,409.5,28,409.6z M24.1,407.1c-0.1-0.1-0.2-0.2-0.2-0.4C23.9,407,24,407.1,24.1,407.1
		C24,407.1,24,407.1,24.1,407.1z M26.5,409.6c0,0.1,0.1,0.2,0.1,0.3c0.1,0.2,0.2,0.4,0.2,0.6c0.1,0.2,0.1,0.5,0.1,0.7
		c0,0,0,0.1-0.1,0.1c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0-0.1-0.1-0.1-0.1
		c0,0,0,0,0,0c-0.1-0.1-0.2-0.3-0.2-0.5c0-0.1-0.1-0.3-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0-0.1,0-0.3,0-0.4c0-0.2,0-0.4,0.1-0.6c0,0,0-0.1,0-0.1c0,0,0,0,0.1,0.1c0,0,0,0,0,0.1
		C26.5,409.6,26.5,409.6,26.5,409.6z M24.3,407.8c0.2,0,0.5,0,0.7,0.1c0.2,0.1,0.4,0.3,0.6,0.3c0.2,0,0.2-0.2,0.2-0.4
		c0,0.1-0.1,0.3-0.2,0.2c-0.2,0-0.3-0.2-0.5-0.2c-0.1,0-0.4,0-0.4-0.2c0-0.1,0-0.2,0-0.2c0.1,0,0.1,0.1,0.1,0.1
		c0.1,0.1,0.6,0.2,0.5,0c-0.1-0.2-0.3-0.3-0.4-0.3c-0.1,0-0.3-0.1-0.3-0.2c0-0.1,0-0.2,0-0.2c0.1,0,0.2,0,0.3,0.1
		c0.1,0,0.2,0,0.3,0.1c0.1,0.1,0.1,0.2,0.1,0.2c0.1,0.1,0.1,0,0.2,0c0,0,0-0.1,0.1-0.1c0,0,0.1,0,0.1,0c0-0.1-0.1-0.1-0.2-0.1
		c-0.1,0-0.2-0.1-0.2-0.1c0.1-0.1,0.1,0,0.2,0c0.1,0.1,0.2,0.1,0.3,0.2c0.1,0,0.1,0,0.2,0c0.1,0,0.1,0,0.2,0c0.1,0.2,0,0.3-0.1,0.3
		c-0.1,0-0.1,0-0.1,0c0,0,0,0,0,0.1c0,0,0.1,0.1,0.2,0.1c0.1,0,0.1,0,0.2,0c0.1,0.1,0.1,0.2,0.1,0.3c0,0.2,0,0.5,0,0.7
		c0,0.5-0.1,1-0.2,1.4c0,0.1-0.1-0.1-0.2-0.1c0-0.1,0-0.1,0-0.2c0-0.1,0.1-0.2,0.1-0.3c-0.2,0-0.1,0.3-0.2,0.4
		c-0.1,0.1-0.1-0.2-0.1-0.3c0-0.1,0.1-0.2,0.2-0.2c-0.1-0.2-0.2,0.1-0.3,0.1c-0.1,0.1-0.2,0.1-0.3,0.1c-0.1,0-0.1,0-0.1-0.1
		c0,0,0-0.1,0-0.1c0-0.1,0.1-0.1,0.1-0.1c0.1,0,0.1-0.1,0.2-0.1c0.1,0,0.1,0,0.2,0c0.2,0.1,0.3,0,0.4-0.1c0,0,0-0.1,0.1-0.1
		c0,0,0,0-0.1,0c-0.1,0-0.1,0.1-0.1,0.1c-0.1,0.1-0.3,0.1-0.4,0c0-0.1,0.1-0.1,0.2-0.2c0,0,0.1-0.1,0.1-0.1c0,0,0.1,0,0.1,0
		c0,0,0.2-0.1,0.1-0.2c0,0,0,0-0.1,0c-0.1,0-0.1,0.1-0.2,0.1c-0.1,0-0.1,0-0.2-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0-0.1,0-0.1
		c-0.1,0-0.1,0.2-0.1,0.2c0.1,0,0.1,0.1,0.2,0.1c0.1,0.1,0,0.1-0.1,0.2c-0.1,0-0.2,0-0.3-0.1c-0.1-0.1,0-0.1,0-0.2c0,0,0-0.1,0-0.1
		c0,0-0.1-0.1-0.1,0c0,0.2-0.1,0.3-0.3,0.2c-0.1,0-0.3-0.1-0.3-0.2c0-0.1,0-0.1,0.1-0.1c0.1,0,0.3,0.1,0.3-0.1
		c0-0.1-0.1-0.1-0.1-0.1c0,0-0.1,0.1-0.1,0.1c-0.1,0-0.2,0-0.3-0.1c-0.1,0-0.1-0.1-0.1-0.1c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0
		c0,0-0.1,0-0.1-0.1c-0.1,0-0.2,0.1-0.2,0.1c0.1,0.1,0.1,0.2,0.3,0.3c0.1,0,0,0.1-0.1,0.1c-0.1,0-0.2-0.1-0.2-0.1
		c0,0-0.1-0.1-0.1-0.1c0,0,0.1-0.1,0.1-0.1c-0.1-0.1-0.2,0.1-0.3-0.1C23.8,407.8,24,407.7,24.3,407.8z M24.6,407.2
		C24.5,407.2,24.5,407.1,24.6,407.2C24.6,407.2,24.6,407.2,24.6,407.2z M24.8,407.5C24.8,407.5,24.8,407.5,24.8,407.5
		c-0.1,0-0.1-0.1-0.1-0.1C24.8,407.4,24.8,407.4,24.8,407.5c0.1,0,0.1,0,0.2,0C24.9,407.5,24.8,407.5,24.8,407.5
		C24.8,407.5,24.8,407.5,24.8,407.5z M24.7,407.2c0-0.1,0.2,0,0.2,0.1C24.9,407.3,24.8,407.3,24.7,407.2z M24.6,408.7
		c0.1,0,0.2,0.1,0.3,0.1c0.1,0,0.1,0,0.1,0.1c0,0,0,0,0,0.1c-0.1,0.1-0.3,0-0.4,0C24.6,408.8,24.6,408.7,24.6,408.7z M25.3,408.9
		c0.1,0.2-0.2,0.2-0.3,0.3C25,408.9,25,408.8,25.3,408.9z M24.4,408.5C24.4,408.6,24.5,408.6,24.4,408.5c0.1,0.1,0.1,0.1,0,0.1
		c-0.1,0-0.2,0-0.2-0.1c-0.1,0-0.1,0-0.1-0.1c0,0,0-0.1,0-0.1c0.1,0,0.1,0,0,0C24.2,408.5,24.3,408.5,24.4,408.5z M24,408.3
		c-0.1,0.1-0.3,0.1-0.4-0.1C23.6,408.1,23.9,408.1,24,408.3z M23.4,406.7c0-0.1,0-0.2-0.1-0.4C23.5,406.3,23.5,406.6,23.4,406.7z
		 M23.1,406.1c0.1,0,0.1,0.1,0.1,0.1C23.2,406.2,23.1,406.2,23.1,406.1C23.1,406.2,23.1,406.1,23.1,406.1z M23,406.7
		c-0.1-0.1-0.2-0.3-0.2-0.4C23,406.1,23,406.5,23,406.7z M22.8,406c0,0,0.1,0.1,0.1,0.1c0,0-0.1,0-0.1,0
		C22.8,406.1,22.8,406.1,22.8,406z M22.8,406.2C22.8,406.1,22.8,406.1,22.8,406.2L22.8,406.2z M22.6,406.2
		C22.6,406.2,22.7,406.2,22.6,406.2c0,0,0,0.1,0.1,0.1c0,0-0.1,0-0.1,0C22.5,406.2,22.6,406.2,22.6,406.2z M23.3,407.7
		c-0.1-0.1-0.1-0.1-0.2-0.2c0,0-0.1,0-0.1-0.1c0,0,0-0.1,0-0.1c0-0.1,0-0.2-0.1-0.2c-0.1,0-0.1-0.1-0.2-0.2c0-0.1-0.1-0.1-0.1-0.1
		c0-0.1-0.1-0.1-0.1-0.2c0-0.1,0-0.2,0-0.3c0.1,0,0.1,0,0.2,0.1c0,0,0.1,0,0.1,0c0,0,0,0.1,0.1,0.1c0.1,0.2,0.1,0.3,0.3,0.5
		c0.2-0.1,0-0.5,0-0.7c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.1,0,0.2,0.1c0,0,0,0.1,0,0.1c0,0.1,0,0.2-0.1,0.3c0,0.2,0.1,0.4,0.2,0.5
		c0.1,0.1,0.1,0.1,0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1-0.1,0.1c-0.1,0-0.2,0-0.2,0.1c0,0.1,0.1,0.1,0.1,0.2
		C23.4,408,23.4,407.8,23.3,407.7z M22.4,407.6c0,0,0.1,0,0.1,0c0.1,0,0.1,0.1,0,0.1C22.5,407.7,22.4,407.7,22.4,407.6z M22.3,407.5
		c0,0.1,0,0-0.1,0C22.2,407.5,22.2,407.5,22.3,407.5z M22.2,408c0.1,0,0.1,0.1,0.1,0.1c0,0.1,0,0-0.1,0c0,0-0.1,0-0.1,0
		C22.1,408.1,22.1,408.1,22.2,408C22.2,408,22.2,408,22.2,408z M22.1,407.7C22.1,407.8,22.1,407.8,22.1,407.7
		c-0.1,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0-0.1C22,407.7,22.1,407.7,22.1,407.7z M21.9,408.1c0-0.1,0-0.1,0.1-0.1
		C22.1,408.1,22.1,408.2,21.9,408.1C22,408.1,22,408.1,21.9,408.1z M22.1,408.6c0,0,0-0.1,0-0.1c0,0,0.1,0,0.1,0
		C22.2,408.5,22.2,408.5,22.1,408.6C22.2,408.5,22.1,408.6,22.1,408.6z M23.4,409c0,0-0.1,0.1-0.1,0.1c-0.1,0-0.1,0-0.1-0.1
		c0-0.1,0-0.1,0-0.2c-0.1,0-0.1,0-0.2,0c-0.1,0-0.2,0-0.4,0c-0.1-0.1-0.2-0.2-0.3-0.3c-0.2-0.4,0.3-0.1,0.4,0c0-0.1-0.1-0.1-0.2-0.2
		c-0.1,0-0.1-0.2-0.1-0.2c0,0,0-0.1-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0-0.1,0-0.1,0.1-0.1c0.2,0,0.2,0.3,0.3,0.4
		c0.1,0.2,0.2,0.3,0.5,0.4c0.3,0.1,0.5,0,0.7,0.1c0,0,0.1,0,0.1,0.1c0,0.1,0,0.1,0.1,0.1c0.1,0.1,0.3,0.1,0.4,0.1c0,0.1,0,0.1,0,0.1
		c0.1,0.1,0.3,0.1,0.4,0.2c0,0.1,0,0.2-0.1,0.3c-0.1,0.1-0.2,0-0.3,0c-0.2-0.1-0.3-0.1-0.5-0.2C23.8,409.2,23.5,409,23.4,409z
		 M22.3,408.6C22.3,408.6,22.3,408.6,22.3,408.6L22.3,408.6z M23,412.8c0-0.1,0.1-0.1,0.2,0c0.1,0,0.1,0.1,0.1,0.2
		c0,0.1-0.1,0-0.1-0.1C23.1,412.8,23.1,412.8,23,412.8C22.9,412.7,23,412.7,23,412.8z M22.8,412.8C22.9,412.7,22.9,412.7,22.8,412.8
		c0.2-0.1,0.1,0,0.1,0C23,412.8,23,412.9,22.8,412.8C22.9,412.8,22.9,412.8,22.8,412.8z M22.9,413.2
		C22.9,413.2,22.9,413.2,22.9,413.2c0-0.1,0-0.1,0-0.2c0,0,0.1-0.1,0.1,0C23,413,23,413.1,22.9,413.2
		C23,413.2,22.9,413.2,22.9,413.2z M23,413.5c0-0.1,0-0.1,0.1-0.1c0,0.1,0.1,0.1,0.1,0.2C23.2,413.6,23.1,413.5,23,413.5
		C23.1,413.5,23,413.6,23,413.5z M23.3,413.5c-0.1,0-0.2-0.1-0.2-0.2c0-0.1,0.1-0.1,0.2-0.1c0.1,0,0.1,0,0.2,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0C23.4,413.3,23.3,413.4,23.3,413.5z M23.5,413.6C23.5,413.6,23.5,413.6,23.5,413.6c0.1-0.1,0.2,0.1,0.2,0.2
		c-0.1,0-0.1,0-0.2-0.1C23.5,413.7,23.5,413.6,23.5,413.6C23.5,413.6,23.5,413.6,23.5,413.6z M25.2,412c-0.2,0-0.4,0-0.5,0.1
		c-0.1,0.2,0.1,0.4,0.2,0.6c0.1,0.2,0,0.4-0.2,0.4c-0.1,0-0.2,0.1-0.2,0.1c-0.1,0.1-0.1,0.1,0,0.2c0.1,0.3-0.3-0.2-0.2,0
		c0,0.1,0.1,0.2,0,0.3c-0.1,0.1-0.2,0.1-0.3,0c-0.1,0-0.1,0-0.2-0.1c0-0.1,0-0.1-0.1-0.2c-0.1-0.1-0.2-0.1-0.3-0.1
		c0-0.2,0.1-0.1,0.2-0.1c0,0,0-0.1,0-0.2c0-0.1-0.1-0.1-0.2-0.1c-0.1,0-0.3-0.1-0.4-0.1c-0.1,0-0.1-0.1-0.1-0.2c0-0.1,0.1,0,0.2,0
		c0.1,0,0.2,0.1,0.2,0.1c0.1,0,0.1,0.1,0.1,0.1c0.1,0,0.2,0,0.3,0c0.2-0.1,0.3-0.2,0.3-0.4c0-0.2-0.1-0.5-0.3-0.7
		c-0.1-0.2-0.3-0.4-0.3-0.6c0-0.1,0.2-0.2,0.3-0.3c0.2-0.1,0.3-0.1,0.5-0.1c0.2,0,0.4,0,0.6,0c0.1,0,0.2,0,0.3,0.1
		c0.1,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0c-0.1,0.1-0.1,0.3,0,0.4c0,0.1,0.2,0.1,0.1,0.1C25.4,412,25.3,412,25.2,412z M25.5,411.4
		c0,0-0.1-0.2-0.1-0.2c0-0.1-0.1-0.2-0.1-0.3c0.1,0.1,0.2,0.2,0.2,0.3C25.4,411.3,25.5,411.4,25.5,411.4z M25.5,411.5
		c0,0.1,0.1,0.3-0.1,0.2C25.4,411.7,25.5,411.4,25.5,411.5z M25.9,413.9C25.9,413.9,25.9,413.9,25.9,413.9
		C25.9,414,25.9,414,25.9,413.9C25.8,414,25.8,413.9,25.9,413.9z M25.9,414.3c0,0-0.1,0-0.1,0C25.8,414.2,25.9,414.1,25.9,414.3
		C25.9,414.3,25.9,414.3,25.9,414.3z M26,413.9c0,0,0.3,0.1,0.2,0.1c-0.1,0-0.1,0-0.2,0C26,414,26,414,26,413.9z M26.1,414.8
		c0-0.1,0-0.2,0-0.2C26.1,414.6,26.1,414.7,26.1,414.8C26.1,414.8,26.1,414.8,26.1,414.8z M26.3,414.5
		C26.3,414.6,26.3,414.6,26.3,414.5c0,0.1,0,0.2-0.1,0.2c0,0-0.1,0-0.1-0.1c-0.1-0.1-0.1-0.2,0-0.2c0,0,0.1,0,0.2,0
		C26.4,414.5,26.4,414.5,26.3,414.5z M26.5,414.9c0-0.1,0-0.1,0-0.1C26.8,414.8,26.7,415.1,26.5,414.9z M27.4,410.2
		c0-0.2,0.1-0.2,0.2-0.3c0,0,0.1-0.1,0.1-0.2c0,0,0-0.1,0-0.1c-0.1,0.1-0.1,0.2-0.2,0.3c-0.1,0-0.1,0-0.2,0c0-0.1,0-0.2,0-0.2
		c0.1-0.2,0.5-0.2,0.4-0.5c-0.1,0.2-0.3,0.4-0.5,0.4c0-0.1,0-0.2,0-0.3c0-0.1,0.1-0.2,0.2-0.2c0.1,0,0.1-0.1,0.2-0.1
		c0.1-0.2-0.1-0.4-0.3-0.4c-0.2,0-0.3,0.1-0.4,0.3c-0.1,0.2-0.1,0.4-0.1,0.6c0,0.3,0.2,0.5,0.3,0.8c0.1,0.3,0.2,0.5,0.3,0.8
		c0.1,0.5,0,1-0.5,0.9c0,0.1,0.1,0.2,0.1,0.2c0,0.1,0,0.2,0,0.2c0,0.1,0,0.2,0.1,0.4c0.1,0.1,0.2,0.2,0.3,0.2
		c0.2,0.1,0.4,0.1,0.5,0.3c0.1,0.1,0,0.2,0,0.3c0,0.1-0.1,0.2-0.1,0.3c-0.1,0.2-0.2,0.5-0.2,0.7c0,0.1,0.1,0.1,0.2,0.2
		c0.1,0.1-0.1,0.2-0.1,0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0.1-0.1,0.1-0.2,0.2c-0.1,0-0.2,0.1-0.3,0
		c-0.1,0-0.1-0.1-0.1-0.2c0-0.1-0.1-0.2-0.2-0.2c-0.1,0-0.1,0-0.2,0c0-0.1,0-0.1,0-0.2c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0
		c0-0.1-0.1-0.1-0.1-0.1c-0.1,0-0.2-0.1-0.3-0.1c-0.1,0-0.1,0-0.2,0c-0.1,0-0.1-0.1,0-0.2c0.1-0.1,0.4,0.1,0.6,0.2
		c0.2,0.1,0.3-0.1,0.3-0.2c0.1-0.3,0-0.7-0.3-1c-0.2-0.2-0.3-0.2-0.5-0.3c-0.1,0-0.2-0.1-0.2-0.2c-0.1-0.1-0.1-0.3-0.1-0.4
		c-0.1-0.3-0.1-0.5-0.1-0.8c-0.1-0.3-0.2-0.5-0.4-0.8c-0.3-0.4-0.9-0.7-1.1-1.2c0.2,0.1,0.3,0.2,0.5,0.2c0.1,0,0.2,0.1,0.2,0
		c0-0.1,0-0.2,0-0.2c0,0,0.1-0.2,0.1-0.1c0,0.1,0,0.1,0,0.1c0,0,0.1,0.1,0.1,0.1c0.1,0,0.2,0.1,0.3,0.1c0.1,0,0.1,0.2,0.2,0.3
		c0,0.1,0.1,0.1,0.1,0c0,0,0.1,0,0.1,0c0,0.3,0.2,0.8,0.4,1.1c0.1,0.3,0.5,0.7,0.7,0.6c0.2-0.1,0.3-0.4,0.2-0.7
		c-0.1-0.2-0.2-0.5-0.3-0.7c-0.1-0.2-0.2-0.4-0.2-0.7c-0.1-0.4-0.1-0.9,0.2-1.1c0.2-0.1,0.4-0.2,0.7-0.1c0.2,0.1,0.4,0.4,0.5,0.6
		c0.1,0.4,0,0.7-0.2,1C27.7,410,27.6,410.2,27.4,410.2z M27,409.2c0,0,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0.1,0,0.2c-0.1-0.3-0.2-0.6-0.2-0.8
		c0-0.2,0.1-0.4,0.3-0.5c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0.1,0,0.2,0.1,0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1-0.1,0.1-0.1,0.1c-0.1,0-0.1,0.1-0.2,0.1C27,409,27,409.1,27,409.2C27,409.2,27,409.2,27,409.2z M27.9,409.7
		c0,0.1-0.1,0.1-0.1,0.2C27.8,409.8,27.9,409.7,27.9,409.7z"/>
	<path class="st2" d="M25.4,411.4C25.3,411.3,25.3,411.4,25.4,411.4L25.4,411.4z"/>
	<path class="st9" d="M27.6,413.2C27.6,413.2,27.6,413.2,27.6,413.2"/>
	<path class="st2" d="M27.5,413.4c0,0,0.1-0.1,0-0.2C27.5,413.1,27.5,413.2,27.5,413.4c-0.1,0-0.1,0-0.1,0c0,0,0,0.1,0,0.1
		C27.5,413.5,27.5,413.4,27.5,413.4z"/>
	<path class="st2" d="M24.6,412.9c0.2,0.1,0.3-0.1,0.1-0.2C24.7,412.8,24.6,412.8,24.6,412.9z"/>
	<path class="st2" d="M27.6,413.2C27.6,413.2,27.6,413.2,27.6,413.2L27.6,413.2z"/>
	<path class="st2" d="M25.2,409.7c-0.2-0.1,0,0.1,0,0.2c0,0.1-0.1,0.1-0.2,0.1c0,0-0.1,0-0.1,0c0,0.1,0,0.1,0.1,0.1
		c0.1,0,0.2-0.1,0.3,0.1c0,0.1-0.2,0.1-0.1,0.1c0.1,0.1,0.2,0,0.2-0.1C25.5,410.2,25.4,409.8,25.2,409.7z"/>
	<polygon class="st2" points="194.1,402.3 194.1,402.3 194.1,402.3 	"/>
	<path class="st2" d="M199,408.8l-5.5,0.3v1.8v1.4l1.3,0.1l2.8,0.1l-7.7,14.1l3.2-4.1c1.3,0.8,2.7,1.3,4.2,1.5v4.3v1.5
		c0,0.2,0.1,0.3,0.3,0.4c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0h1.9c0.3,0,0.5-0.2,0.5-0.5c0,0,0,0,0,0v-0.6v-2v-3.2
		c1.5-0.2,3-0.7,4.3-1.5l1.9,2.4l1.2,1.5l0.1,0.1l-0.1-0.1l-0.9-1.6l-1.5-2.8c0.5-0.4,1-0.8,1.5-1.3l-1.4-1.4
		c-0.3,0.3-0.6,0.6-1,0.9l-4.2-7.8l4.1-0.6v-2.5l-0.9-0.1l-3.6-0.5h-0.3L199,408.8L199,408.8z M200.2,422v-4.9l3,3.9
		C202.3,421.5,201.3,421.9,200.2,422z M194.4,420.9l3-3.8v4.9C196.3,421.8,195.3,421.5,194.4,420.9z"/>
	<path class="st3" d="M400.1,165.9l-0.8-0.1l-0.2,0.1l-11-1.6c1.3,2.1,2.5,4.2,3.7,6.4L400.1,165.9z"/>
	<path class="st3" d="M388.5,380.1l-0.2-1.5l-32.2-40.1c-3.2,2.4-6.5,4.8-9.9,6.9l23.3,35.5l20.5,10.8l-1.5-8.6l-0.7-3.9
		L388.5,380.1z"/>
	<path class="st3" d="M378,317.5l-0.1-0.1c-0.1,0.1-0.2,0.3-0.4,0.4l0.6,0.5L378,317.5z"/>
	<path class="st3" d="M377.3,318.1c-1.7,2.1-3.5,4.1-5.3,6l7.5,6.7L377.3,318.1z"/>
	<path class="st3" d="M228.4,357c-1.3-0.5-2.6-1-3.9-1.5l-2,4.6L228.4,357z"/>
	<path class="st3" d="M305,104.8c0.9,0.2,1.9,0.4,2.8,0.7l-2-4.1L305,104.8z"/>
	<path class="st3" d="M163.2,164.4l-11.2,1.6l7.6,4.4C160.8,168.5,162,166.4,163.2,164.4z"/>
	<path class="st3" d="M407.6,225.4c0,0.3,0,0.7,0.1,1l1.2-1.2L407.6,225.4z"/>
	<path class="st3" d="M381.6,343.4l0.8,0.8l-0.2-1.1l-14.7-14.5c-2.6,2.5-5.3,5-8.2,7.3l26.3,30.7L381.6,343.4z"/>
	<path class="st3" d="M135.3,217.3l9.1,1.4c0.4-3.7,1-7.4,1.7-11.1l-27.5-6.6L135.3,217.3z"/>
	<path class="st3" d="M289.5,68.4l-2.7,33.5c3.9,0.3,7.7,0.8,11.5,1.5l2.2-13.1l-0.7-1.4l0,0.2l-2-4l-8-16.2L289.5,68.4z"/>
	<path class="st3" d="M433.9,200.9l-28.6,6.8c0.7,3.6,1.3,7.3,1.7,11l10.3-1.5l0.2-0.2l-0.1,0l7.6-7.4l7.9-7.7L433.9,200.9z"/>
	<path class="st3" d="M152.1,186.9c1.4-3.6,2.8-7.1,4.5-10.5l-16.6-8.6l-25.2,3.7L152.1,186.9z"/>
	<path class="st3" d="M147.1,203.2c1-4.1,2.1-8.2,3.5-12.2l-47.2-17.9l-11.6,1.7l19,18.5L147.1,203.2z"/>
	<path class="st3" d="M244.7,105.2c0.6-0.2,1.3-0.3,1.9-0.5l-0.5-2.4L244.7,105.2z"/>
	<path class="st3" d="M143.8,225.6c0-0.1,0-0.2,0-0.3l-0.3,0L143.8,225.6z"/>
	<path class="st3" d="M218.6,352.8c-3.2-1.6-6.4-3.2-9.5-5l-17.4,28.5l19.3-10.2l-0.3,0.7l1.3-0.7L218.6,352.8z"/>
	<path class="st3" d="M323.6,356.8l5.2,2.7l-1.8-4.1C325.9,355.9,324.7,356.4,323.6,356.8z"/>
	<path class="st3" d="M333,352.7l6.1,12.2l20.3,10.7l-17.1-28C339.3,349.5,336.2,351.2,333,352.7z"/>
	<path class="st3" d="M174.9,319l-1.9,10.9l6.5-5.8C177.9,322.5,176.4,320.8,174.9,319z"/>
	<path class="st3" d="M205.5,345.5c-3.4-2.2-6.7-4.5-9.9-6.9l-30.5,38l-2.6,15.1l3.5-1.8l14.6-7.7l-0.5,0.8l1.4-0.8L205.5,345.5z"/>
	<path class="st3" d="M184.1,328.8L171,341.6l-4.1,23.7l25.2-29.4C189.4,333.7,186.7,331.3,184.1,328.8z"/>
	<path class="st3" d="M437.4,171.3l-0.7-0.1l-0.2,0.1l-2.8-0.4l-7.5-1.1l-14.5-2.1l-16.8,8.8c1.7,3.4,3.2,7,4.5,10.6L437.4,171.3z"
		/>
	<path class="st3" d="M262.3,69.6l-10.9,22.2l2,11.6c3.8-0.7,7.7-1.1,11.6-1.5L262.3,69.6z"/>
	<path class="st3" d="M284.4,58.1l-8.3-16.7l-9,18.1l2.1,42.1c2.1-0.1,4.3-0.2,6.4-0.2c2.2,0,4.4,0.1,6.6,0.2L284.4,58.1z"/>
	<path class="st3" d="M442,193l18.6-18.2l-12.3-1.8l-47.5,18.1c1.4,4,2.5,8,3.5,12.2L442,193z"/>
	<path class="st12" d="M378.2,317.7l-0.1-0.6c-0.1,0.1-0.2,0.2-0.2,0.3l0.1,0.1L378.2,317.7z"/>
	<path class="st12" d="M411.9,167.6l-11.8-1.7l-8.2,4.8c1,1.9,2,3.9,3,5.8l16.8-8.8L411.9,167.6z"/>
	<path class="st12" d="M407,218.7c0.3,2.2,0.4,4.5,0.6,6.7l1.3-0.1l1-0.1l8.4-8.2l-1,0.2L407,218.7z"/>
	<path class="st12" d="M298.3,103.4c2.3,0.4,4.5,0.8,6.7,1.3l0.7-3.4l0.3-1.3l-5.3-10.8l-0.2,1.1L298.3,103.4z"/>
	<path class="st12" d="M382.3,343.1l0.3,0.3l-2-11.6l-1.1-1l-7.5-6.7c-1.5,1.5-2.9,3.1-4.5,4.5L382.3,343.1z"/>
	<path class="st12" d="M192.1,335.9L167,365.4l-1.9,11.3l30.5-38C194.4,337.8,193.3,336.9,192.1,335.9z"/>
	<path class="st12" d="M359.4,335.9c-1.1,0.9-2.2,1.8-3.3,2.6l32.2,40.1l0.4,0.5l-1.9-11.2l-1.2-1.4L359.4,335.9z"/>
	<path class="st12" d="M342.4,347.7l17.1,28l10,5.2l-23.3-35.5C344.9,346.2,343.7,347,342.4,347.7z"/>
	<path class="st12" d="M143.5,225.3l0.3,0c0.1-2.2,0.3-4.5,0.6-6.7l-9.1-1.4L143.5,225.3z"/>
	<path class="st12" d="M224.5,355.5c-2-0.8-4-1.7-5.9-2.7l-6.6,13.3l10.2-5.4l0.3-0.6L224.5,355.5z"/>
	<path class="st12" d="M246.1,102.3l0.5,2.4c2.2-0.5,4.4-0.9,6.6-1.3l-2-11.6L246.1,102.3z"/>
	<path class="st12" d="M209.2,347.8c-1.2-0.7-2.5-1.5-3.7-2.2l-24,36.7l9.8-5.2l0.4-0.7L209.2,347.8z"/>
	<path class="st12" d="M179.5,324.1l-6.5,5.8l-2,11.7l13.1-12.8C182.5,327.3,181,325.7,179.5,324.1z"/>
	<path class="st12" d="M327,355.4l1.8,4.1l10.3,5.4l-6.1-12.2C331,353.7,329,354.6,327,355.4z"/>
	<path class="st12" d="M448.4,173l0.3-0.1l-11.2-1.6l-38,15.7c0.5,1.3,1,2.7,1.5,4L448.4,173z"/>
	<path class="st12" d="M289.5,68.4l0.1-1.5l-5.1-10.2l-0.1,1.4l-2.1,43.5c1.5,0.1,3,0.2,4.5,0.3L289.5,68.4z"/>
	<path class="st12" d="M267.2,59.6l-4.9,10l2.6,32.4c1.5-0.1,3-0.2,4.4-0.3L267.2,59.6z"/>
	<path class="st12" d="M433.9,200.9l1-0.2l8-7.9L442,193l-37.7,10.3c0.4,1.5,0.7,3,1,4.5L433.9,200.9z"/>
	<path class="st12" d="M146.1,207.6c0.3-1.5,0.6-2.9,1-4.4l-36.4-9.9l7.9,7.7L146.1,207.6z"/>
	<path class="st12" d="M159.6,170.5l-7.6-4.4l-12,1.7l16.6,8.6C157.6,174.4,158.6,172.5,159.6,170.5z"/>
	<path class="st12" d="M150.6,191.1c0.5-1.4,1-2.8,1.5-4.2l-37.2-15.5l-11.5,1.7L150.6,191.1z"/>
	<path class="st2" d="M196.1,105.9c12.1,0,12.1-18.7,0-18.7C184,87.2,184,105.9,196.1,105.9z"/>
	<path class="st2" d="M107,124.7c-12.1,0-12.1,18.7,0,18.7C119.1,143.4,119.1,124.7,107,124.7z"/>
	<path class="st2" d="M107,225c-12.1,0-12.1,18.7,0,18.7C119.1,243.7,119.1,225,107,225z"/>
	<path class="st2" d="M130.4,345.9c-12.1,0-12.1,18.7,0,18.7C142.5,364.6,142.5,345.9,130.4,345.9z"/>
	<path class="st2" d="M355.4,105.9c12.1,0,12.1-18.7,0-18.7C343.3,87.2,343.3,105.9,355.4,105.9z"/>
	<path class="st2" d="M444.4,143.4c12.1,0,12.1-18.7,0-18.7C432.4,124.7,432.4,143.4,444.4,143.4z"/>
	<path class="st2" d="M444.4,243.7c12.1,0,12.1-18.7,0-18.7C432.4,225,432.4,243.7,444.4,243.7z"/>
	<path class="st2" d="M421,364.6c12.1,0,12.1-18.7,0-18.7C408.9,345.9,409,364.6,421,364.6z"/>
	<path class="st1" d="M211.1,145.6c1.2-0.9,1.4-2.3,0.5-3.4c-0.9-1.2-2.3-1.4-3.4-0.5l-1.9,1.4l2.9,4L211.1,145.6z"/>
	<path class="st1" d="M275.7,360.2c69.8,0,126.5-56.8,126.5-126.5c0-69.8-56.8-126.5-126.5-126.5c-69.8,0-126.5,56.8-126.5,126.5
		C149.2,303.4,206,360.2,275.7,360.2z M282,353.3l-8.4-4.4l-8.4,4.4l1.6-9.3l-6.8-6.6l9.4-1.4l4.2-8.5l4.2,8.5l9.4,1.4l-6.8,6.6
		L282,353.3z M381.2,288.9l-21.9-1.7l2.7-5.5l3.5,0.5l3.2-6.5l-2.5-2.5l2.7-5.4l14.7,16.2L381.2,288.9z M393.1,254.2l-11.8,2.3
		l9.8,7.1l-1.2,5.5l-20.5-1.3l1.2-5.5l11.8,0.9l-10.4-7.8l0.3-1.6l12.6-2.8l-11.1-4l1.2-5.6l19.3,7.3L393.1,254.2z M395.2,232.7
		c0.1,3.7-1.9,7.4-5.9,7.5c-1.9,0-3.3-0.8-4.3-2.4c-1,2-2.7,3-4.8,3c-4.2,0.1-6.3-3.8-6.4-7.9c-0.1-4.2,2.3-7.9,6.8-8l0.1,5.6
		c-1.4,0-2.2,1.1-2.2,2.3c0,1.3,0.8,2.3,2.1,2.3c1.1,0,1.9-1,1.9-2.5l0-1.7l4.5-0.1l0,1.6c0,1.4,0.8,2.2,1.9,2.2
		c1.2,0,1.9-0.9,1.8-2.1c0-1.1-0.8-2.1-2-2.1l-0.1-5.4C392.9,225,395.2,228.7,395.2,232.7z M391.9,207.3l-10.7,2.1l12.3,5.8l0.8,4.3
		l-20,3.9l-1.1-5.4l10.7-2.1l-12.2-5.9l-0.8-4.3l20-3.9L391.9,207.3z M371.4,185.3l11.6-3.4l5.7,13.3l-18.7,8l-2.2-5.2l14-6
		l-1.6-3.6l-6.8,2.1c-5.3,1.6-8.8,0.3-10.6-3.9l-0.6-1.5l4.7-2l0.4,0.9C368,185.5,369.2,185.9,371.4,185.3z M362.2,184.9l-3.6-5
		l2-2.8l-4.2-5.9l-3.3,1l-3.5-4.9l21.2-5.4l3.2,4.5L362.2,184.9z M353.5,143.5l-7.4,8.1l13.3-2.6l3.2,3l-13.7,15l-4.1-3.7l7.3-8
		l-13.3,2.5l-3.2-2.9l13.7-15L353.5,143.5z M333.3,129.4l-7.7,13.1l4.6,2.7l7.7-13.1l4.9,2.9l-7.7,13.1l1.7,1l-4.5,7.6l-4.4-2.6
		l1.9-3.2l-11.7-6.9l10.4-17.5L333.3,129.4z M298.7,126.6c1.9-5.9,7.7-8.7,14-6.7c6.2,2,9.3,7.7,7.3,13.6c-1.9,5.9-7.7,8.7-13.9,6.7
		v0C299.8,138.3,296.8,132.6,298.7,126.6z M274.8,124.3c0.5-6.1,5.5-10.3,11.7-9.7c5.3,0.5,9.1,4.3,9.5,9.5l-5.7-0.5
		c-0.5-2.1-2.2-3.6-4.3-3.8c-2.9-0.2-5.2,1.9-5.5,5c-0.3,3.1,1.6,5.6,4.5,5.8c2.3,0.2,4.1-1.1,4.9-3.3l5.7,0.5
		c-1.2,5.3-5.7,8.5-11.1,8.1v0C278.5,135.4,274.3,130.4,274.8,124.3z M249.9,117.4l2,10.7l5.9-12.2l4.3-0.8l3.8,20l-5.4,1l-2-10.7
		l-5.9,12.2l-4.3,0.8l-3.8-20L249.9,117.4z M225.2,125.8l16.4,14.6l-5.5,2.7l-2.5-2.5l-6.5,3.2l0.5,3.5l-5.4,2.7l-1.9-21.8
		L225.2,125.8z M205.8,137.3c3.5-2.6,7.9-2,10.4,1.4c2.5,3.4,1.8,7.8-1.7,10.4l-2.4,1.8l3.4,4.5l-4.5,3.4l-12.1-16.3L205.8,137.3z
		 M190.8,150.2l3-3.3l15.1,13.7l-3.7,4.1l-8-7.3l2.6,13.3l-2.9,3.2l-15.1-13.7l3.7-4.1l8.1,7.3L190.8,150.2z M168.8,181.1l12,1.1
		l-7.4-9.5l2.7-4.9l19.3,7.1l-2.7,5l-11.1-4.2l7.7,10.4l-0.8,1.5l-12.9-0.9l9.5,7l-2.7,5L166.2,186L168.8,181.1z M158.9,208.4
		c0.8-3.7,3.6-6.8,7.4-5.9c1.8,0.4,3,1.6,3.7,3.3c1.5-1.7,3.3-2.3,5.3-1.9c4.1,0.9,5.3,5.2,4.5,9.1c-0.9,4.2-4.1,7.2-8.5,6.3
		l1.2-5.5c1.4,0.3,2.4-0.6,2.7-1.7c0.3-1.2-0.3-2.4-1.5-2.7c-1.1-0.2-2.1,0.5-2.4,2l-0.4,1.6l-4.4-0.9l0.3-1.6
		c0.3-1.4-0.3-2.3-1.3-2.6c-1.1-0.2-2,0.5-2.3,1.6c-0.2,1.1,0.3,2.2,1.5,2.5l-1.2,5.3C159.4,216.4,158,212.3,158.9,208.4z
		 M166.6,221.1c6.4-0.1,10.8,4.3,10.9,10.7c0.1,5.3-3,9.4-7.9,10.5l0,2l7.6-0.2l0.1,5.6l-20.4,0.4l-0.1-5.6l7.6-0.2l0-2
		c-5-0.9-8.2-4.8-8.3-10.2h0C156,225.9,160.2,221.3,166.6,221.1z M161.1,267.7c-1.9-6.3,1.1-12,7.1-13.8c6-1.8,11.6,1.4,13.4,7.7h0
		c1.9,6.3-1.1,12-7.1,13.8C168.6,277.1,163,273.9,161.1,267.7z M171.5,292.2c-2.6-4.6-1.6-10,2.5-13.2l2.8,4.9
		c-1.5,1.6-1.8,3.8-0.7,5.7c1.4,2.5,4.5,3.2,7.2,1.6c2.7-1.5,3.7-4.5,2.3-7c-1.1-2-3.3-2.8-5.5-2.2l-2.8-5c5-2,10.3-0.1,12.9,4.6
		c3.1,5.4,1.3,11.7-3.9,14.7C180.9,299.4,174.6,297.6,171.5,292.2z M185.4,233.6c0-49.8,40.5-90.3,90.3-90.3s90.3,40.5,90.3,90.3
		s-40.5,90.3-90.3,90.3S185.4,283.4,185.4,233.6z"/>
	<path class="st1" d="M176.6,263.1L176.6,263.1c-0.9-3-3.7-4.5-6.8-3.6c-3.1,0.9-4.6,3.7-3.7,6.7c0.9,3,3.7,4.5,6.8,3.6
		C175.9,268.9,177.5,266,176.6,263.1z"/>
	<path class="st1" d="M161.4,232.2c0.1,3.1,2.4,5.2,5.6,5.1c3.2-0.1,5.4-2.3,5.3-5.3c-0.1-3.1-2.4-5.2-5.6-5.1
		C163.5,227,161.3,229.1,161.4,232.2z"/>
	<path class="st1" d="M307.7,135.3L307.7,135.3c2.9,1,5.8-0.5,6.8-3.6c1-3-0.4-5.9-3.4-6.9c-2.9-1-5.8,0.5-6.8,3.6
		C303.2,131.5,304.7,134.4,307.7,135.3z"/>
	<path class="st1" d="M275.7,318.3c46.7,0,84.7-38,84.7-84.7s-38-84.7-84.7-84.7c-38.3,0-70.7,25.5-81.1,60.5c0.6,0,1.1,0,1.7-0.1
		c0,0.2-0.1,0.5-0.2,0.7h18.4h7.5l0.7,0.3c1.9,0,3.7,0,5.6-0.1c0.1,0.6,0.3,1.3,0.3,1.7c6.9,2.1,2.2-9.6,3.1-13.5
		c1.8-7.3,9.3-10.8,16-12.4c7.2-1.7,14.8-3.2,22.4-3.2c8.1,0,15.8,1.6,23.8,1.6c4,0,6.1,0.3,9.7,1.9c3.9,1.7,7.2,5.4,11.1,6.5h34.7
		c0.3,2.2,0.2,4.7,0.8,6.6c1.5,5.5,5.1,10.6,6.3,17c1,5.1,2,10.8,2.5,16.6c-2.1,0.2-4.2,0.5-6.4,0.7c-5.9,0.6-12.9-0.9-18.5,0.8
		c-0.4,4-1.9,6.8-6,7.4c-2.7,0.4-5.9-1.3-8.4-0.7c-4,0.9-1,2.9-3.1,6c-1.9,2.9-5.3,1.5-8.1,0.8c-5.4-1.4-9.3-5.5-13.5-8.9
		c-2-1.6-4.8-2.9-6.2-5c-1.4-2.2-1.7-6.3-2.2-8.7c-5-1.3-3,6.8-4.3,9.9c-2,5.1-8.9,6.1-14.1,6c-1,7.4,2.1,14-8.2,15.6
		c-5.9,0.9-11.5-2.5-16.8-3.5c-5.8-1.1-11.4-2.4-17.3-3.3c-6.2-0.9-12.6-2.1-18.6-3.6c-4.6-1.2-9.9-4.4-14.4-4.9
		c-0.6,0.9-1,1.8-1.3,2.8c0.7,5.5,1.9,10.8,3.6,15.9c1.6-0.4,5-2.7,5.7-3.6c1.3-1.7,0.3-3.1,2.7-3.9c1.2-0.4,3.2,0.1,4.3,0.3
		c4.7,0.7,9.3,1.9,13.8,3.3c11.8,3.8,22.8,9.2,32.2,17.6c2.5,2.2,3.6,4.6,5.3,7.4c2.2,3.5,2.6,5.6,7.1,5.3c3.9-0.2,7.4,0.3,10.6-1.9
		c3.9-2.7,3.5-4.9,3.5-9.1c-2.7-0.4-4.6-3.2-7.4-3c-0.2-1.2,0.1-2.4,0.6-3.5c7,1.9,14.3,7.1,21.1,1.5c-1.6-3.4-6.4-6.4-9.6-8.6
		c-3.6-2.6-10.2-4.9-11.6-9.6c2.8-3.5,10.4,6.8,12.9,8.6c4.5,3.2,13.7,9.6,17.1,1.5c-3-3.6-19.5-12.1-17.6-17.2
		c8.1,0.7,14.6,9,22.2,11.5c7.2,2.3,17.7-0.5,17.5-9.6c0.5-0.1,1.1-0.2,1.6-0.3c0.3-0.4,0.7-0.7,1.1-1.1c1.7-1.2,5.7-1.1,7.6-1.2
		c5-0.2,16-2.7,18.3,1.3c3.7,6.5-5.4,6.1-8.9,6.3c-5.5,0.3-11.5-0.1-16.9,0.9c-0.9,1.8-2,3.4-3.3,4.7c-0.3,0.1-0.6,0.2-1,0.3
		l0.4,0.2c-0.5,0.4-0.9,0.7-1.5,1c-0.4,0.2-0.8,0.4-1.2,0.5l-1-0.6c-0.9,0.4-1.8,0.7-2.7,1.2l0,0c0,0,0,0-0.1,0
		c-2.2,0.1-4.5-0.1-6.7,0.2c-3.9,0.6-3.1,0.3-4.3,3.5c-0.5,1.4-0.7,2.5-1.1,3.5c0,0,0,0,0,0l0,0c-0.3,0.6-0.6,1.2-1.3,1.7l-0.4-0.5
		c-0.6,0.4-1.1,0.8-1.7,1.2l0.2,0.3c-0.3,0.1-0.6,0.2-1,0.3c-1.6,0.4-3.4,0.2-4.9,1.1c-1.9,1.2-2.3,3.4-4.1,5
		c-1.9,1.7-5.2,1.6-7.5,2.6c-3.1,1.4-2.6,0.9-4.4,3.9c-0.9,1.6-1.5,2.4-2.9,3.7c-5.2,4.8-12.4,4.8-19.1,4.8
		c-10.5,0-20.5-1.3-30.1-5.1c-3.8-1.5-5.9-3.6-10.2-4.2c-4.1-0.6-8.5-1.7-12.7-1.6c0,0.5,0,1.1,0.1,1.7
		C222,304.1,247.2,318.3,275.7,318.3z M337.6,188.4h-2.4l1.5-1.2C337,187.6,337.3,188,337.6,188.4z M334.5,184.5l-4.7,3.9H325
		l7.2-6.6C333,182.7,333.8,183.6,334.5,184.5z M329.7,179.3l-9.1,9.1h-4l10.5-11.5C328.1,177.7,328.9,178.5,329.7,179.3z
		 M321.7,172.4c0.9,0.7,1.9,1.4,2.8,2.2l-11.4,13.9h-0.3c-0.7-0.5-1.4-0.9-2-1.4L321.7,172.4z M318.8,170.3l-10.4,15.3
		c-0.8-0.5-1.5-0.9-2.3-1.3l9.8-15.9C316.9,169,317.9,169.6,318.8,170.3z M312.8,166.6l-9.1,16.4c-0.8-0.4-1.6-0.8-2.4-1.1l8.4-17
		C310.8,165.5,311.8,166,312.8,166.6z M306.5,163.4l-7.7,17.5c-0.8-0.3-1.7-0.6-2.5-0.9l6.9-17.9C304.3,162.5,305.4,163,306.5,163.4
		z M299.8,160.9l-6.1,18.4c-0.9-0.2-1.7-0.4-2.6-0.6l5.3-18.8C297.6,160.2,298.7,160.5,299.8,160.9z M293,159l-4.4,19.2
		c-0.9-0.2-1.7-0.3-2.6-0.4l3.6-19.5C290.7,158.5,291.8,158.7,293,159z M282.5,157.3c1.2,0.1,2.4,0.2,3.5,0.4l-2.7,19.7
		c-0.9-0.1-1.7-0.1-2.6-0.2L282.5,157.3z M275.7,157c1.1,0,2.2,0,3.3,0.1l-0.8,20.1c-0.2,0-0.3,0-0.5,0c-0.7,0-1.4,0-2.1,0V157
		H275.7z M272,157.1l1,20.1c-0.9,0-1.8,0-2.6,0l-1.9-19.8C269.6,157.3,270.8,157.2,272,157.1z M265,157.8l2.7,19.4
		c-0.9,0-1.8,0-2.7,0l-3.6-18.9C262.6,158.1,263.8,157.9,265,157.8z M258,159.1l4.3,18.2c-0.9,0-1.8,0.1-2.8,0.1l-5-17.5
		C255.7,159.7,256.9,159.4,258,159.1z M251.2,161.1l5.6,16.6c-0.9,0.1-1.9,0.2-2.8,0.3l-6.1-15.7
		C248.9,161.8,250.1,161.4,251.2,161.1z M244.6,163.6l6.5,14.7c-0.9,0.1-1.8,0.4-2.8,0.7l-7-13.9
		C242.4,164.6,243.5,164.1,244.6,163.6z M238.2,166.8l7.4,13.3c-0.9,0.4-1.7,0.8-2.6,1.3l-7.9-12.7
		C236.2,168,237.2,167.4,238.2,166.8z M232.2,170.6l8.4,12.1c-0.9,0.5-1.7,0.9-2.6,1.3l-8.7-11.4
		C230.3,171.9,231.3,171.2,232.2,170.6z M235.3,185.3C235.3,185.3,235.3,185.3,235.3,185.3c-0.9,0.4-1.8,0.8-2.7,1.3l-8.6-9.4
		c0.9-0.8,1.7-1.6,2.6-2.3L235.3,185.3z M221.4,179.6l8.7,8.7c-0.8,0.6-1.5,1.3-2.2,2l-9-8.2C219.8,181.3,220.6,180.4,221.4,179.6z
		 M216.7,184.8l9.4,7.8c-0.6,0.8-1.1,1.7-1.5,2.6l-10.1-7.6C215.2,186.6,215.9,185.7,216.7,184.8z M223.6,198c-0.3,1-0.5,2-0.6,3.1
		l-12.5-7.7c0.6-1,1.3-2,1.9-3L223.6,198z M208.7,196.4l12.3,6.9c-0.7,0.2-1.4,0.3-2.1,0.3h-3.7l-8.2-4
		C207.6,198.5,208.2,197.5,208.7,196.4z M207.4,203.7h-2.2c0.1-0.3,0.2-0.5,0.3-0.8L207.4,203.7z M227.8,209.9
		c0.1-0.9,0.3-0.5,0.5,0.2L227.8,209.9z M330,188.4c0.6-0.1,1.1-0.3,1.7-0.4c0.2,0.1,0.4,0.3,0.6,0.4H330z M258.3,308.3l1.9-8.3
		c1-0.1,2-0.2,3-0.3c0.1,0,0.1,0,0.2,0l-1.7,9.3C260.6,308.8,259.5,308.5,258.3,308.3z M265.3,309.6l1.4-10.1
		c1.1-0.1,2.1-0.2,3.1-0.3l-1,10.8C267.6,309.9,266.4,309.7,265.3,309.6z M275.8,310.3L275.8,310.3c-1.2,0-2.3,0-3.4-0.1l0.5-11.5
		c1-0.2,2-0.4,2.9-0.7L275.8,310.3z M279.3,310.2l-0.6-13.5c0.9-0.5,1.8-1.1,2.8-1.8l1.4,15.1C281.7,310.1,280.5,310.1,279.3,310.2z
		 M286.3,309.5l-2.4-17c0.8-0.7,1.6-1.4,2.4-2.1l3.5,18.5C288.7,309.2,287.5,309.4,286.3,309.5z M293.3,308.2l-4.6-19.6
		c0.7-0.6,1.5-1.1,2.3-1.6l5.8,20.3C295.6,307.7,294.4,308,293.3,308.2z M303.5,305.1c-1.1,0.4-2.2,0.8-3.3,1.2l-7-20.8
		c0.7-0.5,1.4-1,2.1-1.5L303.5,305.1z M306.7,303.7l-9.4-21.2c0.7-0.5,1.3-1,2-1.6l10.6,21.3C308.9,302.7,307.8,303.3,306.7,303.7z
		 M313.1,300.6l-11.9-21.2c0.6-0.6,1.2-1.1,1.8-1.7l13.2,21.2C315.1,299.4,314.1,300,313.1,300.6z M332.4,285.3
		c-0.8,0.9-1.6,1.7-2.4,2.6l-18.7-18.7c0.6-0.5,1.2-1,1.8-1.5L332.4,285.3z M336.9,279.8c-0.7,0.9-1.5,1.9-2.2,2.8L315,266.3
		c0.8-0.5,1.5-0.9,2.3-1.2L336.9,279.8z M345.8,264.6l-10.1-4.5c0.2-0.1,0.4-0.1,0.6-0.2c1.5-0.4,3.3-0.6,5.3-0.8l5.5,2.1
		C346.8,262.4,346.3,263.5,345.8,264.6z M331.2,261.3l13.1,6.5c-0.5,1-1.1,2.1-1.7,3.1l-15.7-8.8
		C328.4,261.9,329.8,261.6,331.2,261.3z M340.9,274c-0.6,1-1.3,2-2,3L320,264c1.1-0.3,2.1-0.6,3.2-0.9L340.9,274z M309.5,270.7
		l17.8,19.5c-0.9,0.8-1.7,1.6-2.6,2.3l-16.8-20.2C308.4,271.8,309,271.3,309.5,270.7z M306.3,274.1l15.7,20.7
		c-0.9,0.7-1.9,1.4-2.8,2.1l-14.4-21C305.2,275.2,305.7,274.6,306.3,274.1z M224.3,290.2l-0.1,0.1c0,0-0.1-0.1-0.1-0.1
		C224.1,290.2,224.2,290.2,224.3,290.2z M226.8,292.6l1.7-2.1c1.1,0.3,2.2,0.8,3.3,1.3l-2.2,2.9
		C228.6,294.1,227.7,293.4,226.8,292.6z M232.4,296.9l2.2-3.2c0.8,0.6,1.6,1.2,2.4,1.7c0.1,0.1,0.3,0.2,0.4,0.3l-2,3.2
		C234.4,298.2,233.4,297.5,232.4,296.9z M240.3,297.5c1,0.6,2,1,3,1.4l-1.7,3.4c-1-0.5-2.1-1.1-3.1-1.6L240.3,297.5z M244.8,303.8
		l1.8-4c1.1,0.2,2.3,0.4,3.4,0.5l-1.9,4.9C247,304.7,245.9,304.3,244.8,303.8z M253.5,300.4c1.1,0,2.2-0.1,3.4-0.1l-2,7.1
		c-1.1-0.3-2.3-0.7-3.4-1L253.5,300.4z"/>
	<polygon class="st1" points="367.2,167.9 360.8,169.8 363.4,173.4 	"/>
	<polygon class="st1" points="226.4,139.4 230.4,137.4 225.6,132.8 	"/>
	<polygon class="st1" points="372.1,278.8 370.1,282.8 376.7,283.6 	"/>
	<polygon class="st2" points="287.2,337.3 277.8,336 273.6,327.5 269.4,336 260.1,337.3 266.8,344 265.2,353.3 273.6,348.9 
		282,353.3 280.4,344 	"/>
	<path class="st2" d="M277.7,177.2c0.2,0,0.3,0,0.5,0l0.8-20.1c-1.1,0-2.2-0.1-3.3-0.1h-0.1v20.2C276.3,177.2,277,177.2,277.7,177.2
		z"/>
	<path class="st2" d="M327.3,290.3l-17.8-19.5c-0.6,0.5-1.1,1.1-1.6,1.6l16.8,20.2C325.6,291.8,326.5,291.1,327.3,290.3z"/>
	<path class="st2" d="M293.7,179.3l6.1-18.4c-1.1-0.4-2.3-0.7-3.4-1l-5.3,18.8C292,178.9,292.9,179.1,293.7,179.3z"/>
	<path class="st2" d="M337.6,188.4c-0.3-0.4-0.6-0.8-0.8-1.2l-1.5,1.2H337.6z"/>
	<path class="st2" d="M243.3,298.9c-1-0.4-2-0.8-3-1.4l-1.8,3.2c1,0.6,2.1,1.1,3.1,1.6L243.3,298.9z"/>
	<path class="st2" d="M327,262.2l15.7,8.8c0.6-1,1.1-2.1,1.7-3.1l-13.1-6.5C329.8,261.6,328.4,261.9,327,262.2z"/>
	<path class="st2" d="M224.3,290.2c-0.1,0-0.2,0-0.3,0c0,0,0.1,0.1,0.1,0.1L224.3,290.2z"/>
	<path class="st2" d="M224.6,195.2c0.4-0.9,0.9-1.8,1.5-2.6l-9.4-7.8c-0.7,0.9-1.5,1.8-2.2,2.8L224.6,195.2z"/>
	<path class="st2" d="M262.3,177.3l-4.3-18.2c-1.1,0.3-2.3,0.6-3.4,0.9l5,17.5C260.5,177.4,261.4,177.3,262.3,177.3z"/>
	<path class="st2" d="M227.8,209.9l0.5,0.2C228.1,209.4,227.9,209,227.8,209.9z"/>
	<path class="st2" d="M207.4,203.7l-1.8-0.8c-0.1,0.3-0.2,0.5-0.3,0.8H207.4z"/>
	<path class="st2" d="M303,277.6c-0.6,0.6-1.2,1.2-1.8,1.7l11.9,21.2c1-0.6,2-1.2,3-1.8L303,277.6z"/>
	<path class="st2" d="M341.7,259.2c-2,0.1-3.9,0.3-5.3,0.8c-0.2,0.1-0.4,0.1-0.6,0.2l10.1,4.5c0.5-1.1,0.9-2.2,1.4-3.3L341.7,259.2z
		"/>
	<path class="st2" d="M299.3,280.9c-0.7,0.5-1.3,1.1-2,1.6l9.4,21.2c1.1-0.5,2.2-1,3.2-1.5L299.3,280.9z"/>
	<path class="st2" d="M250,300.3c-1.2-0.1-2.3-0.2-3.4-0.5l-1.8,4c1.1,0.5,2.2,0.9,3.3,1.4L250,300.3z"/>
	<path class="st2" d="M315,266.3l19.6,16.3c0.8-0.9,1.5-1.8,2.2-2.8L317.3,265C316.5,265.4,315.8,265.8,315,266.3z"/>
	<path class="st2" d="M237.4,295.7c-0.1-0.1-0.3-0.2-0.4-0.3c-0.7-0.5-1.5-1.1-2.4-1.7l-2.2,3.2c1,0.7,2,1.3,3,1.9L237.4,295.7z"/>
	<path class="st2" d="M222.7,210.4l-0.7-0.3h-7.5C217.3,210.2,220,210.3,222.7,210.4z"/>
	<path class="st2" d="M304.8,268.6l0.4,0.5c0.7-0.5,1-1.1,1.3-1.7l0,0C305.9,267.8,305.3,268.2,304.8,268.6z"/>
	<path class="st2" d="M304.6,275.8l14.4,21c1-0.7,1.9-1.3,2.8-2.1l-15.7-20.7C305.7,274.6,305.2,275.2,304.6,275.8z"/>
	<path class="st2" d="M321.3,259l1,0.6c0.4-0.1,0.8-0.3,1.2-0.5c0.5-0.3,1-0.6,1.5-1l-0.4-0.2C323.5,258.3,322.4,258.6,321.3,259z"
		/>
	<path class="st2" d="M238,184c0.9-0.4,1.7-0.9,2.6-1.3l-8.4-12.1c-1,0.7-1.9,1.4-2.9,2.1L238,184z"/>
	<path class="st2" d="M273,177.2l-1-20.1c-1.2,0.1-2.4,0.1-3.5,0.3l1.9,19.8C271.2,177.2,272.1,177.2,273,177.2z"/>
	<path class="st2" d="M306.1,184.3c0.8,0.4,1.6,0.9,2.3,1.3l10.4-15.3c-1-0.7-1.9-1.3-2.9-1.9L306.1,184.3z"/>
	<path class="st2" d="M293.1,285.5l7,20.8c1.1-0.4,2.2-0.8,3.3-1.2l-8.2-21.1C294.6,284.5,293.9,285,293.1,285.5z"/>
	<path class="st2" d="M254,177.9c0.9-0.1,1.9-0.2,2.8-0.3l-5.6-16.6c-1.1,0.4-2.2,0.8-3.3,1.2L254,177.9z"/>
	<path class="st2" d="M272.8,298.7l-0.5,11.5c1.1,0.1,2.3,0.1,3.4,0.1h0l0-12.3C274.8,298.3,273.8,298.5,272.8,298.7z"/>
	<path class="st2" d="M311.2,269.2l18.7,18.7c0.8-0.8,1.7-1.7,2.4-2.6L313,267.7C312.4,268.1,311.8,268.6,311.2,269.2z"/>
	<path class="st2" d="M283.4,177.4l2.7-19.7c-1.2-0.2-2.3-0.3-3.5-0.4l-1.8,19.9C281.6,177.3,282.5,177.4,283.4,177.4z"/>
	<path class="st2" d="M302.3,270.4c0.3-0.1,0.7-0.2,1-0.3l-0.2-0.3C302.8,270,302.6,270.2,302.3,270.4z"/>
	<path class="st2" d="M243.1,181.3c0.8-0.4,1.7-0.9,2.6-1.3l-7.4-13.3c-1,0.6-2,1.2-3,1.8L243.1,181.3z"/>
	<path class="st2" d="M281.4,294.8c-0.9,0.7-1.8,1.3-2.8,1.8l0.6,13.5c1.2-0.1,2.4-0.1,3.5-0.2L281.4,294.8z"/>
	<path class="st2" d="M296.3,180.1c0.8,0.3,1.7,0.6,2.5,0.9l7.7-17.5c-1.1-0.5-2.2-0.9-3.3-1.3L296.3,180.1z"/>
	<path class="st2" d="M210.5,193.4l12.5,7.7c0.1-1,0.3-2.1,0.6-3.1l-11.1-7.6C211.8,191.4,211.1,192.4,210.5,193.4z"/>
	<path class="st2" d="M312.8,188.4h0.3l11.4-13.9c-0.9-0.7-1.8-1.5-2.8-2.2l-11,14.6C311.4,187.5,312.1,187.9,312.8,188.4z"/>
	<path class="st2" d="M215.2,203.7h3.7c0.7,0,1.4-0.2,2.1-0.3l-12.3-6.9c-0.6,1-1.1,2.1-1.7,3.2L215.2,203.7z"/>
	<path class="st2" d="M301.3,181.9c0.8,0.3,1.6,0.7,2.4,1.1l9.1-16.4c-1-0.6-2.1-1.1-3.1-1.6L301.3,181.9z"/>
	<path class="st2" d="M318.6,260.2L318.6,260.2C318.6,260.2,318.6,260.2,318.6,260.2C318.6,260.2,318.6,260.2,318.6,260.2z"/>
	<path class="st2" d="M316.7,188.4h4l9.1-9.1c-0.8-0.8-1.7-1.6-2.6-2.4L316.7,188.4z"/>
	<path class="st2" d="M290.9,287c-0.8,0.5-1.5,1.1-2.3,1.6l4.6,19.6c1.1-0.3,2.3-0.6,3.4-0.9L290.9,287z"/>
	<path class="st2" d="M228,190.3c0.7-0.7,1.4-1.4,2.2-2l-8.7-8.7c-0.8,0.8-1.6,1.7-2.4,2.5L228,190.3z"/>
	<path class="st2" d="M284,292.6l2.4,17c1.2-0.2,2.3-0.4,3.5-0.6l-3.5-18.5C285.5,291.1,284.8,291.8,284,292.6z"/>
	<path class="st2" d="M224,177.1l8.6,9.4c0.9-0.5,1.8-0.9,2.7-1.3c0,0,0,0,0,0l-8.7-10.4C225.7,175.6,224.8,176.3,224,177.1z"/>
	<path class="st2" d="M329.8,188.4l4.7-3.9c-0.7-0.9-1.5-1.8-2.3-2.6l-7.2,6.6H329.8z"/>
	<path class="st2" d="M286,177.7c0.9,0.1,1.7,0.2,2.6,0.4L293,159c-1.1-0.3-2.3-0.5-3.4-0.7L286,177.7z"/>
	<path class="st2" d="M248.3,179c0.9-0.3,1.8-0.5,2.8-0.7l-6.5-14.7c-1.1,0.5-2.1,1-3.2,1.5L248.3,179z"/>
	<path class="st2" d="M256.9,300.3c-1.2,0.1-2.3,0.1-3.4,0.1l-2,6c1.1,0.4,2.3,0.7,3.4,1L256.9,300.3z"/>
	<path class="st2" d="M338.9,277c0.7-1,1.3-2,2-3l-17.6-10.9c-1.1,0.3-2.2,0.6-3.2,0.9L338.9,277z"/>
	<path class="st2" d="M266.6,299.4l-1.4,10.1c1.2,0.2,2.4,0.3,3.5,0.4l1-10.8C268.8,299.3,267.7,299.3,266.6,299.4z"/>
	<path class="st2" d="M265,177.2c0.9,0,1.8,0,2.7,0l-2.7-19.4c-1.2,0.2-2.3,0.4-3.5,0.6L265,177.2z"/>
	<path class="st2" d="M231.8,291.9c-1.1-0.6-2.2-1-3.3-1.3l-1.7,2.1c0.9,0.8,1.8,1.5,2.8,2.2L231.8,291.9z"/>
	<path class="st2" d="M263.3,299.7c-1,0.1-2.1,0.2-3,0.3l-1.9,8.3c1.1,0.3,2.3,0.5,3.5,0.7l1.7-9.3
		C263.4,299.7,263.4,299.7,263.3,299.7z"/>
	<path class="st2" d="M207.4,246.4c6,1.5,12.4,2.7,18.6,3.6c5.9,0.9,11.5,2.2,17.3,3.3c5.4,1,10.9,4.4,16.8,3.5
		c10.4-1.6,7.2-8.2,8.2-15.6c5.2,0.1,12.1-0.9,14.1-6c1.2-3.1-0.7-11.2,4.3-9.9c0.5,2.5,0.8,6.6,2.2,8.7c1.3,2.1,4.2,3.5,6.2,5
		c4.3,3.4,8.1,7.5,13.5,8.9c2.8,0.7,6.2,2.1,8.1-0.8c2.1-3.1-0.9-5.1,3.1-6c2.4-0.6,5.7,1.1,8.4,0.7c4-0.6,5.6-3.4,6-7.4
		c5.6-1.8,12.6-0.3,18.5-0.8c2.2-0.2,4.2-0.5,6.4-0.7c-0.5-5.7-1.5-11.5-2.5-16.6c-1.2-6.3-4.8-11.5-6.3-17c-0.6-2-0.5-4.4-0.8-6.6
		h-34.7c-3.9-1.1-7.2-4.8-11.1-6.5c-3.5-1.6-5.7-1.9-9.7-1.9c-8,0-15.6-1.6-23.8-1.6c-7.6,0-15.2,1.5-22.4,3.2
		c-6.7,1.6-14.2,5.1-16,12.4c-1,3.9,3.8,15.6-3.1,13.5c-0.1-0.3-0.2-1.1-0.3-1.7c-1.9,0.1-3.7,0.1-5.6,0.1c-2.7,0-5.4-0.2-8.2-0.3
		h-18.4c0.1-0.2,0.1-0.4,0.2-0.7c-0.6,0-1.1,0-1.7,0.1c-2.3,7.7-3.5,15.8-3.5,24.2c0,3.6,0.3,7.2,0.7,10.7c0.3-0.9,0.7-1.9,1.3-2.8
		C197.6,242.1,202.8,245.3,207.4,246.4z M242.3,199c3.9-0.3,9.3-0.9,9.8-5.9c2.9-0.8,5.1,3.7,8.1,4.2c2.5,0.4,6.2-0.6,7.8-2.5
		c1.3-1.5,1-4.7,3.4-4.3c3.3,0.6,2.3,6.2,4,7.7c1.1,0.9,4.3,0.2,5.9,1.4c2.8,2.1,2,4.1,2.1,7.5c4.9,1.5,11.4-0.7,15.9-1.8
		c0.1-1.2,0-2.5,0.1-3.7c3.8-0.7,10.1,1.4,10.4,5.8c2.5,0.1,4.6-0.2,6.5,1.6c1.5,1.5,1.5,3.2,3.7,3.9c1.5,0.5,12.7-1.7,9.3,3
		c-1.3,1.8-8.1,2.5-10.2,3.8c-3.1,1.9-3.8,4.4-7.8,4.9c-0.4,2.1,1.6,2.4,3.1,3c-0.8,3.3-3,4.7-6.4,4.5c-4.3-0.3-5.5-5.7-8.5-8.3
		c-2.9-2.6-6-3.9-8.9-6.6c-2.7-2.5-4.3-3.4-8.1-4.1c-3.5-0.6-7.4,0.1-10.3-2c-1-0.8-1.7-2.8-2.8-3.3c-1.5-0.7-4.4,0.1-5.9,0
		c-2.5-0.1-7.4-1.5-9.2,0c-1.1,0.9-0.7,3.5-1.3,4.6c-0.4,0.8-1.2,1.2-1.9,1.9c-1.4,1.6-2.6,3.1-4,4.7c-2.4,2.7-7,5.7-10.6,6.1
		c-2.2,0.2-8-0.2-9-3.6C239.2,222.4,241.9,207.6,242.3,199z"/>
	<path class="st2" d="M219.2,282.3c4.3,0.6,6.4,2.7,10.2,4.2c9.6,3.8,19.6,5.1,30.1,5.1c6.7,0,13.8,0,19.1-4.8
		c1.5-1.3,2-2.2,2.9-3.7c1.8-3,1.3-2.5,4.4-3.9c2.3-1,5.5-0.9,7.5-2.6c1.8-1.6,2.2-3.8,4.1-5c1.5-0.9,3.2-0.8,4.9-1.1
		c0.3-0.2,0.5-0.4,0.8-0.6c0.6-0.4,1.1-0.8,1.7-1.2c0.6-0.4,1.1-0.8,1.7-1.2c0,0,0,0,0,0c0.4-0.9,0.5-2,1.1-3.5
		c1.2-3.2,0.4-2.9,4.3-3.5c2.2-0.3,4.5-0.1,6.7-0.2c0,0,0,0,0,0c0.9-0.4,1.8-0.8,2.7-1.2c1.1-0.4,2.1-0.8,3.2-1.1
		c0.3-0.1,0.6-0.2,1-0.3c1.3-1.3,2.4-2.9,3.3-4.7c5.4-1,11.4-0.6,16.9-0.9c3.5-0.2,12.7,0.2,8.9-6.3c-2.3-4-13.3-1.5-18.3-1.3
		c-2,0.1-6,0-7.6,1.2c-0.5,0.3-0.8,0.7-1.1,1.1c-0.5,0.1-1.1,0.2-1.6,0.3c0.2,9.2-10.3,12-17.5,9.6c-7.6-2.5-14.1-10.7-22.2-11.5
		c-1.9,5.1,14.6,13.7,17.6,17.2c-3.4,8.2-12.6,1.7-17.1-1.5c-2.5-1.8-10.1-12.1-12.9-8.6c1.3,4.6,8,7,11.6,9.6
		c3.1,2.2,7.9,5.2,9.6,8.6c-6.8,5.6-14.1,0.4-21.1-1.5c-0.6,1.1-0.8,2.3-0.6,3.5c2.8-0.2,4.7,2.5,7.4,3c0,4.2,0.3,6.4-3.5,9.1
		c-3.1,2.2-6.6,1.7-10.6,1.9c-4.4,0.2-4.9-1.8-7.1-5.3c-1.7-2.8-2.8-5.2-5.3-7.4c-9.5-8.4-20.4-13.8-32.2-17.6
		c-4.5-1.4-9.2-2.6-13.8-3.3c-1.1-0.2-3.1-0.7-4.3-0.3c-2.4,0.8-1.4,2.3-2.7,3.9c-0.8,1-4.1,3.2-5.7,3.6c2.7,8,6.5,15.5,11.3,22.3
		c-0.1-0.6-0.1-1.2-0.1-1.7C210.7,280.6,215.1,281.8,219.2,282.3z"/>
	<path class="st2" d="M331.7,188c-0.6,0.1-1.1,0.3-1.7,0.4h2.3C332.2,188.3,331.9,188.1,331.7,188z"/>
	<path class="st1" d="M227.6,221.4c1,3.4,6.8,3.8,9,3.6c3.6-0.4,8.2-3.4,10.6-6.1c1.4-1.6,2.5-3.1,4-4.7c0.7-0.8,1.4-1.2,1.9-1.9
		c0.6-1.1,0.3-3.7,1.3-4.6c1.7-1.4,6.7-0.1,9.2,0c1.6,0.1,4.5-0.7,5.9,0c1.1,0.5,1.8,2.6,2.8,3.3c2.9,2.1,6.8,1.3,10.3,2
		c3.8,0.7,5.4,1.6,8.1,4.1c2.9,2.7,6,4.1,8.9,6.6c3.1,2.7,4.2,8.1,8.5,8.3c3.4,0.2,5.6-1.1,6.4-4.5c-1.5-0.6-3.5-0.9-3.1-3
		c4-0.5,4.7-3,7.8-4.9c2.1-1.3,8.9-2,10.2-3.8c3.4-4.8-7.8-2.5-9.3-3c-2.2-0.8-2.2-2.5-3.7-3.9c-1.9-1.8-4.1-1.5-6.5-1.6
		c-0.3-4.3-6.6-6.5-10.4-5.8c-0.1,1.2,0,2.5-0.1,3.7c-4.5,1.1-11,3.3-15.9,1.8c-0.1-3.4,0.7-5.4-2.1-7.5c-1.6-1.2-4.9-0.5-5.9-1.4
		c-1.7-1.5-0.7-7.1-4-7.7c-2.4-0.4-2.1,2.8-3.4,4.3c-1.6,1.8-5.2,2.9-7.8,2.5c-3-0.5-5.3-5-8.1-4.2c-0.4,5-5.9,5.6-9.8,5.9
		C241.9,207.6,239.2,222.4,227.6,221.4z"/>
	<path class="st2" d="M186.2,296.4c5.3-3,7-9.3,3.9-14.7c-2.7-4.7-7.9-6.5-12.9-4.6l2.8,5c2.2-0.6,4.4,0.2,5.5,2.2
		c1.4,2.5,0.5,5.5-2.3,7c-2.7,1.6-5.8,0.9-7.2-1.6c-1.1-1.9-0.7-4.1,0.7-5.7L174,279c-4.1,3.3-5.1,8.6-2.5,13.2
		C174.6,297.6,180.9,299.4,186.2,296.4z"/>
	<path class="st2" d="M174.6,275.4c6-1.8,8.9-7.5,7.1-13.8h0c-1.9-6.3-7.5-9.5-13.4-7.7c-6,1.8-8.9,7.5-7.1,13.8
		C163,273.9,168.6,277.1,174.6,275.4z M166.1,266.2c-0.9-3,0.7-5.8,3.7-6.7c3.1-0.9,5.9,0.6,6.8,3.6v0c0.9,3-0.7,5.8-3.7,6.7
		C169.9,270.7,167,269.2,166.1,266.2z"/>
	<path class="st2" d="M156.1,232.2c0.1,5.4,3.3,9.3,8.3,10.2l0,2l-7.6,0.2l0.1,5.6l20.4-0.4l-0.1-5.6l-7.6,0.2l0-2
		c4.9-1.1,8-5.2,7.9-10.5c-0.1-6.4-4.5-10.9-10.9-10.7C160.2,221.3,156,225.9,156.1,232.2L156.1,232.2z M166.7,226.9
		c3.2-0.1,5.5,2,5.6,5.1c0.1,3.1-2.1,5.3-5.3,5.3c-3.2,0.1-5.5-2-5.6-5.1C161.3,229.1,163.5,227,166.7,226.9z"/>
	<path class="st2" d="M163.6,217.3l1.2-5.3c-1.2-0.3-1.7-1.4-1.5-2.5c0.2-1.1,1.1-1.8,2.3-1.6c1,0.2,1.6,1.2,1.3,2.6l-0.3,1.6
		l4.4,0.9l0.4-1.6c0.3-1.5,1.3-2.2,2.4-2c1.2,0.3,1.8,1.5,1.5,2.7c-0.3,1.2-1.3,2-2.7,1.7l-1.2,5.5c4.4,1,7.6-2.1,8.5-6.3
		c0.9-4-0.4-8.3-4.5-9.1c-2-0.5-3.9,0.2-5.3,1.9c-0.7-1.7-1.9-2.9-3.7-3.3c-3.9-0.8-6.6,2.3-7.4,5.9
		C158,212.3,159.4,216.4,163.6,217.3z"/>
	<polygon class="st2" points="182.6,198.4 185.3,193.4 175.7,186.4 188.6,187.3 189.4,185.9 181.7,175.5 192.7,179.7 195.5,174.7 
		176.1,167.7 173.4,172.6 180.9,182.1 168.8,181.1 166.2,186 	"/>
	<polygon class="st2" points="193.4,163.5 185.4,156.1 181.6,160.2 196.7,173.9 199.6,170.7 197.1,157.4 205.1,164.7 208.8,160.6 
		193.7,146.9 190.8,150.2 	"/>
	<path class="st2" d="M211,158.8l4.5-3.4l-3.4-4.5l2.4-1.8c3.5-2.6,4.2-7,1.7-10.4c-2.5-3.4-7-4-10.4-1.4l-7,5.2L211,158.8z
		 M208.2,141.7c1.2-0.9,2.6-0.6,3.4,0.5c0.9,1.2,0.7,2.6-0.5,3.4l-1.9,1.4l-2.9-4L208.2,141.7z"/>
	<path class="st2" d="M222.2,150.1l5.4-2.7l-0.5-3.5l6.5-3.2l2.5,2.5l5.5-2.7l-16.4-14.6l-4.9,2.4L222.2,150.1z M230.4,137.4l-4,2
		l-0.8-6.6L230.4,137.4z"/>
	<polygon class="st2" points="252.6,137.6 258.5,125.4 260.6,136.1 266,135.1 262.2,115.1 257.9,115.9 252,128.1 249.9,117.4 
		244.5,118.4 248.3,138.4 	"/>
	<path class="st2" d="M284.7,135.9L284.7,135.9c5.4,0.5,9.9-2.8,11.1-8.1l-5.7-0.5c-0.8,2.2-2.7,3.5-4.9,3.3
		c-2.9-0.2-4.8-2.7-4.5-5.8c0.3-3.1,2.6-5.3,5.5-5c2.1,0.2,3.8,1.7,4.3,3.8l5.7,0.5c-0.4-5.2-4.2-9.1-9.5-9.5
		c-6.2-0.5-11.2,3.6-11.7,9.7C274.3,130.4,278.5,135.4,284.7,135.9z"/>
	<path class="st2" d="M306,140.3L306,140.3c6.2,2,12-0.8,13.9-6.7c1.9-5.9-1.1-11.6-7.3-13.6c-6.2-2-12.1,0.8-14,6.7
		S299.8,138.3,306,140.3z M304.2,128.4c1-3,3.9-4.5,6.8-3.6c2.9,1,4.4,3.8,3.4,6.9c-1,3-3.8,4.5-6.8,3.6l0,0
		C304.7,134.4,303.2,131.5,304.2,128.4z"/>
	<polygon class="st2" points="318.1,144.1 329.8,151 327.9,154.2 332.3,156.8 336.8,149.2 335.1,148.2 342.8,135 338,132.2 
		330.2,145.3 325.6,142.5 333.3,129.4 328.5,126.6 	"/>
	<polygon class="st2" points="335.6,154.8 338.9,157.7 352.2,155.2 344.8,163.2 348.9,166.9 362.6,151.9 359.4,148.9 346.1,151.5 
		353.5,143.5 349.4,139.7 	"/>
	<path class="st2" d="M370.8,162l-21.2,5.4l3.5,4.9l3.3-1l4.2,5.9l-2,2.8l3.6,5l11.8-18.5L370.8,162z M360.8,169.8l6.4-1.9l-3.8,5.5
		L360.8,169.8z"/>
	<path class="st2" d="M366.9,183l-4.7,2l0.6,1.5c1.8,4.2,5.3,5.5,10.6,3.9l6.8-2.1l1.6,3.6l-14,6l2.2,5.2l18.7-8l-5.7-13.3
		l-11.6,3.4c-2.2,0.7-3.5,0.2-4.1-1.3L366.9,183z"/>
	<polygon class="st2" points="370.8,205.8 371.7,210.1 383.9,215.9 373.2,218 374.3,223.4 394.3,219.5 393.4,215.2 381.2,209.4 
		391.9,207.3 390.8,201.9 	"/>
	<path class="st2" d="M388.7,230.5c1.3,0,2,1,2,2.1c0,1.1-0.7,2.1-1.8,2.1c-1,0-1.8-0.8-1.9-2.2l0-1.6l-4.5,0.1l0,1.7
		c0,1.5-0.8,2.5-1.9,2.5c-1.3,0-2.1-1-2.1-2.3c0-1.2,0.8-2.3,2.2-2.3l-0.1-5.6c-4.5,0.1-6.9,3.8-6.8,8c0.1,4.1,2.2,8,6.4,7.9
		c2.1,0,3.7-1,4.8-3c1,1.5,2.5,2.4,4.3,2.4c4-0.1,6-3.7,5.9-7.5c-0.1-4-2.3-7.7-6.6-7.6L388.7,230.5z"/>
	<polygon class="st2" points="375,241.4 373.8,247 384.9,251 372.3,253.8 372,255.4 382.3,263.1 370.5,262.2 369.3,267.7 
		389.9,269.1 391,263.6 381.2,256.5 393.1,254.2 394.3,248.7 	"/>
	<path class="st2" d="M369,267.7l-2.7,5.4l2.5,2.5l-3.2,6.5l-3.5-0.5l-2.7,5.5l21.9,1.7l2.4-4.9L369,267.7z M370.1,282.8l2-4
		l4.7,4.8L370.1,282.8z"/>
	<path class="st2" d="M275.7,323.9c49.8,0,90.3-40.5,90.3-90.3s-40.5-90.3-90.3-90.3s-90.3,40.5-90.3,90.3S225.9,323.9,275.7,323.9z
		 M206.6,282.5c-4.8-6.8-8.6-14.3-11.3-22.3c-1.7-5.1-2.9-10.4-3.6-15.9c-0.4-3.5-0.7-7.1-0.7-10.7c0-8.4,1.2-16.5,3.5-24.2
		c10.4-34.9,42.8-60.5,81.1-60.5c46.7,0,84.7,38,84.7,84.7s-38,84.7-84.7,84.7C247.2,318.3,222,304.1,206.6,282.5z"/>
	<path class="st5" d="M350,413.3l0.8,0.6c0,0,0.1-0.1,0.1-0.1l-1-0.9c0,0.1,0,0.1,0,0.2C350,413.1,350,413.2,350,413.3z"/>
	<path class="st5" d="M351.8,413.1l-1.6-4.3c-0.2,0.1-0.3,0.2-0.5,0.3l1.9,4.1C351.7,413.2,351.8,413.2,351.8,413.1z"/>
	<path class="st5" d="M351.2,413.5l-2.6-3.4c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c-0.1,0.1-0.2,0.2-0.3,0.3c0,0,0,0-0.1,0.1l2.9,3
		C351.1,413.6,351.1,413.6,351.2,413.5z"/>
	<path class="st5" d="M356.9,414.3c-0.1,0-0.1,0-0.1,0c0,0.1,0,0.1,0.1,0.2l0.6-0.1c-0.1-0.1-0.1-0.2-0.2-0.4l-0.4,0.1
		C356.9,414.2,356.9,414.2,356.9,414.3z"/>
	<path class="st5" d="M353.1,406.4l0.6,0.1l0.2-1.2c-0.3-0.1-0.6-0.1-1-0.1l0,0.9L353.1,406.4z"/>
	<path class="st5" d="M350.5,414.5c0,0,0-0.1,0-0.1l-0.3-0.1c0,0.1,0.1,0.2,0.1,0.2L350.5,414.5z"/>
	<path class="st5" d="M353.4,413.2c0.1,0,0.1,0.1,0.2,0.1l1.9-4.1c-0.2-0.1-0.3-0.2-0.5-0.3L353.4,413.2z"/>
	<path class="st5" d="M357.1,415.5l0.4,0.2c0-0.1,0.1-0.1,0.1-0.2L357.1,415.5C357.1,415.5,357.1,415.5,357.1,415.5z"/>
	<path class="st5" d="M356.9,415C356.9,415,356.9,415.1,356.9,415l0.8,0.1c0,0,0-0.1,0.1-0.1c0-0.1-0.1-0.2-0.1-0.3l-0.7,0.1
		C356.9,414.9,356.9,414.9,356.9,415z"/>
	<path class="st5" d="M351.5,413.3l-2.1-3.9c-0.2,0.1-0.3,0.3-0.5,0.4l2.4,3.6C351.4,413.4,351.4,413.3,351.5,413.3z"/>
	<path class="st5" d="M352.2,406.4l0.2-0.5l0-0.8c-0.4,0-0.7,0.1-1.1,0.2l0.2,1.2L352.2,406.4z"/>
	<path class="st5" d="M350.7,408.5l1.3,4.6c0,0,0.1,0,0.1,0l-1.4-7.6c-0.2,0.1-0.4,0.1-0.6,0.2c0.2,0.7,0.4,1.6,0.7,2.7
		C350.8,408.4,350.7,408.5,350.7,408.5z"/>
	<path class="st5" d="M356.1,414.9C356.2,414.9,356.2,414.9,356.1,414.9L356.1,414.9C356.1,414.9,356.1,414.9,356.1,414.9z"/>
	<path class="st5" d="M350.6,414.2c0,0,0-0.1,0.1-0.1l-0.6-0.4c0,0.1,0.1,0.2,0.1,0.3L350.6,414.2z"/>
	<path class="st5" d="M356.6,410.2C356.6,410.2,356.7,410.2,356.6,410.2c0-0.1,0-0.1,0-0.1l-2.6,3.4c0,0,0.1,0.1,0.1,0.1l2.9-3.1
		c0,0,0,0,0,0C356.9,410.5,356.8,410.4,356.6,410.2z"/>
	<polygon class="st5" points="353.6,408 353.7,407 353.4,407.3 	"/>
	<path class="st5" d="M357.3,410.9L357.3,410.9C357.3,411,357.3,411,357.3,410.9C357.3,411,357.3,411,357.3,410.9z"/>
	<path class="st5" d="M358,412.2c0-0.1-0.1-0.2-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1l-3.3,2.3c0,0,0,0.1,0.1,0.1l2.7-1.5
		c0.1-0.2,0.1-0.4,0.2-0.6C357.7,412.1,357.8,412.2,358,412.2z"/>
	<path class="st5" d="M353.2,413.1l1.3-4.6c-0.1,0-0.1-0.1-0.2-0.1c0.3-1.1,0.5-2,0.7-2.7c-0.2-0.1-0.4-0.2-0.5-0.3l-1.4,7.6
		C353.1,413.1,353.2,413.1,353.2,413.1z"/>
	<path class="st5" d="M357.3,411.1c0,0,0-0.1,0-0.1l-3,2.9c0,0,0.1,0.1,0.1,0.1l3.3-2.5c0,0-0.1-0.1-0.1-0.1
		C357.5,411.2,357.4,411.1,357.3,411.1z"/>
	<path class="st5" d="M355.6,414.5C355.7,414.5,355.7,414.5,355.6,414.5c0.1,0,0.1,0,0.2,0.1c0,0,0,0.1,0.1,0.1l0.5-0.1
		c0.1-0.1,0.1-0.2,0.1-0.3c-0.1,0-0.1,0-0.1,0c0,0,0,0,0,0L355.6,414.5C355.6,414.5,355.6,414.5,355.6,414.5z"/>
	<path class="st5" d="M358.6,417.2c0-0.1,0-0.2-0.1-0.3l0,0C358.5,417,358.5,417.1,358.6,417.2z"/>
	<path class="st5" d="M348.1,414.4C348.1,414.3,348.1,414.3,348.1,414.4c0.2-0.2,0.2-0.2,0.3-0.3l-0.4-0.1c-0.1,0.1-0.1,0.2-0.2,0.4
		L348.1,414.4C348.1,414.4,348.1,414.4,348.1,414.4z"/>
	<path class="st5" d="M355.2,414.7c0.1,0,0.1,0,0.1-0.1l-0.5,0.2c0,0,0,0.1,0,0.1l0.2,0C355,414.7,355,414.7,355.2,414.7z"/>
	<path class="st5" d="M349.2,413.1c0,0,0-0.1,0-0.1l-1.8-1.2c-0.1,0.1-0.1,0.2-0.2,0.4c0.1,0,0.3,0,0.5,0c0.1,0.2,0.1,0.4,0.2,0.6
		l1.1,0.6C349,413.3,349.1,413.2,349.2,413.1z"/>
	<path class="st5" d="M352.7,413c0.1,0,0.1,0,0.2,0l0.6-4.7l-0.6-0.3L352.7,413z"/>
	<path class="st5" d="M349.5,412.7C349.5,412.7,349.5,412.7,349.5,412.7C349.5,412.7,349.5,412.7,349.5,412.7
		C349.6,412.7,349.6,412.6,349.5,412.7C349.6,412.6,349.6,412.6,349.5,412.7c0.1,0,0.1,0,0.2,0l-1.8-1.7c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1,0,0.1,0,0.2c-0.1,0-0.1,0.1-0.2,0.2c0,0.1-0.1,0.1-0.1,0.2l1.7,1.3C349.4,412.7,349.4,412.7,349.5,412.7z"/>
	<path class="st5" d="M355.8,409.4l-2.1,3.9c0,0,0.1,0.1,0.1,0.1l2.4-3.6C356.2,409.7,356,409.6,355.8,409.4
		C355.9,409.5,355.9,409.5,355.8,409.4z"/>
	<path class="st5" d="M356.7,413.8l0.4-0.1c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.1v0c0,0,0,0,0,0
		c0-0.1,0-0.1,0.1-0.2l-2.5,1.2c0,0,0,0.1,0,0.1l1.9-0.7c0-0.1,0.1-0.2,0.1-0.3C356.6,413.7,356.7,413.7,356.7,413.8z"/>
	<path class="st5" d="M348.7,413.5l-0.6-0.3c0,0.1,0,0.1,0.1,0.2c0,0,0,0,0,0v0c0,0,0,0,0,0.1c0,0,0,0.1,0,0.2c0,0,0,0,0,0.1
		l0.4,0.1C348.6,413.7,348.6,413.6,348.7,413.5z"/>
	<path class="st5" d="M352.4,413c0,0,0.1,0,0.1,0l0-5.1l-0.7,0.4L352.4,413z"/>
	<polygon class="st5" points="351.5,406.9 351.7,408.2 351.9,407.3 	"/>
	<path class="st13" d="M352.9,426c-0.2,0-0.4,0-0.6,0c0.1,0.1,0.2,0.1,0.3,0.2C352.7,426.1,352.8,426,352.9,426z"/>
	<path class="st14" d="M358.4,416.7C358.4,416.7,358.4,416.7,358.4,416.7c0-0.1-0.1-0.2-0.1-0.3c-0.1,0-0.2,0-0.3,0.1
		C358.1,416.5,358.3,416.6,358.4,416.7z"/>
	<path class="st14" d="M358.5,416.9C358.5,416.9,358.5,416.9,358.5,416.9C358.5,416.9,358.5,416.9,358.5,416.9L358.5,416.9z"/>
	<path class="st14" d="M357.4,416.1c0,0-0.1,0-0.2,0c0,0,0.1,0.1,0.1,0.1C357.4,416.1,357.4,416.1,357.4,416.1z"/>
	<path class="st14" d="M358.3,416.3c-0.1-0.2-0.1-0.4-0.2-0.6c0,0-0.1,0-0.1,0.1C358.1,416,358.1,416.1,358.3,416.3z"/>
	<path class="st14" d="M357,415.5c0,0.1,0.1,0.1,0.3,0.2c0,0-0.1,0.1-0.3,0.1c0,0.1,0.1,0.2,0.3,0.3c0.2-0.2,0.3-0.3,0.3-0.4
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0L357,415.5C357,415.5,357,415.5,357,415.5z"/>
	<polygon class="st2" points="356.2,415.1 356.2,415.1 356.2,415.1 356.2,415.1 	"/>
	<path class="st2" d="M357.3,415.3c0,0-0.1,0.1-0.2,0.2l0.4,0c0.1-0.1,0.1-0.2,0.2-0.4l-0.7,0C357,415.2,357.1,415.2,357.3,415.3z"
		/>
	<path class="st2" d="M357,414.7C357,414.7,357,414.8,357,414.7l0.6,0c-0.1-0.1-0.1-0.2-0.2-0.3l-0.6,0.1
		C356.9,414.6,356.9,414.6,357,414.7z"/>
	<path class="st2" d="M356.2,414.9C356.2,414.9,356.2,414.9,356.2,414.9c0-0.1,0-0.1-0.1-0.1c0.1,0,0.1-0.1,0.2-0.2l-0.5,0.1
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0.1,0.1,0.1,0.1C356.1,414.9,356.1,414.9,356.2,414.9L356.2,414.9z"/>
	<path class="st2" d="M348,414.4l-0.3-0.1c0,0.1-0.1,0.2-0.1,0.3c0.1,0,0,0,0.1-0.1C347.9,414.5,347.9,414.5,348,414.4z"/>
	<path class="st2" d="M356.8,414.1l0.4-0.1c-0.1-0.1-0.1-0.2-0.2-0.3l-0.4,0.1C356.7,413.9,356.8,414,356.8,414.1z"/>
	<path class="st2" d="M348.4,414.1c0-0.1,0-0.2,0.1-0.3l-0.4-0.1c-0.1,0.1-0.1,0.2-0.2,0.3L348.4,414.1
		C348.4,414.1,348.4,414.1,348.4,414.1z"/>
	<path class="st2" d="M348.8,413.4C348.8,413.4,348.8,413.4,348.8,413.4C348.8,413.4,348.8,413.4,348.8,413.4
		c0.1-0.1,0.2-0.1,0.2-0.1l-1.1-0.6c0,0.2,0.1,0.3,0.1,0.5L348.8,413.4C348.7,413.5,348.7,413.4,348.8,413.4z"/>
	<path class="st2" d="M349.2,412.9c0-0.1,0-0.1,0-0.1c0,0,0,0,0.1,0l-1.7-1.3c-0.1,0.1-0.1,0.3-0.2,0.4l1.8,1.2
		C349.2,413,349.2,412.9,349.2,412.9z"/>
	<polygon class="st2" points="352.6,405.4 352.9,406 353,405.1 353,405.1 352.4,405.1 352.4,405.1 352.4,405.9 	"/>
	<path class="st2" d="M352,413.1l-1.3-4.6c-0.1,0.1-0.3,0.2-0.4,0.3l1.6,4.3c-0.1,0-0.1,0-0.2,0.1l-1.9-4.1
		c-0.1,0.1-0.2,0.2-0.3,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l2.1,3.9c0,0-0.1,0.1-0.1,0.1l-2.4-3.6c-0.1,0.1-0.2,0.2-0.3,0.3
		l2.6,3.4c0,0-0.1,0.1-0.1,0.1l-2.9-3c-0.1,0.1-0.2,0.2-0.3,0.3l1.8,1.7c0.1,0,0.1,0,0.2,0c0,0.1,0.1,0.1,0.1,0.2l1,0.9
		c0,0-0.1,0.1-0.1,0.1l-0.8-0.6c0,0.1,0,0.3,0.1,0.4l0.6,0.4c0,0,0,0.1-0.1,0.1l-0.5-0.2c0,0.1,0.1,0.2,0.1,0.3l0.3,0.1
		c0,0,0,0.1,0,0.1l-0.2-0.1c0.1,0.1,0.1,0.3,0.2,0.4c0.1-0.1,0.2-0.1,0.3-0.1c0.1,0,0.1,0.1,0.2,0.1c0.1,0,0.1,0.1,0.1,0.1
		c0.1,0.3,0.2,0.6,0.4,0.8c0.3-0.2,0.4-0.2,0.6-0.2c0.3,0.5,0.6,0.8,1,0.8c0.1-0.1,0.1-0.3,0.1-0.5c0,0.1,0,0.2,0.1,0.3
		c0.4-0.4,0.8-0.8,1.1-1.2c0.2,0,0.3,0,0.4,0c0-0.1,0-0.1,0.1-0.2l-0.2,0c0,0,0-0.1,0-0.1l0.5-0.2c0,0,0,0,0-0.1c0.1,0,0.2,0,0.3,0
		l0.7-0.2c0.1-0.1,0.2-0.3,0.2-0.4l-1.9,0.7c0,0,0-0.1,0-0.1l2.5-1.2c0-0.2,0.1-0.3,0.1-0.5l-2.7,1.5c0,0,0-0.1-0.1-0.1l3.3-2.3
		c-0.1-0.1-0.1-0.3-0.2-0.4l-3.3,2.5c0,0-0.1-0.1-0.1-0.1l3-2.9c0,0,0,0,0,0c0,0,0,0,0,0l0,0c-0.1-0.1-0.2-0.2-0.3-0.3l-2.9,3.1
		c0,0-0.1-0.1-0.1-0.1l2.6-3.4c-0.1-0.1-0.2-0.2-0.3-0.3l-2.4,3.6c0,0-0.1-0.1-0.1-0.1l2.1-3.9c0,0,0,0-0.1-0.1c0,0,0,0,0,0
		c-0.1-0.1-0.2-0.2-0.3-0.2l-1.9,4.1c-0.1,0-0.1-0.1-0.2-0.1l1.6-4.4c-0.1-0.1-0.3-0.2-0.4-0.3l-1.3,4.6c0,0-0.1,0-0.1,0l1.4-7.6
		l0-0.1l-0.6-0.1l0,0l-0.2,1.2l0.5,0.1l-0.5,0.5l-0.1,1l0.1,0.3l-0.1-0.1l-0.6,4.7c-0.1,0-0.1,0-0.2,0l0.2-5.1l-0.2-0.1l-0.2,0.1
		l0,5.1c0,0-0.1,0-0.1,0l-0.6-4.7l0,0l0-0.1l-0.2-1.3l-0.5-0.4l0.4,0l-0.2-1.2l0,0l-0.6,0.1l0,0.1l1.4,7.6
		C352.1,413,352.1,413.1,352,413.1z"/>
	<polygon class="st3" points="352.9,406 352.6,405.4 352.4,405.9 352.2,406.4 351.5,406.5 351.1,406.5 351.5,406.9 351.9,407.3 
		351.7,408.2 351.7,408.3 351.7,408.3 352.4,407.9 352.6,407.8 352.9,407.9 353.5,408.3 353.6,408.3 353.6,408 353.4,407.3 
		353.7,407 354.2,406.5 353.8,406.5 353.1,406.4 	"/>
	<path class="st15" d="M349.2,413.1C349.2,413.1,349.2,413.1,349.2,413.1c0-0.1,0.1-0.2,0.1-0.2c0,0,0,0.1,0,0.1
		C349.2,413.1,349.2,413.1,349.2,413.1z"/>
	<path class="st15" d="M349.6,412.6c0.2,0.3,0,0.6-0.2,0.8c-0.2,0.2-0.2,0.4,0,0.6c0.2,0.1,0.2,0.3,0,0.5c-0.1-0.2-0.2-0.3-0.4-0.4
		c0,0.1-0.1,0.1-0.3,0.1c0,0.2,0,0.5,0,0.7c0.1,0.1,0.2,0.1,0.3,0.1c-0.1,0.2-0.1,0.6,0,1c0-0.1,0-0.2,0-0.2l0.3-0.1
		c0-0.1,0-0.1-0.1-0.1c0,0,0-0.1,0.1-0.1c0.2-0.1,0.4-0.2,0.5-0.2c0.1,0,0.1,0.1,0,0.1c-0.1,0.2,0,0.3,0.2,0.4c0,0.1,0,0.2,0,0.3h0
		v0l-0.2,0.1c0.1,0.6,0.1,1.2,0.2,1.9c0.1,0,0.2,0.1,0.3,0.1c0,0.1,0,0.3,0,0.4c-0.1,0-0.1,0-0.2,0c0,0.4,0.1,0.7,0.1,0.9
		c0,0,0.1-0.1,0.1-0.1c0,0,0-0.1,0-0.1c0.1-0.1,0.2-0.2,0.2-0.2c-0.1,0-0.1,0-0.1,0c0.1-0.1,0.1-0.1,0.2-0.2c-0.1,0-0.1,0-0.1,0
		c0.1-0.1,0.2-0.2,0.2-0.4c-0.1,0-0.1,0-0.2,0c0.1-0.1,0.2-0.3,0.3-0.5c0.1,0.2,0.2,0.3,0.3,0.5c-0.1,0-0.1,0-0.1,0
		c0,0.1,0.1,0.2,0.2,0.3c0,0-0.1,0-0.1,0c0,0.1,0.1,0.1,0.2,0.2c0-0.1,0-0.1,0-0.2c0,0,0,0.1,0,0.1c0.1-0.2,0.1-0.3,0.1-0.3
		c-0.1,0-0.1,0-0.2,0c0.3-0.3,0.5-0.6,0.5-0.7c0-0.1,0-0.1-0.1-0.1c0.1-0.1,0.2-0.2,0.2-0.3c0,0-0.1,0-0.1-0.1
		c0.1-0.1,0.2-0.3,0.3-0.5c0.1,0.2,0.2,0.3,0.3,0.4c-0.1,0-0.1,0-0.1,0.1c0,0,0.1,0.1,0.2,0.2c-0.1,0-0.1,0-0.1,0.1
		c0.1,0.1,0.2,0.2,0.3,0.2c0.2-0.1,0.3-0.3,0.4-0.4c-0.2,0-0.3,0.1-0.3,0c0.3-0.3,0.4-0.5,0.4-0.6c0,0-0.1,0-0.2,0
		c0.1-0.1,0.2-0.2,0.3-0.4c-0.4,0-0.7-0.2-1-0.8c-0.1-0.1-0.3,0-0.6,0.2c-0.2-0.3-0.3-0.5-0.4-0.8c0-0.1,0-0.1-0.1-0.1
		c-0.1,0-0.2-0.1-0.2-0.1c-0.1-0.1-0.2,0-0.3,0.1c-0.1-0.1-0.1-0.2-0.2-0.4c0-0.1-0.1-0.1-0.1-0.2c0-0.1-0.1-0.2-0.1-0.3
		c0-0.1-0.1-0.2-0.1-0.3c0-0.1-0.1-0.2-0.1-0.4c0-0.1,0-0.1,0-0.2c0-0.1,0-0.2,0-0.2c0-0.1,0-0.1-0.1-0.2
		C349.8,412.7,349.8,412.6,349.6,412.6C349.7,412.6,349.6,412.6,349.6,412.6z M349.7,414.8c0.1-0.2,0.2-0.2,0.3-0.2
		c0.2,0,0.2,0.2,0.2,0.5C350.1,415,350,414.9,349.7,414.8z M350.2,416.6c0.1-0.1,0.1-0.3,0.1-0.4c0.1,0,0.3,0.1,0.5,0.2
		c-0.1,0-0.2,0.1-0.1,0.2c0.1,0.3,0.2,0.5,0.1,0.8C350.6,416.8,350.4,416.6,350.2,416.6z M351,417.8c-0.2,0.1-0.3,0.1-0.3,0
		c-0.1-0.1,0-0.2,0.2-0.2c0.2-0.1,0.4,0,0.3,0.2C351.2,417.7,351.1,417.7,351,417.8z M351.6,415.9c0.1,0,0.2,0,0.3-0.1
		c-0.2,0.4-0.2,0.6-0.2,0.6c0.1,0.1,0.1,0.3,0.1,0.6c0-0.2-0.1-0.4-0.3-0.6C351.7,416.1,351.7,416,351.6,415.9z M350.8,414.8
		c0,0.1,0,0.3,0.1,0.8c-0.1-0.3-0.2-0.6-0.4-0.7C350.7,414.9,350.8,414.9,350.8,414.8z"/>
	<path class="st15" d="M355.8,414.6C355.8,414.5,355.7,414.5,355.8,414.6C355.7,414.5,355.8,414.5,355.8,414.6
		c0,0.1,0.1,0.1,0.1,0.2C355.9,414.7,355.9,414.7,355.8,414.6C355.8,414.6,355.8,414.6,355.8,414.6z"/>
	<path class="st15" d="M352.3,418.2c0,0,0.1,0.1,0.3,0.2c0.2-0.1,0.3-0.2,0.3-0.4c-0.2,0.1-0.4,0.1-0.4,0
		C352.4,418,352.3,418.1,352.3,418.2z"/>
	<path class="st15" d="M348.6,418.3c0,0.1,0.1,0.1,0.1,0.1l0-0.2C348.7,418.2,348.7,418.3,348.6,418.3z"/>
	<path class="st15" d="M355.6,416.2c0,0-0.1,0-0.1,0c0,0.1,0,0.2,0.1,0.3c0.1-0.1,0.2-0.3,0.3-0.4c-0.1-0.1-0.2-0.2-0.2-0.3
		c-0.1-0.3-0.3-0.2-0.5,0.3c0-0.1,0.1-0.2,0.1-0.2C355.4,415.9,355.5,416,355.6,416.2z"/>
	<path class="st15" d="M355.6,414.5C355.6,414.5,355.6,414.5,355.6,414.5c-0.1,0-0.2,0-0.3,0C355.4,414.5,355.5,414.5,355.6,414.5z"
		/>
	<path class="st15" d="M348.1,414.4C348.1,414.3,348.2,414.3,348.1,414.4C348.1,414.3,348.1,414.3,348.1,414.4
		C348.1,414.4,348.1,414.4,348.1,414.4z"/>
	<path class="st15" d="M348.8,418.5c0,0,0,0-0.1,0.1c0,0.2,0.1,0.3,0.2,0.3c-0.1,0-0.1,0.1-0.2,0.1c0,0.1,0.1,0.1,0.2,0.1
		c-0.1,0.1-0.1,0.1-0.2,0.1c0,0.1,0.1,0.2,0.2,0.3l0.1-0.9L348.8,418.5z"/>
	<path class="st15" d="M347.2,419.1c-0.1,0.1-0.2,0.1-0.2,0.1c0,0.1,0,0.1,0,0.2C347.1,419.3,347.2,419.2,347.2,419.1z"/>
	<path class="st15" d="M347.1,418.7c0.1-0.2,0.2-0.4,0.3-0.7c0,0.2,0.1,0.4,0.3,0.6c-0.1,0-0.1,0-0.1,0.1c0.1,0.3,0.2,0.5,0.3,0.5
		c-0.2,0-0.2,0.1-0.2,0.1c0.1,0.1,0.2,0.2,0.3,0.3c0.1-0.1,0.1-0.2,0.2-0.3c-0.1,0-0.2,0-0.3,0c0.2-0.1,0.3-0.3,0.4-0.5
		c-0.1,0-0.2,0-0.2,0c0.3-0.2,0.4-0.4,0.3-0.4c0,0-0.1,0-0.2,0c0.1-0.1,0.2-0.2,0.2-0.3c-0.1,0-0.1,0.1-0.1,0
		c0.2-0.3,0.3-0.5,0.3-0.7c0.1,0.2,0.2,0.4,0.3,0.6c0,0-0.1,0-0.1,0c0.1,0.1,0.1,0.2,0.2,0.2l0.3-0.1l0.2-1.9c0,0,0,0,0,0l0,0
		l-0.1-0.1c0,0,0,0,0,0.1c-0.1-0.1-0.2-0.1-0.4-0.1c0-0.1,0-0.2,0-0.3c-0.1-0.1-0.3-0.2-0.4-0.2c-0.1,0.1-0.2,0.3-0.4,0.4
		c0.3,0.3,0.3,0.8,0.1,1.6c-0.1-0.2-0.3-0.3-0.5-0.3c0,0.6-0.2,0.9-0.6,0.8c0,0.4,0,0.8,0,1.2c0.1-0.1,0.2-0.3,0.3-0.5
		C347.2,418.7,347.1,418.8,347.1,418.7z"/>
	<polygon class="st15" points="349.5,412.7 349.5,412.7 349.5,412.7 	"/>
	<path class="st15" d="M353.6,417.8C353.6,417.8,353.6,417.8,353.6,417.8C353.7,417.8,353.7,417.8,353.6,417.8
		C353.7,417.8,353.6,417.8,353.6,417.8z"/>
	<path class="st15" d="M356.1,414.9C356.1,414.9,356.1,414.9,356.1,414.9C356.1,414.9,356.1,414.9,356.1,414.9
		C356.1,414.9,356.1,414.9,356.1,414.9C356.1,414.9,356.1,414.9,356.1,414.9z"/>
	<polygon class="st15" points="356.2,415.1 356.2,415.1 356.2,415.1 356.2,415.1 	"/>
	<path class="st15" d="M356.1,414.9c0,0-0.1,0-0.1-0.1C356,414.8,356,414.9,356.1,414.9z"/>
	<path class="st15" d="M348.8,413.4C348.8,413.4,348.8,413.4,348.8,413.4C348.8,413.4,348.8,413.4,348.8,413.4z"/>
	<path class="st15" d="M353.4,416.9c0.1,0.1,0.2,0.2,0.2,0.2c0-0.2,0.2-0.4,0.4-0.6c-0.1,0.3-0.2,0.5-0.3,0.6c0,0,0.1,0,0.1,0.1
		c-0.1,0-0.2,0-0.3,0c0,0.2,0.1,0.4,0.3,0.5c0.1-0.1,0.2-0.3,0.2-0.4c-0.1,0-0.2,0-0.2,0c0.2-0.2,0.4-0.3,0.4-0.5c0,0-0.1,0-0.1,0
		c0.1-0.2,0.2-0.4,0.2-0.6c0,0.2,0.1,0.4,0.2,0.6c0,0-0.1,0-0.1,0c0.1,0.3,0.2,0.4,0.3,0.5c0.1-0.1,0.1-0.2,0.1-0.3
		c-0.1,0-0.1,0-0.2,0c0.2-0.1,0.4-0.3,0.4-0.7c0,0.1,0.1,0.1,0.1,0.2c0.1-0.1,0.2-0.2,0.2-0.3c-0.1,0-0.1,0-0.2,0.1
		c0-0.1,0.1-0.2,0.1-0.2c0-0.2,0-0.5,0.2-0.8c0.1-0.2,0.1-0.4-0.1-0.6c0,0,0,0,0-0.1c0,0,0,0,0,0.1c0,0-0.1,0-0.1,0.1
		c-0.1,0-0.2,0.1-0.2,0.2c0,0-0.1,0.1-0.1,0.2c-0.1,0.1-0.3,0.1-0.4,0c-0.3,0.5-0.7,0.9-1.1,1.2c0.1,0.3,0.1,0.5,0.2,0.6
		C353.5,416.9,353.4,416.9,353.4,416.9z M354.7,416.3c-0.1-0.1,0-0.3,0.3-0.6C354.9,416,354.9,416.2,354.7,416.3z M354.7,415
		c0,0,0.1,0,0.2,0c-0.1,0.3-0.1,0.5-0.1,0.6l0,0c-0.1,0-0.2,0-0.3,0C354.6,415.4,354.7,415.2,354.7,415z"/>
	<path class="st16" d="M347.5,419.8c0.1-0.1,0.2-0.1,0.3-0.2c-0.1-0.1-0.2-0.2-0.3-0.3c0,0,0.1-0.1,0.2-0.1c-0.1,0-0.2-0.2-0.3-0.5
		c0,0,0.1-0.1,0.1-0.1c-0.1-0.2-0.2-0.4-0.3-0.6c-0.1,0.2-0.2,0.5-0.3,0.7c0.1,0,0.1,0,0.2,0c-0.1,0.2-0.2,0.3-0.3,0.5c0,0,0,0,0,0
		c0,0,0.1,0,0.2-0.1c0,0.1-0.1,0.2-0.2,0.2c0,0.3,0.1,0.6,0.2,0.9c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0.1
		c0.2-0.4,0.3-0.6,0.3-0.6C347.7,419.9,347.6,419.8,347.5,419.8z"/>
	<path class="st17" d="M348.2,421.5c0,0,0-0.2-0.1-0.2c0.1-0.1,0.2-0.1,0.2-0.2c0-0.1,0-0.1-0.1-0.1c0.1-0.1,0.1-0.3,0.1-0.5
		c0.2,0.2,0.3,0.4,0.3,0.5c-0.1,0-0.1,0-0.2,0c0,0.1,0.1,0.1,0.2,0.2c-0.1,0-0.1,0.1-0.2,0.1c0,0.1,0.1,0.1,0.2,0.1l0.2-1.9
		c-0.1-0.1-0.2-0.2-0.2-0.3c0.1,0,0.1-0.1,0.2-0.1c-0.1,0-0.1-0.1-0.2-0.1c0.1,0,0.2,0,0.2-0.1c-0.1,0-0.2-0.1-0.2-0.3
		c0.1,0,0.1,0,0.1-0.1l0,0l0-0.1c-0.1,0-0.1-0.1-0.1-0.1c0.1,0,0.1,0,0.2-0.1c-0.1,0-0.2-0.1-0.2-0.2c0.1,0,0.1,0,0.1,0
		c-0.2-0.2-0.3-0.4-0.3-0.6c0,0.1-0.1,0.3-0.3,0.7c0,0,0.1,0,0.1,0c0,0.1-0.1,0.2-0.2,0.3c0.1,0,0.1,0,0.2,0c0.1,0,0,0.2-0.3,0.4
		c0.1,0,0.1,0,0.2,0c-0.1,0.2-0.2,0.4-0.4,0.5c0.1,0,0.2,0,0.3,0c0,0.1-0.1,0.2-0.2,0.3c-0.1,0.1-0.2,0.2-0.3,0.2
		c0.2,0,0.2,0.1,0.2,0.1c0,0-0.1,0.2-0.3,0.6c0.1,0.2,0.2,0.4,0.3,0.6c0,0,0,0,0,0c0.1,0.2,0.2,0.4,0.3,0.7c0-0.1,0.1-0.1,0.1-0.2
		C348.2,421.6,348.3,421.6,348.2,421.5z"/>
	<path class="st18" d="M349.7,415.9l0.4,0.2l0,0.1h0c0-0.1,0-0.2,0-0.3c-0.2-0.1-0.3-0.2-0.2-0.4c0.1-0.1,0.1-0.1,0-0.1
		c-0.1,0-0.3,0.1-0.5,0.2c-0.1,0-0.1,0.1-0.1,0.1c0.1,0,0.1,0,0.1,0.1l0.4-0.1L349.7,415.9z M349.8,415.7
		C349.8,415.7,349.8,415.7,349.8,415.7C349.8,415.7,349.9,415.7,349.8,415.7c0.1,0.1,0.1,0.1,0,0.1
		C349.8,415.8,349.8,415.7,349.8,415.7z M350,415.9C350,415.9,350,415.9,350,415.9c0,0-0.1-0.1-0.1-0.1
		C350,415.8,350,415.9,350,415.9z M349.9,415.8c0,0,0.1,0.1,0.1,0.2c0,0,0,0,0,0C349.9,415.9,349.9,415.9,349.9,415.8
		C349.8,415.9,349.8,415.9,349.9,415.8C349.9,415.8,349.9,415.8,349.9,415.8z M349.5,415.6L349.5,415.6c0,0,0-0.1,0-0.1
		c0.1,0,0.2-0.1,0.3-0.1c0,0,0,0,0,0.1c0,0-0.1,0-0.1,0C349.6,415.6,349.5,415.6,349.5,415.6z"/>
	<path class="st18" d="M349.3,416.2C349.3,416.2,349.3,416.2,349.3,416.2L349.3,416.2L349.3,416.2z"/>
	<path class="st18" d="M350.1,419.6C350.1,419.6,350.1,419.6,350.1,419.6c0.1-0.1,0-0.2,0.1-0.2c0,0.1,0,0.1,0,0.2c0,0,0,0,0.1-0.1
		c0-0.2-0.1-0.5-0.1-0.9l-0.4-0.1l0.1,2.9c0,0,0,0,0,0c0.1-0.1,0.1-0.3,0-0.3c0.2-0.1,0.3-0.2,0.2-0.3c0,0-0.1-0.1-0.1-0.1
		c0.2,0,0.3-0.2,0.1-0.3c0-0.1,0.2,0,0.2-0.2c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0-0.1,0.1-0.1,0.2-0.2
		c0-0.1,0-0.1-0.1-0.2C350.2,419.6,350.1,419.6,350.1,419.6z M350.2,419.1C350.2,419.1,350.2,419.1,350.2,419.1
		c-0.1,0.1-0.1,0.1-0.2,0.1C350,419.1,350.1,419.1,350.2,419.1C350.2,419,350.2,419.1,350.2,419.1z M350,419.3L350,419.3
		C349.9,419.3,349.9,419.3,350,419.3C349.9,419.3,349.9,419.3,350,419.3c-0.1-0.1,0-0.1,0-0.1c0,0,0,0.1,0.1,0.1
		C350.1,419.3,350.1,419.3,350,419.3C350,419.3,350,419.3,350,419.3z M350,419.4C350,419.4,350,419.4,350,419.4
		C350,419.4,350,419.4,350,419.4C350,419.4,350,419.4,350,419.4C350,419.4,350,419.4,350,419.4C350,419.4,350,419.4,350,419.4z
		 M350,419.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0C350.1,419,350.1,419,350,419.1z M350.2,418.8
		C350.2,418.8,350.2,418.8,350.2,418.8c-0.1,0-0.1,0-0.1-0.1C350.2,418.6,350.2,418.6,350.2,418.8z M350,418.6
		C350,418.6,350,418.6,350,418.6C350,418.6,350,418.6,350,418.6C350,418.6,350,418.6,350,418.6C350,418.6,350,418.6,350,418.6z
		 M350.1,418.8C350.1,418.8,350.1,418.8,350.1,418.8c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0.1,0
		C350,418.7,350.1,418.8,350.1,418.8z M350,418.6c0,0.1-0.1,0.1-0.1,0.1v0c0,0,0-0.1,0-0.1C349.9,418.6,349.9,418.6,350,418.6z
		 M349.8,419.2c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1C349.9,419.2,349.9,419.2,349.8,419.2z M349.9,419.5
		c0.1,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0.1c-0.1,0-0.1,0.1-0.2,0.1C349.9,419.7,349.9,419.7,349.9,419.5z M349.9,420.1
		c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1C350,420.1,350,420.1,349.9,420.1z M350.2,420.2
		C350.1,420.2,350.1,420.2,350.2,420.2C350.1,420.2,350.1,420.2,350.2,420.2c-0.1,0.1-0.2,0.1-0.2,0.1c0,0,0,0,0,0
		C350,420.1,350,420.1,350.2,420.2C350.1,420.1,350.1,420.1,350.2,420.2z M350.1,420c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0
		c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0C350.1,419.9,350.1,420,350.1,420z"/>
	<path class="st18" d="M349.7,416.1l0,1.7l0.1,0.1l0,0.3l0.6,0.3c0-0.1,0-0.3,0-0.4c-0.1,0-0.2,0-0.3-0.1c-0.1-0.7-0.2-1.3-0.2-1.9
		L349.7,416.1L349.7,416.1z M349.8,416.7C349.8,416.7,349.8,416.7,349.8,416.7c0,0.1,0,0.1,0,0.1
		C349.8,416.8,349.7,416.7,349.8,416.7z M349.9,417.5c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0v0
		C349.9,417.6,349.9,417.6,349.9,417.5z M349.9,417.4C349.9,417.4,349.9,417.4,349.9,417.4C349.9,417.4,349.9,417.3,349.9,417.4
		C349.9,417.3,349.9,417.3,349.9,417.4C349.9,417.4,349.9,417.4,349.9,417.4C349.9,417.4,349.9,417.4,349.9,417.4z M349.8,417
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0C349.9,417.1,349.8,417.1,349.8,417z M349.9,416.9C349.9,416.9,349.9,416.9,349.9,416.9
		C349.9,416.9,349.9,416.9,349.9,416.9C349.9,416.8,349.9,416.8,349.9,416.9C349.9,416.8,349.9,416.9,349.9,416.9
		C349.9,416.9,349.9,416.9,349.9,416.9C349.9,416.9,349.9,416.9,349.9,416.9z M349.9,416.7C349.9,416.7,349.8,416.6,349.9,416.7
		C349.8,416.6,349.8,416.6,349.9,416.7C349.9,416.6,349.9,416.6,349.9,416.7C349.9,416.6,349.9,416.6,349.9,416.7
		C349.9,416.7,349.9,416.7,349.9,416.7z M349.9,416.5C349.9,416.5,349.9,416.5,349.9,416.5C349.8,416.5,349.8,416.5,349.9,416.5
		C349.9,416.5,349.9,416.5,349.9,416.5C349.9,416.5,349.9,416.5,349.9,416.5C349.9,416.5,349.9,416.5,349.9,416.5
		C349.9,416.5,349.9,416.5,349.9,416.5z M349.9,416.4C349.8,416.4,349.8,416.4,349.9,416.4C349.8,416.4,349.7,416.4,349.9,416.4
		C349.8,416.3,349.8,416.3,349.9,416.4C349.8,416.4,349.9,416.4,349.9,416.4C349.9,416.4,349.9,416.4,349.9,416.4z M349.8,417.1
		c0,0,0.1,0.1,0.1,0.1c0,0,0,0-0.1,0C349.8,417.2,349.8,417.2,349.8,417.1z M349.8,417.8c0-0.1,0-0.2,0-0.2c0,0,0,0,0,0
		c0,0,0.1,0.1,0.1,0.1C349.9,417.8,349.9,417.8,349.8,417.8z M349.9,417.8C349.9,417.8,349.9,417.8,349.9,417.8c0.1,0,0.2,0,0.2,0.1
		c0,0,0,0,0,0C350,417.9,349.9,417.9,349.9,417.8C349.9,417.9,349.9,417.8,349.9,417.8z M350,418.3c0,0-0.1,0-0.1-0.1
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0C350,418.2,350.1,418.3,350,418.3C350.1,418.3,350,418.3,350,418.3z M350.3,418.4
		C350.3,418.4,350.3,418.4,350.3,418.4C350.2,418.4,350.2,418.4,350.3,418.4c-0.1-0.1,0-0.2,0-0.2
		C350.3,418.3,350.3,418.3,350.3,418.4z M350.2,418.2L350.2,418.2C350.2,418.2,350.2,418.2,350.2,418.2
		C350.2,418.2,350.2,418.2,350.2,418.2c-0.1,0.2-0.1,0.1-0.2,0c0,0,0,0,0-0.1c0,0,0,0,0,0C350.1,418.2,350.2,418.2,350.2,418.2z
		 M350.1,417.7c0,0,0,0,0,0.2c0,0,0,0,0,0C350,417.8,350,417.8,350.1,417.7C350,417.7,350,417.7,350.1,417.7
		C350.1,417.7,350.1,417.7,350.1,417.7z M350,417.4c-0.1-0.1-0.1-0.2,0-0.2C350.1,417.2,350.1,417.4,350,417.4z M350,416.7
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0C349.9,416.8,349.9,416.8,350,416.7C349.9,416.7,349.9,416.7,350,416.7C350,416.7,350,416.7,350,416.7
		z M349.9,416.3C350,416.4,349.9,416.4,349.9,416.3C349.9,416.4,349.9,416.4,349.9,416.3C349.9,416.4,349.9,416.4,349.9,416.3
		C349.9,416.3,349.9,416.3,349.9,416.3z M349.9,416.2C349.9,416.3,349.9,416.3,349.9,416.2C349.9,416.3,349.9,416.3,349.9,416.2
		c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0C349.8,416.2,349.9,416.2,349.9,416.2z"/>
	<path class="st19" d="M350.2,418.6c0.1,0,0.2,0,0.2,0l-0.6-0.3l0-0.3l-0.1-0.1l0-1.7l0,0l0.2,0.1l0.2-0.1v0l0-0.1l-0.4-0.2l0-0.2
		l-0.4,0.1l-0.3,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0l0.1,0.1l0,0l0,0l0,0l-0.2,1.9l-0.3,0.1l0,0.2l0,0.1l0,0l0.2,0.1l-0.1,0.9
		l-0.2,1.9c0,0,0,0,0.1,0c0.2,0,0.5-0.2,0.1-0.4c0.1,0,0.3-0.1,0.1-0.2c0.2,0,0.1-0.2,0.1-0.2c0,0,0.2-0.1,0.1-0.2c0,0,0,0,0.1-0.1
		c0,0-0.1,0-0.1,0v0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.2-0.1,0.3,0.1c0,0-0.1,0.1-0.2,0.1
		c0,0,0,0,0.1,0.1c-0.1,0.1,0,0.2,0.1,0.2c-0.1,0.1-0.1,0.2,0.1,0.2c-0.1,0.1-0.1,0.1,0.1,0.2c0.1,0-0.2,0.1,0.1,0.3
		c0.1,0,0.2,0,0.2-0.1l-0.1-2.9L350.2,418.6z M349.6,415.8c0,0,0,0.1,0,0.1c0,0,0,0,0,0c-0.1-0.1-0.1-0.1-0.1-0.1
		C349.5,415.8,349.6,415.7,349.6,415.8z M349.3,415.8c0,0-0.1,0.1-0.1,0.2v0C349.2,415.9,349.2,415.9,349.3,415.8
		C349.3,415.8,349.3,415.8,349.3,415.8z M349.3,416c0,0,0.1-0.1,0.1-0.1c0.1,0,0.1,0,0.1,0.1c0,0,0,0,0,0
		C349.5,416,349.5,416,349.3,416z M349.1,419.5c0.1,0,0.3-0.1,0.4,0c0,0-0.2,0.1-0.2,0.1C349.3,419.6,349.2,419.6,349.1,419.5
		C349.1,419.5,349.1,419.5,349.1,419.5z M349,419.4c0-0.1,0-0.2,0-0.3c0.1,0,0.1,0,0.2,0.1c0,0,0,0,0,0
		C349.2,419.2,349.1,419.3,349,419.4z M349.1,419.4c0-0.1,0.1-0.1,0.2-0.2c0.2,0.1,0.2,0.1,0.2,0.1c0,0,0,0,0,0
		C349.4,419.3,349.3,419.4,349.1,419.4z M349.3,419.1c0,0-0.1,0-0.2-0.1c0.1,0,0.3-0.1,0.4-0.1C349.5,419,349.4,419.1,349.3,419.1z
		 M349.2,418.9c0-0.1,0.1-0.1,0.2-0.2c0.1,0,0.2,0,0.2,0.1c0,0,0,0,0,0C349.3,418.9,349.3,418.9,349.2,418.9z M349,418.8
		c0-0.1,0-0.1,0-0.2c0.1,0,0.1,0,0.2,0C349.2,418.7,349.1,418.8,349,418.8z M349.4,418.3c0-0.1,0.1-0.1,0.2-0.2c0,0,0,0,0,0
		C349.6,418.3,349.5,418.3,349.4,418.3z M349.2,417.9c0-0.1,0.1-0.2,0.2-0.2c0.1,0.1,0.1,0.1,0.1,0.1
		C349.5,417.9,349.3,417.9,349.2,417.9z M349.6,416.4C349.6,416.4,349.6,416.4,349.6,416.4c-0.1,0.1-0.1,0.1-0.2,0.1c0,0,0,0,0,0
		C349.5,416.4,349.5,416.4,349.6,416.4z M349.4,416.2C349.4,416.2,349.4,416.2,349.4,416.2c0.1,0,0.1,0,0.2-0.1c0,0,0,0,0,0
		C349.5,416.2,349.5,416.3,349.4,416.2C349.5,416.3,349.4,416.3,349.4,416.2z M349.6,416.7C349.6,416.8,349.6,416.8,349.6,416.7
		C349.6,416.8,349.6,416.8,349.6,416.7c-0.1,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1C349.6,416.7,349.6,416.7,349.6,416.7
		C349.6,416.7,349.6,416.7,349.6,416.7z M349.6,417.3C349.6,417.3,349.6,417.3,349.6,417.3c-0.1,0-0.1,0-0.1-0.1c0,0,0,0,0,0
		c0,0,0.1-0.1,0.1-0.1C349.6,417.2,349.6,417.2,349.6,417.3z M349.6,416.3C349.6,416.3,349.6,416.3,349.6,416.3
		C349.6,416.2,349.6,416.2,349.6,416.3C349.7,416.3,349.7,416.3,349.6,416.3C349.6,416.3,349.6,416.3,349.6,416.3z M349.3,416.4
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0C349.4,416.3,349.4,416.3,349.3,416.4C349.4,416.4,349.4,416.4,349.3,416.4z M349.4,416.6
		c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0C349.5,416.6,349.5,416.7,349.4,416.6C349.4,416.7,349.4,416.7,349.4,416.6
		C349.4,416.6,349.4,416.6,349.4,416.6z M349.6,416.9C349.6,416.9,349.5,416.9,349.6,416.9c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0
		C349.4,416.8,349.5,416.8,349.6,416.9z M349.5,417c0,0.1-0.1,0.1-0.1,0.1c0,0,0,0-0.1,0C349.3,417,349.5,417,349.5,417z
		 M349.6,417.3C349.6,417.3,349.6,417.3,349.6,417.3c-0.1,0.1-0.2,0.1-0.2,0.1c0,0,0,0,0,0C349.4,417.3,349.5,417.2,349.6,417.3z
		 M349.5,417.5C349.5,417.5,349.5,417.5,349.5,417.5C349.5,417.6,349.5,417.6,349.5,417.5c-0.1,0.1-0.1,0.1-0.2,0.1c0,0,0,0,0,0
		C349.4,417.5,349.4,417.5,349.5,417.5z M349.5,417.7c0-0.1,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0
		C349.6,417.8,349.6,417.8,349.5,417.7z M349.6,418.7C349.6,418.7,349.6,418.7,349.6,418.7C349.7,418.7,349.7,418.7,349.6,418.7
		C349.7,418.7,349.6,418.7,349.6,418.7C349.6,418.7,349.6,418.7,349.6,418.7C349.6,418.7,349.6,418.7,349.6,418.7z M349.3,416.7
		C349.3,416.7,349.3,416.7,349.3,416.7C349.4,416.7,349.4,416.8,349.3,416.7c0,0.1,0,0.1,0,0.1C349.3,416.8,349.3,416.8,349.3,416.7
		z M349.2,417.1c0,0,0.1,0,0.1,0.1c0,0.1-0.1,0.1-0.2,0.2C349.2,417.3,349.2,417.3,349.2,417.1z M349.2,417.6c0,0,0.1,0,0.2,0.1
		c0,0.1-0.1,0.1-0.2,0.2C349.2,417.8,349.2,417.7,349.2,417.6z M349.4,418.1c0,0.1-0.1,0.1-0.2,0.2c0,0-0.1,0-0.1,0
		c0,0-0.1,0-0.1-0.1c0,0,0,0,0,0C349.2,418.2,349.3,418.1,349.4,418.1z M349,418.4c0,0,0,0,0-0.2c0.1,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0
		c0,0,0,0,0,0C349.1,418.4,349,418.4,349,418.4z M349,419.6c0.2,0.1,0.2,0.1,0.2,0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0c-0.1,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0C348.9,419.7,349,419.6,349,419.6C349,419.6,349,419.6,349,419.6
		C349,419.6,349,419.6,349,419.6z M349.5,419.8c-0.1,0.1-0.3,0.1-0.4,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0C349.3,419.7,349.5,419.7,349.5,419.8z M349.2,420.2c-0.1,0.1-0.2,0.1-0.3,0.2v0v0l0,0c0-0.1,0-0.2,0-0.3
		C349.2,420.1,349.2,420.1,349.2,420.2C349.2,420.2,349.2,420.2,349.2,420.2z M349.2,420.1C349.2,420.1,349.2,420.1,349.2,420.1
		c-0.1,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0.1,0,0.3-0.1,0.4,0C349.5,420,349.3,420.1,349.2,420.1
		C349.3,420.1,349.3,420.1,349.2,420.1z M349.7,420.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c-0.1,0-0.2-0.1-0.2-0.1
		C349.4,420.1,349.6,420,349.7,420.1C349.7,420,349.7,420,349.7,420.1z M349.7,419.5c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0
		c-0.1,0-0.2-0.1-0.2-0.1C349.4,419.6,349.6,419.5,349.7,419.5C349.7,419.5,349.7,419.5,349.7,419.5z M349.7,419.2
		c0,0-0.2-0.1-0.2-0.1c0,0,0,0,0,0c0.1,0,0.2-0.1,0.2-0.1C349.7,419.1,349.7,419.2,349.7,419.2C349.7,419.2,349.7,419.2,349.7,419.2
		z"/>
	<path class="st14" d="M355.3,414.6c0.2,0.2,0.2,0.4,0.1,0.6c-0.2,0.3-0.2,0.6-0.2,0.8c0.2-0.4,0.3-0.5,0.5-0.3
		c0.3-0.1,0.5-0.3,0.4-0.3c-0.1,0-0.2,0-0.2,0c0.2-0.1,0.3-0.2,0.3-0.3c0,0,0,0,0,0c-0.2,0.1-0.3,0.2-0.4,0.2
		c0.1-0.1,0.2-0.2,0.3-0.3c0,0-0.1-0.1-0.1-0.1c0,0-0.1,0-0.1-0.1c0,0,0,0,0-0.1c0,0-0.1-0.1-0.1-0.2c0,0-0.1,0-0.1-0.1
		c0,0,0,0-0.1,0C355.5,414.5,355.4,414.5,355.3,414.6C355.3,414.6,355.3,414.6,355.3,414.6z"/>
	<path class="st17" d="M356.4,414.3c0,0.1-0.1,0.2-0.1,0.3c-0.1,0.1-0.1,0.1-0.2,0.2c0,0,0.1,0.1,0.1,0.1c0,0,0,0-0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.1-0.2,0.2-0.3,0.3c0.1,0,0.2,0,0.4-0.2c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.1-0.1,0.2-0.3,0.3c0,0,0.1,0.1,0.2,0c0,0.1-0.1,0.2-0.4,0.3c0,0.1,0.1,0.2,0.2,0.3c-0.1,0.1-0.2,0.3-0.3,0.4
		c-0.1-0.1-0.1-0.2-0.1-0.3c0,0,0.1,0,0.1,0c-0.1-0.1-0.2-0.2-0.2-0.4c0,0.1-0.1,0.2-0.1,0.2c0,0.1-0.1,0.2-0.1,0.2
		c0.1,0,0.1,0,0.2-0.1c0,0.1-0.1,0.2-0.2,0.3c0.1,0.2,0.2,0.3,0.3,0.5c-0.1,0-0.2,0-0.3,0c0,0.1,0.1,0.3,0.4,0.5
		c-0.1,0-0.1,0.1-0.2,0.1c0,0.1,0.2,0.2,0.3,0.3c0,0-0.1,0-0.2,0c0,0.1,0.2,0.3,0.4,0.4c-0.1,0-0.1,0-0.2,0c0,0.1,0.2,0.2,0.3,0.3
		c-0.1,0-0.2,0-0.3,0c0,0.2,0.2,0.4,0.5,0.5c0.2-0.1,0.2-0.2,0.1-0.2c-0.1,0-0.2,0-0.2,0c0.1-0.1,0.2-0.2,0.1-0.2c0,0-0.1,0-0.1-0.1
		c0.2-0.2,0.2-0.3,0.2-0.4c0,0-0.1,0-0.1-0.1c0.4-0.2,0.2-0.3,0.1-0.3c0.3-0.1,0.1-0.1,0.1-0.2c0.1,0,0.2-0.1,0.1-0.3
		c0,0,0-0.1-0.1-0.1c0.1-0.1,0.3-0.4,0.3-0.7c0.1,0.3,0.1,0.5,0.2,0.6c-0.1,0-0.1,0.1-0.1,0.1c0,0.1,0.1,0.1,0.2,0.2
		c0,0-0.1,0.1-0.1,0.1c0.1,0.1,0.1,0.2,0.2,0.2c-0.1,0-0.1,0.1-0.2,0.1c0,0.1,0.1,0.2,0.4,0.3c0.1,0,0.1-0.1,0.1-0.3
		c-0.1,0-0.2,0-0.3,0c0.2-0.3,0.3-0.6,0.3-0.8c-0.1,0-0.1,0.1-0.2,0.2c0.1-0.2,0.1-0.3,0.1-0.3c0,0-0.1,0-0.1,0
		c0.3-0.3,0.4-0.6,0.3-0.7c-0.1,0-0.2,0.1-0.2,0.1c0.1-0.1,0.1-0.2,0.2-0.3c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.2-0.2-0.3-0.3
		c0.1,0,0.2,0,0.3-0.1c-0.1-0.1-0.2-0.2-0.3-0.2c0,0,0,0,0.1,0c0,0,0,0,0,0c0.1-0.1,0.2-0.1,0.2-0.2c-0.1-0.1-0.2-0.1-0.3-0.2
		c0,0-0.1-0.1-0.1-0.1c0-0.1,0-0.2,0.1-0.2c0,0,0-0.1,0.1-0.1c-0.1-0.1-0.1-0.2-0.2-0.3c0-0.1-0.1-0.1-0.1-0.2c0,0,0.1,0,0.1,0
		c0,0-0.1-0.1-0.1-0.2c-0.1-0.1-0.1-0.2-0.2-0.3c0-0.1-0.1-0.1-0.1-0.2c0,0.1,0,0.2-0.1,0.3c0,0.2-0.1,0.3-0.2,0.4c0,0,0,0,0,0
		C356.4,414.3,356.4,414.3,356.4,414.3z"/>
	<path class="st17" d="M354.4,416.8c0,0,0.1,0,0.1,0c-0.1-0.2-0.2-0.4-0.2-0.6c0,0.2-0.1,0.4-0.2,0.6c0,0,0.1,0,0.1,0
		c0,0.2-0.1,0.3-0.4,0.5c0.1,0,0.1,0,0.2,0c0,0.1-0.1,0.3-0.2,0.4c0,0,0,0,0.1,0.1c-0.1,0-0.1,0-0.1,0c0,0,0,0-0.1,0
		c0,0.1,0.2,0.4,0.4,0.7c-0.1,0-0.2,0-0.3-0.1c0,0.2,0.2,0.3,0.4,0.5c-0.1,0.1-0.2,0.1-0.4,0.2c0.2,0.3,0.4,0.5,0.6,0.5
		c0.2-0.1,0.3-0.2,0.3-0.3c-0.1,0-0.2,0-0.3,0c0.2-0.1,0.3-0.3,0.3-0.4c-0.1,0-0.1,0-0.2,0c0.1-0.1,0.2-0.1,0.2-0.2
		c-0.1,0-0.2,0-0.3,0c0.3-0.2,0.5-0.4,0.5-0.6c-0.1,0-0.3,0.1-0.3,0c0.3-0.3,0.5-0.5,0.4-0.6c0,0-0.1,0-0.2,0c0-0.1,0.1-0.1,0.1-0.2
		C354.6,417.3,354.5,417.1,354.4,416.8z"/>
	<path class="st20" d="M350.1,419.5C350.1,419.6,350.1,419.6,350.1,419.5c0,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0-0.1,0-0.2C350.1,419.4,350.1,419.5,350.1,419.5z"/>
	<path class="st16" d="M351.6,419.6C351.6,419.6,351.6,419.6,351.6,419.6C351.7,419.6,351.7,419.6,351.6,419.6
		C351.7,419.6,351.7,419.6,351.6,419.6z"/>
	<path class="st16" d="M352.4,419.6c0.1-0.1,0.1-0.2,0.1-0.2c0,0-0.1,0-0.3,0C352.2,419.5,352.3,419.6,352.4,419.6z"/>
	<path class="st16" d="M351.1,418.7c0.1,0,0.1,0,0.1,0c-0.1-0.1-0.2-0.2-0.2-0.3c0,0,0.1,0,0.1,0c-0.1-0.2-0.2-0.3-0.3-0.5
		c-0.1,0.2-0.2,0.4-0.3,0.5c0,0,0.1,0,0.2,0c-0.1,0.2-0.1,0.3-0.2,0.4c0,0,0.1,0,0.1,0c-0.1,0.1-0.1,0.2-0.2,0.2c0,0,0.1,0,0.1,0
		c-0.1,0.1-0.1,0.2-0.2,0.2c0,0,0,0.1,0,0.1c0,0-0.1,0.1-0.1,0.1c0,0,0,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0.1,0.2
		c0,0,0,0,0,0c0,0,0-0.1,0-0.2c0.1-0.1,0.2-0.3,0.3-0.5c0.1,0.2,0.2,0.4,0.3,0.4c-0.1,0.1-0.1,0.2-0.1,0.2c0.1,0.1,0.1,0.1,0.2,0.1
		c-0.1,0-0.1,0.1-0.1,0.1c0.1,0.1,0,0.1,0.2,0.4c0.1-0.1,0.1-0.1,0.1-0.2c-0.1,0-0.1,0-0.2,0c0.2-0.2,0.2-0.3,0.3-0.4
		c-0.1,0-0.1,0-0.2,0c0.1-0.1,0.2-0.2,0.2-0.3c-0.1,0-0.1,0-0.2,0c0.1-0.2,0.2-0.4,0.3-0.7C351.2,418.8,351.1,418.8,351.1,418.7z"/>
	<path class="st16" d="M351.6,419.7C351.6,419.7,351.6,419.7,351.6,419.7C351.5,419.7,351.6,419.7,351.6,419.7
		C351.6,419.7,351.6,419.7,351.6,419.7z"/>
	<path class="st16" d="M352.3,417.7c0-0.1,0-0.1,0.1-0.1c-0.1-0.1-0.2-0.2-0.2-0.2c0-0.1,0-0.1,0.1-0.1c-0.1-0.1-0.2-0.3-0.3-0.4
		c-0.1,0.2-0.2,0.4-0.3,0.5c0,0,0.1,0.1,0.1,0.1c0,0.1-0.1,0.1-0.2,0.3c0.1,0,0.1,0.1,0.1,0.1c0,0.1-0.1,0.3-0.5,0.7
		c0.1,0,0.1,0,0.2,0c0,0,0,0.1-0.1,0.3c0.1,0.3,0.2,0.5,0.3,0.7c0.1-0.1,0.1-0.2,0.1-0.2c0,0-0.1,0-0.1-0.1c0.1-0.1,0.2-0.4,0.3-0.7
		c0.1,0.3,0.2,0.5,0.4,0.6c-0.1,0-0.1,0-0.2,0c0,0.1,0.1,0.2,0.1,0.3c0.2-0.2,0.3-0.4,0.4-0.6c-0.1,0-0.3-0.1-0.5-0.2
		c0.2-0.1,0.4-0.2,0.5-0.3c-0.2-0.1-0.3-0.2-0.3-0.2c0-0.1,0.1-0.1,0.2-0.2c0,0,0,0,0,0c0,0,0.1,0,0.1-0.1
		C352.4,417.8,352.3,417.8,352.3,417.7z"/>
	<path class="st17" d="M352.2,419.1c-0.1-0.1-0.2-0.3-0.4-0.6c-0.1,0.3-0.2,0.6-0.3,0.7c0,0,0.1,0,0.1,0.1c0,0.1,0,0.1-0.1,0.2
		c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0.1,0.1,0.1,0.2,0.2,0.2
		c-0.1,0-0.1,0.1-0.1,0.1c0,0.1,0,0.3,0.1,0.4c0,0,0.1,0.1,0.2,0.2c-0.1,0-0.1,0-0.1,0c0.1,0.2,0.3,0.3,0.4,0.2
		c0.2-0.1,0.2-0.2,0.1-0.2c0,0-0.1,0-0.1,0c0,0,0-0.1,0-0.1c0,0-0.1,0-0.2-0.1c0.3-0.3,0.4-0.5,0.5-0.6c0-0.1,0-0.1-0.1-0.1
		c0,0,0-0.1,0.1-0.1c-0.1,0-0.2-0.1-0.2-0.2c0,0,0,0-0.1,0c0,0,0,0,0.1-0.1c0-0.1-0.1-0.2-0.1-0.3
		C352.1,419.1,352.2,419.1,352.2,419.1z"/>
	<path class="st14" d="M354,416.6c-0.2,0.2-0.3,0.4-0.4,0.6c0,0,0.1,0,0.1,0.1C353.8,417.1,353.9,416.9,354,416.6z"/>
	<path class="st21" d="M349.3,420.3c0,0,0,0.1,0,0.1c0.1,0,0.2,0,0.2-0.1C349.5,420.2,349.4,420.2,349.3,420.3z"/>
	<path class="st21" d="M349.1,420.4L349.1,420.4C349.1,420.4,349.2,420.4,349.1,420.4c0.1-0.1,0.1-0.1,0.1-0.1
		C349.2,420.3,349.1,420.3,349.1,420.4C349.1,420.4,349.1,420.4,349.1,420.4z"/>
	<path class="st21" d="M349,420.1c0,0,0,0.2,0,0.3c0.1,0,0.2-0.1,0.3-0.2c0,0,0,0,0,0C349.2,420.1,349.2,420.1,349,420.1z"/>
	<path class="st20" d="M349.4,420.2c0.1,0,0.2,0.1,0.2,0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0-0.1,0-0.1
		C349.6,420,349.4,420.1,349.4,420.2z"/>
	<path class="st20" d="M349.1,420C349.1,420,349.1,420,349.1,420C349.1,420,349.1,420,349.1,420c0,0,0.1,0,0.1,0.1c0,0,0.1,0,0.1,0
		c0,0,0.2-0.1,0.2-0.1C349.4,419.9,349.2,420,349.1,420z"/>
	<path class="st20" d="M350,420.2C350,420.2,350,420.2,350,420.2c0,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0.1,0c0,0,0,0,0-0.1
		c0,0,0,0-0.1-0.1C350,420.1,350,420.1,350,420.2z"/>
	<path class="st20" d="M350,420.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2C350,420.1,350,420.1,350,420.1z"/>
	<path class="st20" d="M350.2,420.1C350.2,420.1,350.1,420.1,350.2,420.1C350.1,420.1,350.1,420.1,350.2,420.1
		C350.2,420.1,350.2,420.1,350.2,420.1z"/>
	<path class="st20" d="M350.2,419.9c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1C350.1,420,350.1,419.9,350.2,419.9
		C350.2,419.9,350.2,419.9,350.2,419.9z"/>
	<path class="st22" d="M349.6,422.7c0.5-0.1,1.1-0.4,1.4-0.1c0.5-0.1,1-0.3,1.5-0.3c0.6-0.1,1.2,0,1.8-0.3c0.5-0.2,0.9-0.4,1.3-0.1
		c0.5-0.2,1-0.3,1.6-0.3c0.1-0.2,0.2-0.4,0.2-0.6c0-0.2,0.1-0.4,0.3-0.6c0.1-0.1,0.2-0.1,0.3-0.1c0.2-0.8,0.3-1.5,0.2-2.4
		c0.2-0.1,0.3-0.2,0.4-0.3c0-0.2,0-0.4-0.1-0.6c0-0.1,0-0.2-0.1-0.3c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c-0.2,0-0.3-0.1-0.4-0.3c0,0,0.1,0,0.3-0.1c0,0,0,0,0,0c-0.2-0.2-0.3-0.4-0.3-0.5c0,0,0.1,0,0.1-0.1c-0.1-0.3-0.2-0.5-0.3-0.8
		c0,0,0,0.1-0.1,0.1c-0.1,0.1-0.1,0.2-0.2,0.4c0,0.1,0,0.1-0.1,0.2c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0.1-0.1,0.2-0.3,0.4
		c0.1,0,0.1,0,0.2,0c0,0,0,0.1,0,0.1c0,0.1-0.1,0.2-0.2,0.3c0.1,0,0.1-0.1,0.2-0.1c0.1,0.2,0,0.4-0.3,0.7c0.1,0,0.1,0,0.1,0
		c0,0,0,0.1-0.1,0.3c0.1-0.1,0.2-0.1,0.2-0.2c0,0.2-0.1,0.4-0.3,0.8c0.1,0,0.2,0,0.3,0c0,0.2-0.1,0.3-0.1,0.3
		c-0.3-0.1-0.5-0.2-0.4-0.3c0,0,0.1-0.1,0.2-0.1c-0.1-0.1-0.2-0.1-0.2-0.2c0-0.1,0.1-0.1,0.1-0.1c-0.1-0.1-0.1-0.1-0.2-0.2
		c0,0,0.1-0.1,0.1-0.1c-0.1-0.2-0.2-0.4-0.2-0.6c-0.1,0.3-0.2,0.6-0.3,0.7c0.1,0,0.1,0.1,0.1,0.1c0.1,0.2,0,0.3-0.1,0.3
		c0,0.1,0.2,0.1-0.1,0.2c0.1,0.1,0.4,0.2-0.1,0.3c0,0,0.1,0,0.1,0.1c0.1,0.1,0,0.2-0.2,0.4c0,0,0.1,0,0.1,0.1c0,0,0,0.1-0.1,0.2
		c0,0,0.1,0,0.2,0c0.1,0.1,0,0.1-0.1,0.2c-0.3-0.2-0.4-0.4-0.5-0.5c0.1,0,0.2,0,0.3,0c-0.2-0.1-0.3-0.2-0.3-0.3c0.1,0,0.1,0,0.2,0
		c-0.2-0.1-0.3-0.2-0.4-0.4c0.1,0,0.1,0,0.2,0c-0.2-0.2-0.3-0.3-0.3-0.3c0.1,0,0.2,0,0.2-0.1c-0.2-0.2-0.3-0.4-0.4-0.5
		c0.1,0,0.2,0,0.3,0c-0.1-0.2-0.2-0.3-0.3-0.5c0-0.1-0.1-0.1-0.1-0.2c0,0.3-0.2,0.5-0.4,0.7c0.1,0,0.2,0,0.2,0
		c0,0.1-0.1,0.2-0.1,0.3c0,0.1-0.1,0.1-0.1,0.2c0.1,0,0.2,0,0.2,0c0.1,0.1,0,0.3-0.4,0.6c0.1,0,0.2,0,0.3,0c0,0.2-0.2,0.4-0.5,0.6
		c0.1,0,0.2,0,0.3,0c0,0.1,0,0.1-0.2,0.2c0.1,0,0.1,0.1,0.2,0c0,0.1-0.1,0.3-0.3,0.4c0.1,0,0.2,0.1,0.3,0c0,0.1-0.1,0.2-0.3,0.3
		c-0.2-0.1-0.4-0.2-0.6-0.5c0.2,0,0.4-0.1,0.4-0.2c-0.2-0.1-0.4-0.3-0.4-0.5c0.1,0,0.2,0.1,0.3,0.1c-0.2-0.3-0.3-0.5-0.4-0.7
		c0,0,0,0,0-0.1c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0-0.1-0.1c-0.2-0.1-0.3-0.3-0.3-0.5c0.1,0,0.2,0,0.3,0c0,0-0.1,0-0.1-0.1
		c0,0-0.1,0-0.1-0.1c-0.1-0.1-0.2-0.1-0.2-0.2c0.1,0,0.1,0,0.2-0.1c-0.1-0.1-0.1-0.3-0.2-0.6c0-0.1-0.1-0.2-0.1-0.3
		c0,0.2-0.1,0.4-0.1,0.5c-0.1,0.2-0.2,0.3-0.3,0.4c0.1,0,0.1,0,0.2,0c0,0.2-0.2,0.4-0.4,0.6c0,0,0.1,0,0.3,0c0,0.1-0.2,0.2-0.4,0.4
		c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0.1,0.1,0.2,0.1,0.4,0c0,0.1-0.1,0.3-0.3,0.4c-0.1,0.1-0.3,0.2-0.5,0.3c0.2,0.1,0.4,0.2,0.5,0.2
		c-0.1,0.2-0.2,0.4-0.4,0.6c0,0,0,0-0.1,0.1c0,0,0,0,0.1,0c0.1,0,0.2,0,0.3,0c0,0,0,0.1-0.1,0.2c0,0,0,0.1-0.1,0.1
		c0.1,0,0.1,0,0.1,0.1c0,0.1-0.2,0.3-0.5,0.6c0.1,0,0.2,0,0.2,0.1c0,0-0.1,0.1,0,0.1c0,0,0.1,0,0.1,0c0.1,0,0.1,0.1-0.1,0.2
		c-0.1,0.1-0.3,0.1-0.4-0.2c0,0,0.1,0,0.1,0c-0.1-0.1-0.2-0.1-0.2-0.2c-0.1-0.1-0.1-0.3-0.1-0.4c0,0,0.1-0.1,0.1-0.1
		c-0.1,0-0.2-0.1-0.2-0.2c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1
		c-0.1-0.2-0.2-0.4-0.3-0.7c0,0,0-0.1,0-0.1c0,0.1,0,0.1,0,0.2c-0.1,0.3-0.1,0.5-0.3,0.7c0,0,0.1,0,0.2,0c0,0.1-0.1,0.2-0.2,0.3
		c0.1,0,0.1,0,0.2,0c0,0.1-0.1,0.2-0.3,0.4c0,0,0.1,0,0.2,0c0,0.1,0,0.1-0.1,0.2c-0.2-0.2-0.1-0.3-0.2-0.4c0,0,0.1,0,0.1-0.1
		c-0.1,0-0.1-0.1-0.2-0.1c0,0,0.1-0.1,0.1-0.2c-0.1-0.1-0.2-0.2-0.3-0.4c-0.1,0.2-0.2,0.4-0.3,0.5c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0
		c-0.1,0.1-0.1,0.1-0.2,0.2c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0.2-0.2,0.1-0.2,0.2c0.2,0.1,0.1,0.2-0.1,0.3
		c0.1,0,0.1,0.1,0.1,0.1c0,0,0,0.2-0.2,0.3c0.1,0,0.1,0.2,0,0.3c0,0,0,0,0,0c0,0.1-0.1,0.1-0.2,0.1c-0.3-0.2,0-0.3-0.1-0.3
		c-0.2-0.1-0.2-0.1-0.1-0.2c-0.2,0-0.2-0.2-0.1-0.2c-0.1-0.1-0.2-0.1-0.1-0.2c0,0-0.1,0-0.1-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c0,0,0,0-0.1,0.1c0.1,0.1-0.1,0.2-0.1,0.2c0,0,0.1,0.2-0.1,0.2c0.2,0.1,0.1,0.2-0.1,0.2
		c0.4,0.2,0.1,0.4-0.1,0.4c0,0,0,0-0.1,0c-0.1,0-0.1,0-0.2-0.1c0.1,0,0.1,0,0.2-0.1c-0.1-0.1-0.1-0.1-0.2-0.2c0,0,0.1,0,0.2,0
		c-0.1-0.1-0.2-0.3-0.3-0.5c0,0.2-0.1,0.3-0.1,0.5c0.1,0,0.1,0,0.1,0.1c0,0.1-0.1,0.2-0.2,0.2c0.1,0,0.2,0.2,0.1,0.2
		c0,0-0.1,0.1-0.3,0.2c0,0-0.1,0.1-0.1,0.2c0,0,0,0,0,0.1c0,0,0,0,0,0c0.1,0.2,0.2,0.5,0.3,0.6c0,0,0,0,0,0c0.1,0.1,0.2,0.2,0.2,0.3
		C348.8,422.8,349.2,422.8,349.6,422.7z"/>
	<path class="st23" d="M351.7,427.8c-0.4-0.2-0.8-0.4-1.2-0.6C350.8,427.3,351.2,427.5,351.7,427.8z"/>
	<path class="st23" d="M354.3,427C354.3,427,354.3,427,354.3,427c0.1,0,0.3-0.1,0.4-0.1C354.6,426.9,354.5,426.9,354.3,427z"/>
	<path class="st23" d="M358.9,423.4C358.9,423.5,358.9,423.5,358.9,423.4C358.8,423.5,358.8,423.4,358.9,423.4
		c-0.1,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0C358.8,423.5,358.8,423.5,358.9,423.4z"/>
	<path class="st23" d="M359.7,423.3c-0.1,0.1-0.3,0.2-0.4,0.3c-0.2,0.1-0.3,0.1-0.3-0.1c0-0.1,0.2-0.2,0.4-0.2c0.1,0,0.2,0,0.3,0
		c0.2-0.2,0.5-0.4,0.9-0.7c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0c-0.3,0.4-0.6,0.6-0.7,0.6c-0.2,0-0.3,0-0.3-0.1
		c0-0.1,0.1-0.2,0.3-0.2c0.1,0,0.2,0,0.3,0c0.1,0,0.2-0.1,0.3-0.3c0,0,0,0-0.1,0c0,0,0,0,0,0c-0.2,0.2-0.3,0.2-0.4,0.1
		c-0.1-0.1,0-0.1,0-0.2c0,0,0,0-0.1,0c-0.3,0.4-0.7,0.8-1,1.2c0,0.1,0,0.1,0,0.2c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.4,0
		c0.1-0.1,0.3-0.2,0.7-0.3c0,0,0,0.1,0,0.1c-0.1,0.1-0.4,0.2-0.9,0.5c-0.1,0.1-0.2,0.1-0.3,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1,0,0.3-0.1,0.6-0.3c0,0.1,0,0.1,0,0.1c-0.1,0.1-0.3,0.2-0.6,0.3c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1-0.1
		c0,0,0,0.1,0,0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0.9-0.7,1.7-1.4,2.3-2.2c0,0-0.1,0-0.1,0
		C360.5,422.8,360.2,423,359.7,423.3z"/>
	<path class="st23" d="M354,426.8c0.1,0,0.1,0.1,0.2,0.1c0.7-0.3,1.3-0.6,1.9-0.9c-0.1,0-0.2,0-0.4,0
		C355.1,426.3,354.5,426.6,354,426.8z"/>
	<path class="st23" d="M355.9,426.4c-0.3,0.1-0.5,0.2-0.8,0.3C355.4,426.6,355.6,426.5,355.9,426.4z"/>
	<path class="st23" d="M359,423.1c0,0.1,0,0.1,0,0.2c0.3-0.3,0.5-0.5,0.7-0.8c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0
		c0,0,0,0.1,0,0.1c0,0.2-0.1,0.4-0.2,0.4c-0.1,0-0.1-0.1-0.1-0.3c0-0.1,0-0.1,0.1-0.2c0,0,0,0-0.1,0c0,0.1,0,0.1-0.1,0.1
		C359,422.7,359,422.9,359,423.1z"/>
	<path class="st23" d="M353.1,426.4c0,0,0.1,0,0.1,0.1c0.4-0.2,0.7-0.3,1-0.5c-0.1,0-0.2,0-0.3,0
		C353.7,426.1,353.4,426.3,353.1,426.4z"/>
	<polygon class="st23" points="359.1,422.5 359.1,422.5 359.1,422.5 	"/>
	<path class="st23" d="M353.5,426.6c0.1,0,0.1,0.1,0.2,0.1c0.6-0.2,1.1-0.5,1.5-0.7c-0.1,0-0.3,0-0.4,0
		C354.4,426.2,353.9,426.4,353.5,426.6z"/>
	<path class="st23" d="M354.5,408.5c0.1,0.1,0.3,0.2,0.4,0.3c0.2,0.1,0.3,0.2,0.5,0.3c0.1,0.1,0.2,0.2,0.3,0.2c0,0,0-0.1,0-0.1
		c0.6,0.4,1.2,0.8,1.9,1.3c0.2,0.1,0.3,0.1,0.4,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.2
		c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c-0.2-0.1-0.6-0.3-0.9-0.6c-0.1-0.1-0.6-0.5-1.6-1.1c0.1,0.1,0.3,0.2,0.4,0.4
		c0.1,0.1,0.2,0.2,0.3,0.3c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0.4,0.3,0.8,0.7,1.3,1.1c0.2,0.1,0.4,0.2,0.6,0.2c0,0.1,0.1,0.1,0.1,0.2
		c0,0,0,0,0,0c0,0.1,0.1,0.1,0.2,0.2c0,0,0,0,0,0c0,0,0,0.1,0.1,0.1c-0.2,0.1-0.5-0.1-0.9-0.5c-0.3-0.3-0.6-0.6-1-0.9c0,0,0,0,0,0
		c0.1,0.1,0.2,0.2,0.3,0.3c0,0,0,0,0,0c0.4,0.3,0.8,0.6,1.1,0.9c0.1,0.1,0.2,0.1,0.4,0.3c0.2,0.2,0.2,0.3,0.2,0.4
		c-0.1,0-0.1,0-0.2-0.1c0.2,0.5,0.4,1.3,0.7,2.5c0,0.3,0,0.4-0.2,0.5c-0.2,0-0.2-0.1-0.2-0.3c0.1-0.3,0.1-0.4,0.1-0.5v0
		c-0.2-0.9-0.5-1.6-0.7-2.2c0,0,0.1,0,0.1,0c-0.1-0.1-0.1-0.2-0.2-0.3c-0.3-0.3-0.6-0.6-0.9-0.9c0,0,0.1,0.1,0.1,0.1
		c0.1,0.1,0.1,0.3,0.2,0.4c0,0,0,0,0,0.1c0,0,0-0.1,0-0.1c0.3,0.2,0.5,0.4,0.7,0.6c0,0-0.1,0-0.1,0c-0.3-0.3-0.5-0.4-0.5-0.5
		c0,0.1,0.1,0.2,0.1,0.3c-0.1,0-0.3,0-0.5,0c-0.1,0.2-0.1,0.4-0.2,0.6c0,0.2-0.1,0.3-0.1,0.5c0,0.1,0,0.1-0.1,0.2
		c0.3,0.3,0.8,1,1.4,2.1c0.1,0.1,0.2,0.2,0.4,0.3c0.2,0.2,0.3,0.3,0.2,0.4c-0.1,0.1-0.2,0-0.4-0.1c-0.1-0.1-0.2-0.3-0.3-0.4
		c-0.3-0.6-0.8-1.4-1.4-2.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0.1,0.1,0.1,0.2,0.2,0.3c0.1,0.1,0.1,0.2,0.2,0.4
		c0.1,0.1,0.1,0.2,0.2,0.3c0,0.1,0.1,0.2,0.1,0.3c0.1,0.3,0.2,0.5,0.3,0.8c0.1,0.2,0.2,0.4,0.2,0.6c0,0,0,0,0,0
		c0,0.1,0.1,0.2,0.1,0.3c0-0.1,0-0.1,0-0.2c0.2,0.3,0.4,0.6,0.5,0.9c0,0,0,0-0.1,0.1c-0.1-0.2-0.2-0.5-0.4-0.7c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0.1c0,0.1,0,0.2,0.1,0.3c0,0.2,0.1,0.4,0.1,0.6c-0.1,0-0.2,0.1-0.4,0.3c0.1,0.8,0,1.6-0.2,2.4c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0,0,0,0,0,0.1c0.1,0,0.1,0,0.2-0.1c0-0.3-0.1-0.5-0.1-0.6c0,0,0,0,0.1,0c0,0.2,0,0.4,0.1,0.6c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0c0-0.6,0-1.3-0.1-2.1c0,0,0.1-0.1,0.1-0.1c0.1,0.4,0.1,1.1,0.1,2.1c0,0,0,0,0,0.1c0.1,0,0.1,0,0.2,0
		c-0.1-0.1-0.1-0.3,0-0.7c0-0.7-0.1-1.5-0.1-2c0,0,0,0,0.1-0.1c0.1,0.6,0.2,1.4,0.1,2c0,0.1,0.1,0.2,0.1,0.3c0,0,0.1,0.3,0,0.4
		c0,0,0,0,0,0c0-0.1,0-0.3,0-0.4c0,0,0.1,0,0.1,0c0,0.1,0,0.3-0.1,0.4c0.1,0,0.3,0,0.4,0c0.1-0.1,0.5-1.4,0.9-2.8c0,0,0,0,0.1,0.1
		c-0.2,0.7-0.6,1.8-0.7,2.3c-0.1,0.2-0.1,0.3-0.2,0.4c0,0,0.1,0,0.1,0c0.1-0.3,0.3-0.8,0.5-1.2c0,0,0,0.1,0,0.1
		c-0.1,0.2-0.2,0.6-0.4,1.1c0,0,0.1,0,0.1,0c0,0,0-0.1,0-0.2c0,0,0.1-0.1,0.1-0.2c0,0.1,0,0.2,0,0.3c0,0,0.1,0,0.1,0
		c0,0,0-0.1,0-0.1c0-0.3,0-0.1,0-0.7c0,0,0.1-0.1,0.1-0.1c0,0.6,0,0.4,0,0.7c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0c0-0.1,0-0.2,0-0.3
		c0.1-0.9,0-0.9,0-1.1c0,0,0,0,0.1,0c0,0.4-0.1,0.8,0.1,1.2c0.1,0.1,0.1,0.2,0,0.3c0,0,0,0,0,0c0.3-0.6,0.4-1.1,0.5-1.6
		c0,0,0.1,0,0.1,0c-0.1,0.5-0.2,1.1-0.5,1.6c0.1,0,0.2,0,0.3,0c0,0,0.1,0,0.1,0c0.1-0.1,0.9-0.9,1.2-1.2c0,0,0,0.1,0,0.1
		c0,0.1-0.6,0.7-1.1,1.1c0.1,0,0.1,0,0.2,0c0.3-0.3,0.7-0.6,0.8-0.8c0,0.1,0,0.1,0,0.1l0,0v0c0,0,0,0,0,0c0,0.1-0.3,0.4-0.7,0.7
		c0.3,0,0.5-0.2,0.7-0.5c0.3-0.8,0.5-1.7,0.6-2.7c-0.4-0.4-0.8-0.9-1.1-1.3c-0.3-3-0.9-5.2-2-6.7c-0.7-0.2-1.2-0.3-1.5-0.3
		c-0.9-1.5-2-2.6-3.4-3.2c-0.2,0.7-0.4,1.6-0.7,2.7C354.4,408.4,354.5,408.5,354.5,408.5z M358,410.5c0-0.1,0-0.1,0-0.1
		c0.4,0.3,0.9,1.1,1.6,2.2c0.1,0.1,0.2,0.2,0.4,0.2c0.2,0.2,0.3,0.3,0.3,0.4c-0.1,0.1-0.2,0.1-0.4-0.1c-0.1-0.1-0.2-0.3-0.3-0.4
		C359.2,412,358.6,411.3,358,410.5z M359.4,415.6c0.1-0.1,0.1-0.2,0.1-0.3c0.1-0.2-0.1-1.1-0.6-2.8c0,0,0.1,0,0.1,0c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0.4,0.5,0.8,1,1,1.3c0.5,0.3,0.7,0.6,0.6,0.8c-0.2,0.1-0.4-0.1-0.7-0.7c-0.2-0.3-0.5-0.7-0.9-1.2
		c0.2,0.8,0.4,1.5,0.5,2c0.1,0.6,0.2,0.9,0.1,1c-0.1,0.2-0.2,0.3-0.3,0.3C359.3,416,359.3,415.8,359.4,415.6z M359.3,413.3
		c0-0.1,0-0.2-0.1-0.3c0.5,0.7,0.8,1.2,1,1.6c0.1,0.2,0.2,0.3,0.4,0.3c0.3,0.3,0.3,0.5,0.2,0.5c-0.2,0.1-0.3-0.1-0.5-0.6
		C360.1,414.4,359.7,413.9,359.3,413.3z M357.4,412.7c0-0.1,0-0.1,0-0.1c0.3,0.4,0.7,1,1.1,1.8c0-0.1,0-0.3-0.1-0.5
		c-0.2-0.5-0.4-1-0.8-1.6c0,0,0-0.1,0.1-0.1c0.4,0.6,0.7,1.3,1,2c0.1,0.1,0.2,0.1,0.2,0.2c0-0.2-0.1-0.7-0.6-1.9l0.1,0
		c0.3,0.6,0.4,1.2,0.7,2.2c0.1,0.2,0,0.3-0.1,0.3c-0.1,0-0.3-0.1-0.4-0.3C358.4,414.4,358.1,413.7,357.4,412.7z M358.9,415.6
		c-0.2,0-0.4-0.2-0.5-0.7c-0.4-0.7-0.8-1.3-1.1-1.8c0,0,0-0.1,0-0.1c0.4,0.5,0.8,1.1,1.1,1.8c0.1,0.1,0.2,0.2,0.3,0.3
		C358.8,415.1,359.3,415.6,358.9,415.6z M357.9,414.9L357.9,414.9c0.1,0.2,0.4,0.6,0.8,1.2c0.1,0.1,0.2,0.2,0.5,0.4
		c0.1,0,0.1,0.1,0.1,0.1c-0.1-0.5-0.2-0.9-0.4-1.4c0,0,0.1-0.1,0.1-0.1c0.2,0.5,0.3,1.1,0.4,1.9c0,0-0.1,0-0.1,0c0-0.1,0-0.1,0-0.2
		c-0.1,0.1-0.3,0-0.5-0.3C358.3,415.6,358,415.1,357.9,414.9C357.8,414.9,357.9,414.9,357.9,414.9z M358.8,416.9
		c-0.1-0.3-0.3-0.6-0.5-0.8c0,0-0.1-0.2-0.1-0.4c0.3,0.4,0.5,0.8,0.7,1.1c0.2,0.2,0.3,0.3,0.4,0.4c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0-0.1,0.1-0.2,0.1c0,0,0,0,0,0c0,0,0,0-0.1,0C358.9,417.2,358.9,417.1,358.8,416.9z M359.1,419.7c-0.1,0-0.2-0.2-0.2-0.4
		c0.1-0.3,0-0.9,0-1.9c0,0,0.1-0.1,0.1-0.1c0,0.4,0.1,1,0,1.7c0.1-0.1,0.1-0.2,0.1-0.4c0.1-0.4,0.1-0.9,0.1-1.5c0,0,0-0.1,0.1,0
		c0,0.6,0,1.2-0.1,1.8c0,0.1,0,0.2,0.1,0.2c0.1-0.2,0.2-0.8,0.4-1.8c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1c0.1-0.1,0.2-0.2,0.2-0.3
		c0.1-0.1,0.1-0.6,0.1-1.4c0,0,0,0,0.1-0.1c0,1,0,1.7-0.1,2.1c0,0,0-0.1-0.1-0.1c0,0,0,0,0,0c0,0,0-0.1-0.1-0.1
		c-0.1,0.5-0.2,1.2-0.4,2.1C359.3,419.6,359.2,419.7,359.1,419.7z M359.9,415c0.1,0,0.1,0,0.1,0c0.3,0.6,0.5,1.2,0.6,1.6l-0.1,0.1
		C360.4,416.1,360.2,415.6,359.9,415z M359.6,419.8c-0.1,0.2-0.2,0.3-0.3,0.3c-0.1-0.1-0.1-0.2,0-0.3c0.2-0.2,0.3-0.3,0.3-0.3
		c0.2-0.7,0.4-1.3,0.5-1.8c0,0,0,0,0.1,0.1C360,418.2,359.8,418.8,359.6,419.8z M360.1,417.8C360.1,417.8,360.1,417.7,360.1,417.8
		c0-0.4,0.1-0.7,0.1-1.1c0,0,0.1,0.1,0.1,0.1C360.3,417.1,360.2,417.4,360.1,417.8z M360.4,416.8c-0.1-0.2-0.2-0.5-0.3-0.7
		c0,0,0.1,0,0.1,0C360.3,416.2,360.4,416.5,360.4,416.8C360.5,416.8,360.4,416.8,360.4,416.8z M360.7,419.8c-0.1,0-0.2-0.1-0.2-0.3
		c0-0.2,0-0.3,0-0.4c0-0.6,0.1-1.3,0-2.1c0,0,0.1-0.1,0.1-0.1c0,0.4,0,1.1,0,2.1c0,0.1,0.1,0.2,0.2,0.4
		C360.8,419.6,360.8,419.7,360.7,419.8z M362.7,417.9c-0.2,0.3-0.7,1.2-1.1,1.8c-0.1,0.2-0.2,0.3-0.3,0.4c-0.2,0.1-0.3,0.2-0.4,0.1
		c0-0.1,0.1-0.2,0.3-0.3c0.1,0,0.2-0.1,0.2-0.1c0.2-0.3,0.8-1.3,1.2-1.9C362.7,417.8,362.7,417.9,362.7,417.9z M362.7,416.9
		c-0.3,0.7-0.6,1.6-0.8,2c-0.2,0.4-0.3,0.7-0.4,0.8c-0.2,0.1-0.3,0.1-0.4,0c0-0.1,0-0.2,0.2-0.3c0.1,0,0.2-0.1,0.2-0.1
		C361.6,419.2,362.1,418.1,362.7,416.9C362.6,416.8,362.6,416.8,362.7,416.9z M362.3,416.6c-0.1,0.4-0.4,1.4-0.7,2.4
		c-0.1,0.2-0.2,0.3-0.3,0.2c-0.1-0.1-0.1-0.2,0-0.3c0.2-0.2,0.3-0.3,0.3-0.3C361.9,417.9,362.1,417,362.3,416.6
		C362.3,416.5,362.3,416.5,362.3,416.6z M362,416.2L362,416.2c0,0.6-0.2,1.4-0.5,2.2c0,0.1-0.1,0.2-0.2,0.2
		c-0.1-0.1-0.2-0.2-0.1-0.4c0.1-0.3,0.1-0.9,0.2-1.9c0,0,0.1-0.1,0.1-0.1c0,0.4,0,1-0.1,1.7c0.1-0.1,0.1-0.2,0.2-0.4
		c0.1-0.4,0.2-0.9,0.2-1.4c0,0,0-0.1,0.1,0c0,0.6-0.1,1.2-0.3,1.8c0,0.1,0,0.2,0,0.2C361.5,417.9,361.7,417.2,362,416.2z
		 M361.7,414.7c0,0.3-0.1,0.6-0.1,0.8c0,0.2,0,0.4,0,0.5c0,0-0.1,0-0.1,0.1c0,0,0,0-0.1,0c-0.1,0-0.1,0.1-0.2,0.1
		c-0.1,0.1-0.2,0.1-0.3,0.2c0,0.6,0.1,1.4,0,2c0,0.1,0.1,0.2,0.1,0.3c0,0.1,0.1,0.6-0.2,0.4c-0.1-0.1-0.1-0.3,0-0.7
		c0.1-0.7,0.1-1.5,0-2c0,0,0,0,0,0c-0.1,0-0.3-0.3-0.5-0.9c-0.3-0.6-0.5-1.1-0.7-1.4c0.1,0.4,0.1,1,0.2,1.7c0,0.2,0,0.4,0,0.6
		c0,0.2-0.1,0.3-0.3,0.3c-0.1-0.1-0.1-0.3,0.1-0.5c0.1-0.1,0.1-0.2,0.1-0.3c0-0.4-0.1-1.1-0.2-2c0,0,0,0,0.1,0c0,0,0,0,0-0.1
		c0,0,0.1,0,0.1,0c0.4,0.7,0.7,1.2,0.8,1.6c0.2,0.3,0.4,0.4,0.5,0.5c0,0,0.1,0,0.1,0.1c-0.2-0.9-0.4-1.6-0.6-2.3c0,0,0,0.1,0,0.1
		c-0.1,0.1-0.3,0-0.5-0.3c-0.6-0.9-1-1.5-1.2-1.6c0,0,0.1,0,0.1,0c0.1,0.2,0.4,0.6,0.9,1.2c0.1,0.1,0.2,0.2,0.5,0.4
		c0.1,0.1,0.1,0.1,0.2,0.2c-0.2-0.5-0.3-1-0.5-1.5c0,0,0.1-0.1,0.1-0.1c0.5,1.2,0.9,2.6,1.1,4.1c-0.1-0.2,0-0.4,0.3-0.7
		C361.5,415.4,361.6,415.1,361.7,414.7C361.6,414.7,361.7,414.7,361.7,414.7z M361.4,413.8c0,0.1,0.1,0.1,0.1,0.1
		c0,0.1,0,0.5-0.1,1.2c0,0.3-0.1,0.5-0.3,0.4c-0.1,0-0.1-0.2,0-0.4c0.1-0.1,0.1-0.2,0.2-0.4C361.3,414.6,361.4,414.3,361.4,413.8z
		 M361.2,412.8C361.2,412.8,361.2,412.8,361.2,412.8c0.1,0.2,0.1,0.6,0,1.4c0,0.3-0.1,0.5-0.3,0.5c-0.1-0.1-0.1-0.3,0-0.5
		c0-0.1,0.1-0.2,0.2-0.4C361.1,413.6,361.1,413.3,361.2,412.8z M360.7,411c0.1,0.4,0.2,1,0.3,1.9c0,0.2,0.1,0.4,0,0.6
		c0,0.2-0.1,0.3-0.3,0.3c-0.1-0.1-0.1-0.3,0-0.6c0.1-0.1,0.1-0.2,0.1-0.3c0-0.4-0.1-1.1-0.3-2.1C360.6,410.9,360.6,410.9,360.7,411z
		 M359.9,409.5c0.3,0.9,0.5,1.6,0.7,2.2c0.2,0.6,0.2,0.9,0.2,1.1c-0.1,0.3-0.2,0.4-0.3,0.3c-0.1-0.1-0.1-0.2,0-0.5
		c0.1-0.1,0.1-0.2,0.1-0.3c0-0.2-0.2-1.1-0.8-2.9C359.8,409.4,359.8,409.4,359.9,409.5z M359.4,409.3c0.2,0.5,0.6,1.3,1,2.6
		c0.1,0.3,0,0.5-0.1,0.5c-0.2,0-0.2-0.1-0.2-0.3c0.1-0.3,0.1-0.5,0.1-0.5c-0.3-0.9-0.6-1.7-0.9-2.3
		C359.3,409.3,359.4,409.3,359.4,409.3z M358.4,409c0.4,0.6,0.8,1.3,1.1,2c0.1,0.1,0.2,0.1,0.2,0.2c0-0.2-0.3-0.9-0.9-2.1l0.1,0
		c0.3,0.6,0.7,1.4,1.1,2.4c0.1,0.2,0.1,0.3-0.1,0.4c-0.2,0-0.3-0.1-0.4-0.3c-0.1-0.4-0.6-1-1.3-2c0-0.1,0-0.1,0-0.1
		c0.4,0.4,0.8,1,1.2,1.8c0-0.2-0.1-0.3-0.2-0.6c-0.2-0.5-0.5-1-0.9-1.6C358.3,409.1,358.3,409.1,358.4,409z M357.6,408
		c0.2,0.3,0.4,0.7,0.7,1.2c0,0.1-0.1,0.1-0.1,0.1C358,408.7,357.7,408.3,357.6,408C357.5,408,357.6,408,357.6,408z M356.8,407.1
		c0.3,0.4,0.8,1.1,1.4,2.3c0,0.1-0.1,0.1-0.1,0.1C357.5,408.3,357,407.5,356.8,407.1C356.7,407.1,356.7,407.1,356.8,407.1z
		 M355,406.1L355,406.1c0.5,0.4,1.3,1.3,2.4,2.5c-0.3-0.5-0.9-1.3-1.8-2.3c0,0,0.1-0.1,0.1-0.1c0.7,0.8,1.5,1.8,2.2,2.8
		c0.2,0.4,0.2,0.6,0.1,0.7c-0.2,0-0.3-0.1-0.3-0.4c0-0.2,0-0.3-0.1-0.3c0,0,0-0.1,0-0.1c0,0.1,0,0.1-0.1,0.2c-0.2,0.1-0.3,0-0.4-0.3
		c-0.1-0.3-0.2-0.6-0.3-0.7C356.3,407.4,355.7,406.8,355,406.1C355,406.1,355,406.1,355,406.1z M354.7,407.3
		c0.4,0.2,0.9,0.6,1.6,1.1c0-0.1-0.1-0.2-0.2-0.3c-0.5-0.5-0.9-0.8-1.3-1.1c0,0,0-0.1,0-0.1c0.4,0.2,0.8,0.6,1.4,1.1
		c0.1,0.1,0.2,0.1,0.3,0.1c-0.4-0.5-0.9-1-1.5-1.5c0,0,0-0.1,0-0.1c0.6,0.4,1.2,1.1,2,2c0.1,0.2,0.2,0.3,0.1,0.4
		c-0.1,0.1-0.3,0-0.5-0.2C355.6,408,355,407.6,354.7,407.3C354.7,407.4,354.7,407.3,354.7,407.3z M354.6,407.7
		c0.4,0.2,1.1,0.6,1.9,1.2c0.1,0,0.2,0.1,0.3,0.1c0.3,0.1,0.4,0.2,0.4,0.4c-0.1,0.1-0.2,0.1-0.3,0.1c-0.2-0.1-0.4-0.3-0.5-0.4
		C355.9,408.6,355.3,408.2,354.6,407.7C354.6,407.7,354.6,407.7,354.6,407.7z M354.5,408c0.7,0.4,1.5,0.9,2.4,1.5
		c0.3,0.1,0.5,0.1,0.6,0.1c0,0,0.1,0,0.1,0c-0.2-0.3-0.4-0.5-0.6-0.7c0,0,0,0,0.1-0.1c0.5,0.5,0.8,0.9,1,1.3c0,0,0-0.1,0-0.1
		c0.5,0.5,0.9,1.2,1.3,1.8c0.1,0.1,0.2,0.2,0.4,0.3c0.1,0,0.5,0.5,0.2,0.5c-0.2,0-0.4-0.2-0.6-0.7c-0.4-0.7-0.9-1.3-1.3-1.8
		c-0.1,0-0.1,0-0.1,0c-0.1-0.1-0.2-0.2-0.2-0.3c0,0,0,0.1,0,0.1c-0.1,0.1-0.3,0.1-0.6-0.1c-0.1-0.1-0.2-0.1-0.4-0.3
		c-0.9-0.6-1.6-1.1-2.3-1.4C354.5,408.1,354.5,408,354.5,408z M357.4,410.1c0.2,0.1,0.4,0.1,0.6,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0
		c0,0,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0,0.1,0,0.1c-0.2-0.1-0.4-0.2-0.7-0.4c-1.1-0.8-2.1-1.4-2.9-1.7c0,0,0-0.1,0-0.1
		C355.3,408.7,356.3,409.3,357.4,410.1z"/>
	<path class="st23" d="M353.3,426c-0.2,0.1-0.3,0.2-0.5,0.3c-0.1,0-0.1-0.1-0.2-0.1c0.1-0.1,0.2-0.1,0.3-0.2c0,0,0,0,0,0
		c-0.1,0.1-0.2,0.1-0.3,0.2c-0.1-0.1-0.2-0.1-0.3-0.2c0,0,0,0,0,0c0.3,0.1,0.5,0.3,0.8,0.4c0,0-0.1,0-0.1-0.1
		c0.2-0.1,0.5-0.2,0.7-0.3C353.5,426,353.4,426,353.3,426z"/>
	<path class="st14" d="M355,415.8c-0.2,0.2-0.3,0.4-0.3,0.6C354.9,416.2,354.9,416,355,415.8z"/>
	<path class="st14" d="M347.5,417.2c0.2,0,0.3,0.1,0.5,0.3c0.2-0.7,0.2-1.3-0.1-1.6c0.2-0.1,0.3-0.3,0.4-0.4c0.2,0,0.3,0.1,0.4,0.2
		c0,0.1,0,0.2,0,0.3c0.2,0,0.3,0,0.4,0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c-0.1-0.4-0.1-0.8,0-1c-0.1,0-0.2,0-0.3-0.1c0-0.2,0-0.5,0-0.7
		c0.2,0,0.3-0.1,0.3-0.1c0.2,0.1,0.3,0.2,0.4,0.4c0.1-0.2,0.1-0.4,0-0.5c-0.2-0.2-0.2-0.4,0-0.6c0.2-0.2,0.4-0.5,0.2-0.8
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.2,0.1c0,0-0.1,0-0.1,0c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0.1
		c0,0.1-0.1,0.1-0.2,0.2c0,0-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0.1c-0.1,0.1-0.1,0.2-0.1,0.3
		c0,0.1-0.1,0.2-0.1,0.3c0,0,0,0-0.1,0c-0.1,0-0.1,0.1-0.2,0.2c0,0,0,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0.1-0.2,0.1-0.3,0.2
		c-0.1,0-0.1,0-0.1,0.1c-0.7,1.4-1,2.4-1,3.1c0.1,0,0.2,0.1,0.4,0.3C347.4,418,347.5,417.8,347.5,417.2z"/>
	<path class="st24" d="M354.7,426.8c0.1,0,0.2-0.1,0.4-0.1c0.3-0.1,0.5-0.2,0.8-0.3c0.3-0.1,0.5-0.3,0.8-0.4c-0.1,0-0.3,0-0.5,0
		c0,0-0.1,0-0.1,0c-0.6,0.4-1.3,0.7-1.9,0.9c-0.1,0-0.1-0.1-0.2-0.1c0.6-0.2,1.2-0.5,1.8-0.8c-0.2,0-0.3,0-0.5,0
		c-0.5,0.2-1,0.5-1.5,0.7c-0.1,0-0.1-0.1-0.2-0.1c0.4-0.2,0.8-0.4,1.3-0.6c-0.2,0-0.3,0-0.5,0c-0.3,0.2-0.6,0.3-1,0.5
		c0,0-0.1,0-0.1-0.1c0.3-0.1,0.6-0.3,0.9-0.4c-0.1,0-0.3,0-0.4,0c-0.2,0.1-0.4,0.2-0.7,0.3c0,0,0.1,0,0.1,0.1
		c-0.3-0.1-0.6-0.3-0.8-0.4c-0.1,0-0.3,0-0.4,0c0.7,0.4,1.6,0.8,2.5,1.2c0.1,0.1,0,0.1-0.1,0c-1.1-0.4-2-0.8-2.7-1.2
		c-0.1,0-0.3,0-0.4,0c0.9,0.5,1.9,0.9,2.9,1.3c0.1,0.1,0.1,0.1-0.1,0.1c-1.4-0.5-2.5-1-3.2-1.4c-0.2,0-0.3,0-0.5,0
		c1.2,0.6,2.3,1.1,3.4,1.5c0.1,0.1,0.1,0.1,0,0c-1.5-0.5-2.8-1-3.7-1.5c-0.1,0-0.3,0-0.4,0c0,0,0,0-0.1,0c1.4,0.7,2.7,1.3,4.1,1.6
		c0.1,0,0,0.1,0,0.1c-1.6-0.3-3.1-0.9-4.4-1.7c-0.2,0-0.4,0-0.6,0c0.3,0.2,0.6,0.3,0.9,0.4c0.3,0.1,0.5,0.2,0.8,0.3
		c0.1,0,0.2,0.1,0.4,0.1c0.4,0.2,0.8,0.3,1.3,0.4c-0.1,0-0.2,0-0.2-0.1c-0.1,0-0.2,0.1-0.3,0.1c-0.2,0-0.2,0-0.1-0.1
		c0.1,0,0.2-0.1,0.2-0.1c-0.1,0-0.2,0-0.2-0.1c-0.1,0-0.1,0-0.2,0.1c-0.1,0-0.1,0-0.1,0c0.1,0,0.1,0,0.2-0.1c-0.1,0-0.1,0-0.2-0.1
		c-0.1,0.1-0.2,0.1-0.4,0.2c0.4,0.2,0.8,0.5,1.2,0.6c0.3-0.1,0.6-0.2,0.9-0.2c-0.1,0-0.2,0-0.2-0.1c-0.2,0.1-0.4,0.1-0.6,0.2
		c-0.1,0-0.1,0,0-0.1c0.2,0,0.3-0.1,0.5-0.1c-0.1,0-0.2-0.1-0.2-0.1c-0.1,0-0.2,0.1-0.4,0.1c-0.2,0-0.2,0,0,0c0.1,0,0.2-0.1,0.3-0.1
		c0.5,0.2,1.1,0.3,1.7,0.5c0.4-0.2,0.8-0.4,1.2-0.6c-0.1-0.1-0.2-0.1-0.4-0.2c0,0,0,0,0,0C354.5,426.9,354.6,426.9,354.7,426.8z"/>
	<path class="st24" d="M352.8,426.2c0.2-0.1,0.4-0.2,0.5-0.3c-0.1,0-0.3,0-0.4,0c-0.1,0.1-0.2,0.1-0.3,0.2
		C352.7,426.2,352.7,426.2,352.8,426.2z"/>
	<path class="st23" d="M346,423C346,423,346,423,346,423c-0.1,0-0.2-0.1-0.2-0.4c0-0.1,0-0.1,0-0.1c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0.2,0.2,0.3,0.4,0.5,0.6C346,423.1,346,423,346,423z"/>
	<path class="st23" d="M343.6,420.3c-0.3-0.3-0.6-0.6-0.7-0.7v0v0l0,0c0,0,0-0.1,0-0.1c0.2,0.2,0.5,0.5,0.8,0.8c0.1,0,0.1,0,0.2,0
		c-0.5-0.5-1-1.1-1.1-1.1c0,0,0-0.1,0-0.1c0.3,0.3,1.1,1.1,1.2,1.2c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.3,0c-0.2-0.5-0.4-1.1-0.5-1.6
		c0,0,0.1,0,0.1,0c0,0.5,0.2,1,0.5,1.6c0,0,0,0,0,0c0-0.1,0-0.1,0-0.3c0.2-0.4,0.1-0.8,0.1-1.2c0.1,0,0.1,0,0.1,0c0,0.2,0,0.2,0,1.1
		c0,0.2,0,0.3,0,0.3c0,0,0,0,0.1,0c0,0,0-0.1,0-0.1c0-0.3,0.1-0.2,0-0.7c0,0,0.1,0.1,0.1,0.1c0,0.5,0,0.4,0,0.7c0,0,0,0.1,0,0.1
		c0,0,0.1,0,0.1,0c0-0.1,0-0.2,0-0.3c0,0.1,0.1,0.1,0.1,0.2c0,0.1,0,0.1,0,0.2c0,0,0.1,0,0.1,0c-0.2-0.4-0.3-0.9-0.4-1.1
		c0,0,0-0.1,0-0.1c0.2,0.4,0.4,0.8,0.5,1.2c0,0,0.1,0,0.1,0c0-0.1-0.1-0.2-0.2-0.4c-0.2-0.4-0.5-1.6-0.7-2.3c0,0,0.1-0.1,0.1-0.1
		c0.4,1.4,0.8,2.7,0.9,2.8c0.1,0,0.2,0,0.4,0c0,0,0,0,0,0c0-0.1,0-0.3-0.1-0.4c0,0,0.1,0,0.1,0c0,0.1,0,0.3,0,0.4c0,0,0,0,0,0
		c0-0.1,0-0.3,0-0.4c0.1-0.1,0.1-0.2,0.1-0.3c-0.1-0.6,0-1.4,0.1-2c0,0,0.1,0.1,0.1,0.1c-0.1,0.5-0.2,1.3-0.1,2
		c0.1,0.3,0.1,0.6,0,0.7c0.1,0,0.2,0,0.2,0c0,0,0-0.1,0-0.1c0-1,0-1.7,0.1-2.1c0,0,0,0,0.1,0.1c-0.1,0.8-0.1,1.5-0.1,2.1
		c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0-0.2,0.1-0.4,0.1-0.6c0.1,0,0.1,0,0.1,0c0,0.1-0.1,0.3-0.1,0.6c0.1,0,0.2,0,0.2,0.1c0,0,0-0.1,0-0.1
		c0,0,0,0.1,0,0.1c-0.1-0.3-0.1-0.6-0.2-0.9c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0-0.4,0-0.8,0-1.2c-0.2-0.1-0.3-0.2-0.4-0.3
		c0-0.7,0.3-1.7,1-3.1c0-0.1,0.1-0.2,0.1-0.3c0.1-0.1,0.1-0.2,0.2-0.4c0.1-0.1,0.1-0.2,0.2-0.3c0,0,0,0,0-0.1c0,0,0-0.1,0-0.2
		c0,0,0,0,0,0.1c-0.6,0.8-1.1,1.5-1.4,2.1c0,0.1-0.1,0.3-0.3,0.4c-0.2,0.2-0.3,0.2-0.4,0.1c-0.1-0.1,0-0.3,0.2-0.4
		c0.2-0.1,0.3-0.2,0.4-0.3c0.6-1.1,1.1-1.8,1.4-2.1c0-0.1,0-0.1-0.1-0.2c0-0.2-0.1-0.3-0.1-0.5c-0.1-0.2-0.1-0.4-0.2-0.6
		c-0.2,0-0.3,0-0.5,0c0-0.1,0.1-0.2,0.2-0.4c0.1-0.1,0.1-0.3,0.2-0.4c0-0.1,0.1-0.1,0.1-0.2c-0.3,0.3-0.6,0.5-1,0.9
		c-0.1,0.1-0.2,0.2-0.2,0.3c0.1,0,0.1,0,0.1,0c-0.2,0.6-0.4,1.3-0.7,2.2v0c0,0,0,0.2,0.1,0.5c0,0.2,0,0.3-0.2,0.3
		c-0.2,0-0.2-0.2-0.2-0.5c0.3-1.2,0.6-2,0.7-2.5c-0.1,0.1-0.2,0.1-0.2,0.1c-0.1-0.1,0-0.2,0.2-0.4c0.2-0.1,0.4-0.2,0.4-0.3
		c0.3-0.3,0.7-0.6,1.1-1c0,0,0,0,0,0c0.1-0.1,0.2-0.2,0.3-0.3c0,0,0,0,0.1-0.1c-0.4,0.3-0.7,0.6-1,0.9c-0.4,0.4-0.7,0.5-0.9,0.5
		c0,0,0.1,0.1,0.1,0c-0.1,0.2-0.5,0.7-1.2,1.6c-0.2,0.3-0.4,0.4-0.5,0.3c0,0,0-0.1,0-0.1c-0.2,0.7-0.4,1.4-0.6,2.3
		c0,0,0.1-0.1,0.1-0.1c0.1-0.1,0.3-0.3,0.5-0.5c0.1-0.4,0.4-0.9,0.8-1.6c0,0,0.1,0,0.1,0c0,0,0,0,0,0.1c0,0,0,0,0.1,0
		c-0.1,0.9-0.2,1.6-0.2,2c0,0.1,0.1,0.2,0.1,0.3c0.2,0.3,0.2,0.4,0.1,0.5c-0.2,0-0.3,0-0.3-0.3c0-0.2,0-0.4,0-0.6
		c0.1-0.8,0.1-1.3,0.2-1.7c-0.2,0.3-0.4,0.8-0.7,1.4c-0.2,0.6-0.4,0.8-0.5,0.9c0,0,0,0,0,0c0,0.5-0.1,1.3,0,2c0.1,0.4,0.1,0.6,0,0.7
		c-0.3,0.2-0.2-0.3-0.2-0.4c0.1-0.1,0.1-0.2,0.1-0.3c-0.1-0.6-0.1-1.4,0-2c-0.1-0.1-0.1-0.1-0.3-0.2c0,0-0.1-0.1-0.2-0.1
		c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1-0.1c-0.1-0.1-0.1-0.2,0-0.5c-0.1-0.3-0.1-0.5-0.1-0.8c0,0.4-0.1,0.7-0.1,1.1
		c-0.3,0.4-0.7,0.8-1.1,1.3c0.1,1,0.3,1.8,0.6,2.7C343.1,420.1,343.3,420.3,343.6,420.3z M344.8,416.8
		C344.7,416.8,344.7,416.8,344.8,416.8c0-0.3,0.1-0.6,0.2-0.8c0,0,0.1,0,0.1,0C345,416.3,344.9,416.5,344.8,416.8z M344.9,416.8
		c0,0,0-0.1,0.1-0.1c0,0.4,0.1,0.7,0.2,1c0,0-0.1,0.1-0.1,0.1C345,417.4,344.9,417.1,344.9,416.8z M346,420.1c-0.1,0-0.2,0-0.3-0.3
		c-0.3-1-0.4-1.6-0.5-2c0,0,0.1-0.1,0.1-0.1c0.1,0.5,0.2,1.1,0.5,1.8c0,0,0.1,0.1,0.3,0.3C346.1,420,346.1,420.1,346,420.1z
		 M346.8,416.7c-0.2,0.3-0.3,0.5-0.4,0.7c0,0-0.1-0.1-0.1-0.1c0.1-0.3,0.3-0.6,0.5-0.9C346.8,416.6,346.8,416.6,346.8,416.7z
		 M346.9,416c-0.2,0.3-0.4,0.6-0.5,0.8c-0.1,0.2-0.1,0.3-0.2,0.4c0,0,0,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.1-0.1-0.2-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0c0.1-0.1,0.2-0.2,0.4-0.4c0.2-0.3,0.4-0.7,0.7-1.1C347,415.9,346.9,416,346.9,416z M347.9,413.1
		c-0.4,0.4-0.7,1-1.1,1.8c-0.1,0.4-0.3,0.7-0.5,0.7c-0.4,0,0-0.4,0.1-0.5c0.1-0.1,0.2-0.1,0.3-0.3c0.3-0.7,0.7-1.3,1.1-1.8
		C347.9,413.1,347.9,413.1,347.9,413.1z M347.3,411.8c0,0,0,0.1,0,0.1c-0.1,0.1-0.3,0.2-0.6,0.5c0,0-0.1,0-0.1,0
		C346.9,412.2,347.1,412,347.3,411.8z M346.1,414.7c0.3-1,0.5-1.6,0.7-2.2l0.1,0c-0.5,1.1-0.6,1.6-0.6,1.9c0.1-0.1,0.1-0.1,0.2-0.2
		c0.3-0.7,0.6-1.4,1-2c0.1,0,0.1,0.1,0.1,0.1c-0.4,0.6-0.7,1.1-0.8,1.6c-0.1,0.2-0.1,0.4-0.1,0.5c0.4-0.8,0.8-1.4,1.1-1.8
		c0,0,0,0.1,0,0.1c-0.7,1-1.1,1.7-1.2,2c-0.1,0.2-0.3,0.3-0.4,0.3C346.1,415,346.1,414.8,346.1,414.7z M344.9,414.9
		c-0.2,0.5-0.4,0.7-0.5,0.6c-0.1-0.1-0.1-0.3,0.2-0.5c0.1-0.1,0.3-0.2,0.4-0.3c0.2-0.4,0.6-0.9,1-1.6c0,0.1,0,0.2-0.1,0.3
		C345.4,413.9,345.1,414.4,344.9,414.9z M345.5,415.8c-0.1-0.1,0-0.5,0.1-1c0.1-0.5,0.2-1.2,0.5-2c-0.4,0.5-0.7,0.9-0.9,1.2
		c-0.2,0.6-0.5,0.8-0.7,0.7c-0.1-0.2,0.1-0.5,0.6-0.8c0.2-0.3,0.6-0.8,1-1.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0.1,0,0.1,0,0.1,0
		c-0.4,1.7-0.6,2.6-0.6,2.8c0,0.1,0.1,0.2,0.1,0.3c0.1,0.2,0.1,0.4,0,0.5C345.7,416.2,345.6,416.1,345.5,415.8z M346.1,415.1
		C346.1,415.1,346.2,415.1,346.1,415.1c-0.1,0.6-0.2,1-0.3,1.5c0,0,0.1-0.1,0.1-0.1c0.2-0.1,0.4-0.3,0.5-0.4c0.4-0.6,0.7-1,0.8-1.2
		c0,0,0.1,0,0.1,0c-0.1,0.2-0.5,0.7-1.1,1.6c-0.2,0.3-0.4,0.4-0.5,0.3c0,0.1,0,0.1,0,0.2c0,0-0.1,0-0.1,0
		C345.8,416.2,345.9,415.6,346.1,415.1z M345.5,417.2C345.5,417.2,345.5,417.3,345.5,417.2C345.5,417.3,345.5,417.3,345.5,417.2
		c0.1,1.1,0.2,1.7,0.3,1.9c0-0.1,0-0.1,0.1-0.2c-0.1-0.6-0.1-1.2-0.1-1.8c0.1,0,0.1,0,0.1,0c0,0.6,0,1.1,0.1,1.5
		c0,0.2,0.1,0.3,0.1,0.4c-0.1-0.7,0-1.3,0-1.7c0,0,0.1,0,0.1,0.1c0,1-0.1,1.6,0,1.9c0,0.2,0,0.4-0.2,0.4c-0.1,0-0.2-0.1-0.2-0.2
		c-0.2-0.9-0.4-1.5-0.4-2.1c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0.1-0.1,0.1c-0.1-0.4-0.2-1.2-0.1-2.1c0,0,0.1,0.1,0.1,0.1
		c0,0.8,0,1.3,0.1,1.4C345.4,417,345.5,417.1,345.5,417.2z M345.1,415.1c0,0,0.1,0,0.1,0c-0.2,0.5-0.4,1.1-0.6,1.6l-0.1-0.1
		C344.6,416.2,344.8,415.7,345.1,415.1z M344.4,419.4c0.1-0.2,0.2-0.3,0.2-0.4c-0.1-1-0.1-1.7,0-2.1c0,0,0,0,0.1,0.1
		c0,0.8,0,1.5,0,2.1c0,0.1,0,0.2,0,0.4c0,0.2-0.1,0.3-0.2,0.3C344.4,419.7,344.3,419.6,344.4,419.4z M343.2,416.2
		c0.2,1,0.4,1.7,0.5,1.9c0-0.1,0-0.1,0-0.2c-0.2-0.6-0.2-1.2-0.3-1.8c0.1,0,0.1,0,0.1,0c0,0.6,0.1,1.1,0.2,1.4
		c0,0.2,0.1,0.3,0.2,0.4c-0.1-0.7-0.1-1.2-0.1-1.7c0,0,0.1,0,0.1,0.1c0,1,0.1,1.6,0.2,1.9c0,0.2,0,0.4-0.1,0.4
		c-0.1,0-0.2-0.1-0.2-0.2C343.5,417.5,343.3,416.8,343.2,416.2L343.2,416.2z M342.9,416.5c0.1,0.5,0.4,1.4,0.7,2.1
		c0,0,0.1,0.1,0.3,0.3c0.1,0.1,0.1,0.2,0,0.3c-0.1,0.1-0.2,0-0.4-0.2C343.3,418,343,417,342.9,416.5
		C342.9,416.5,342.9,416.5,342.9,416.5z M342.6,416.8c0.5,1.4,1,2.4,1.1,2.5c0.1,0.1,0.2,0.1,0.2,0.1c0.2,0.1,0.3,0.2,0.2,0.3
		c-0.1,0.1-0.2,0.1-0.4,0c-0.1-0.1-0.3-0.3-0.4-0.8C343.2,418.5,342.8,417.6,342.6,416.8C342.6,416.8,342.6,416.8,342.6,416.8z
		 M342.5,417.8c0.4,0.7,1,1.7,1.2,1.9c0.1,0.1,0.1,0.1,0.2,0.1c0.2,0.1,0.4,0.2,0.3,0.3c-0.1,0.1-0.2,0.1-0.4-0.1
		c-0.1-0.1-0.2-0.3-0.3-0.4c-0.4-0.6-1-1.5-1.1-1.8C342.5,417.9,342.5,417.8,342.5,417.8z"/>
	<path class="st23" d="M351.8,427.3c-0.1,0-0.2,0.1-0.3,0.1c-0.1,0.1-0.1,0.1,0,0c0.1,0,0.2-0.1,0.4-0.1c0.1,0,0.2,0.1,0.2,0.1
		c-0.2,0-0.3,0.1-0.5,0.1c-0.1,0,0,0.1,0,0.1c0.2,0,0.4-0.1,0.6-0.2c0.1,0,0.2,0,0.2,0.1c-0.3,0.1-0.6,0.2-0.9,0.2
		c0.3-0.1,0.6-0.2,0.9-0.2c0.3,0.1,0.6,0.2,0.9,0.2l0,0C352.9,427.6,352.4,427.5,351.8,427.3z"/>
	<path class="st23" d="M350.1,426.7c-0.3-0.1-0.5-0.2-0.8-0.3C349.6,426.5,349.9,426.6,350.1,426.7z"/>
	<path class="st23" d="M345.9,424.2c0,0,0-0.1,0-0.1c0.1,0.1,0.3,0.1,0.4,0.2c0-0.1,0-0.1,0-0.2c-0.5-0.3-0.8-0.4-0.9-0.5
		c0,0,0-0.1,0-0.1c0.3,0.2,0.6,0.3,0.7,0.3c0.1,0,0.2,0,0.2,0c0-0.1,0-0.2,0-0.2c-0.1,0.1-0.1,0.1-0.3,0c-0.2-0.1-0.3-0.2-0.4-0.3
		c-0.4-0.3-0.7-0.6-1-0.8c0,0-0.1,0-0.1,0c0.5,0.7,1.2,1.4,1.9,1.9c0-0.1,0-0.1,0-0.1C346.1,424.3,346,424.2,345.9,424.2z"/>
	<path class="st23" d="M345.8,423.4c0.1,0,0.2,0,0.3,0.1c0-0.1,0-0.1,0-0.1c-0.2-0.2-0.4-0.5-0.6-0.7c0,0,0,0-0.1,0
		c0.1,0.1,0.1,0.1,0,0.2c-0.1,0.1-0.2,0.1-0.4-0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0.2,0.2,0.3,0.2,0.3,0.3c0.1,0,0.2,0,0.3,0
		c0.2,0,0.3,0.1,0.3,0.2c0,0.1-0.1,0.1-0.3,0.1c-0.1,0-0.4-0.2-0.7-0.6c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		c0.4,0.3,0.7,0.6,0.9,0.7C345.6,423.4,345.7,423.4,345.8,423.4z"/>
	<path class="st23" d="M353.5,427.8c0.5-0.2,0.9-0.5,1.2-0.6h0C354.3,427.4,353.9,427.6,353.5,427.8L353.5,427.8z"/>
	<path class="st23" d="M353.5,427.6C353.6,427.6,353.6,427.6,353.5,427.6c-1.3-0.4-2.7-0.9-4-1.7c-0.1,0-0.2,0-0.4,0
		C350.4,426.7,351.9,427.3,353.5,427.6z"/>
	<path class="st23" d="M343.8,415.5c0.2,0.3,0.3,0.6,0.3,0.7c0.3-1.5,0.7-2.9,1.1-4.1c0,0,0.1,0.1,0.1,0.1c-0.2,0.4-0.3,0.9-0.5,1.5
		c0-0.1,0.1-0.1,0.2-0.2c0.3-0.1,0.4-0.3,0.5-0.4c0.5-0.6,0.8-1.1,0.9-1.2h0c0,0,0-0.1,0.1-0.1c0,0,0,0,0,0c0.1-0.1,0.1-0.2,0.2-0.2
		c0,0,0,0,0,0c0-0.1,0.1-0.1,0.1-0.2c0.2,0,0.4,0,0.6-0.2c0.4-0.4,0.9-0.8,1.3-1.1c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1
		c0.1-0.1,0.2-0.2,0.3-0.3c0.1-0.1,0.3-0.3,0.5-0.4c0,0,0,0,0,0c-1,0.7-1.6,1.1-1.6,1.2c-0.4,0.4-0.7,0.6-0.9,0.6
		c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0-0.1,0.1-0.1,0.1-0.2c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0-0.1,0.1-0.1,0.1-0.1
		c0.1,0,0.2,0,0.4-0.1c0.6-0.5,1.2-0.9,1.9-1.3c0,0,0,0.1,0,0.1c0.1-0.1,0.2-0.2,0.3-0.3c0.2-0.1,0.3-0.2,0.5-0.3
		c0.1-0.1,0.3-0.2,0.4-0.3c0.1,0,0.1-0.1,0.2-0.1c-0.3-1.1-0.5-2-0.7-2.7c-1.3,0.6-2.4,1.7-3.4,3.2c-0.2,0.1-0.7,0.2-1.5,0.3
		c-0.9,1.3-1.5,3.1-1.8,5.5c0,0,0.1-0.1,0.1-0.1C343.6,415.1,343.7,415.4,343.8,415.5z M345.6,412.7c-0.1,0.1-0.2,0.3-0.3,0.4
		c-0.2,0.2-0.3,0.2-0.4,0.1c-0.1-0.1,0-0.3,0.3-0.4c0.2-0.1,0.4-0.2,0.4-0.2c0.7-1.1,1.2-1.8,1.6-2.2c0,0,0,0.1,0,0.1
		C346.6,411.3,346,412,345.6,412.7z M350.8,408.4c-0.8,0.3-1.8,0.9-2.9,1.7c-0.2,0.2-0.4,0.3-0.7,0.4c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0.2,0,0.4,0,0.6-0.1c1.1-0.8,2.1-1.4,3-1.8C350.8,408.3,350.8,408.4,350.8,408.4z
		 M350.7,408.1c-0.7,0.3-1.4,0.8-2.3,1.4c-0.1,0.1-0.3,0.2-0.4,0.3c-0.3,0.2-0.5,0.2-0.6,0.1c0,0,0-0.1,0-0.1
		c-0.1,0.1-0.1,0.2-0.2,0.3c0,0,0,0-0.1,0c-0.4,0.4-0.8,1-1.3,1.8c-0.2,0.4-0.4,0.7-0.6,0.7c-0.4,0,0.1-0.5,0.2-0.5
		c0.1-0.1,0.2-0.1,0.4-0.3c0.4-0.7,0.8-1.3,1.3-1.8c0,0.1,0,0.1,0,0.1c0.2-0.4,0.5-0.8,1-1.3c0,0,0.1,0.1,0.1,0.1
		c-0.2,0.2-0.4,0.4-0.6,0.7c0,0,0.1,0,0.1,0c0.1,0,0.3,0,0.6-0.1c0.9-0.6,1.7-1.1,2.4-1.5C350.7,408,350.7,408.1,350.7,408.1z
		 M350.6,407.8c-0.7,0.4-1.3,0.8-1.8,1.2c-0.2,0.2-0.3,0.3-0.5,0.4c-0.2,0.1-0.3,0.1-0.3-0.1c0-0.1,0.1-0.3,0.4-0.4
		c0.1,0,0.3-0.1,0.3-0.1C349.6,408.3,350.2,407.9,350.6,407.8C350.6,407.7,350.6,407.7,350.6,407.8z M350.3,406.6
		c-0.6,0.5-1.1,1-1.5,1.5c0.1,0,0.2,0,0.3-0.1c0.6-0.5,1-0.9,1.4-1.1c0,0,0,0.1,0,0.1c-0.4,0.3-0.8,0.6-1.3,1.1
		c-0.1,0.1-0.2,0.2-0.2,0.3c0.7-0.5,1.2-0.9,1.6-1.1c0,0,0,0.1,0,0.1c-0.4,0.2-0.9,0.6-1.7,1.3c-0.2,0.2-0.4,0.3-0.5,0.2
		c-0.1-0.1-0.1-0.3,0.1-0.4C349,407.6,349.7,406.9,350.3,406.6C350.3,406.5,350.3,406.5,350.3,406.6z M349.5,406.3
		c-0.9,1-1.5,1.8-1.8,2.3c1.1-1.3,1.9-2.1,2.4-2.5c0,0,0,0.1,0,0.1c-0.7,0.6-1.3,1.2-1.8,1.9c-0.1,0.1-0.2,0.4-0.3,0.7
		c-0.1,0.2-0.2,0.3-0.4,0.3c-0.1,0-0.1-0.1-0.1-0.2c0,0,0,0.1,0,0.1c0,0.1-0.1,0.2-0.1,0.3c-0.1,0.3-0.2,0.4-0.3,0.4
		c-0.1-0.1-0.1-0.3,0.1-0.7C348,408,348.7,407.1,349.5,406.3C349.5,406.3,349.5,406.3,349.5,406.3z M348.4,407.1
		C348.5,407.1,348.5,407.1,348.4,407.1c-0.2,0.4-0.7,1.2-1.3,2.4c0,0,0,0-0.1-0.1C347.7,408.2,348.1,407.4,348.4,407.1z M347.7,408
		c-0.2,0.4-0.5,0.8-0.7,1.3c0,0,0,0-0.1-0.1C347.2,408.6,347.4,408.2,347.7,408C347.6,408,347.7,408,347.7,408z M346.4,409.2
		c-0.6,1.2-0.9,1.9-0.9,2.1c0.1-0.1,0.1-0.1,0.2-0.2c0.3-0.7,0.7-1.4,1.1-2c0.1,0,0.1,0.1,0.1,0.1c-0.4,0.6-0.7,1.1-0.9,1.6
		c-0.1,0.2-0.2,0.4-0.2,0.6c0.4-0.8,0.8-1.4,1.2-1.8c0,0,0,0.1,0,0.1c-0.7,1-1.2,1.7-1.3,2c-0.1,0.2-0.3,0.3-0.4,0.3
		c-0.1-0.1-0.1-0.2-0.1-0.4c0.4-1,0.7-1.9,1.1-2.4L346.4,409.2z M345.9,409.3c-0.3,0.6-0.6,1.4-0.9,2.3c0,0,0,0.2,0.1,0.5
		c0,0.2-0.1,0.4-0.2,0.3c-0.2,0-0.2-0.2-0.1-0.5c0.5-1.2,0.8-2.1,1-2.6C345.8,409.3,345.9,409.3,345.9,409.3z M345.4,409.4
		c-0.6,1.7-0.8,2.7-0.8,2.9c0,0.1,0.1,0.2,0.1,0.3c0.1,0.2,0.1,0.4,0,0.5c-0.1,0.1-0.2,0-0.3-0.3c0-0.1,0-0.5,0.2-1.1
		c0.1-0.6,0.4-1.3,0.7-2.2C345.4,409.4,345.4,409.4,345.4,409.4z M344.3,412.8c0.1-0.9,0.2-1.5,0.3-1.9c0,0,0.1-0.1,0.1-0.1
		C344.5,411.8,344.4,412.5,344.3,412.8c0.1,0.2,0.1,0.3,0.2,0.4c0.1,0.3,0.2,0.5,0,0.6c-0.2,0-0.3-0.1-0.3-0.3
		C344.2,413.3,344.2,413.1,344.3,412.8z M343.9,412.9C344,412.8,344,412.8,343.9,412.9c0.1,0.4,0.1,0.7,0.1,0.8
		c0.1,0.2,0.2,0.3,0.2,0.4c0.1,0.2,0.1,0.4,0,0.5c-0.2,0-0.2-0.1-0.3-0.5C343.9,413.4,343.9,413,343.9,412.9z M343.7,413.9
		c0,0,0-0.1,0.1-0.1c0,0.5,0.1,0.8,0.1,0.9c0.1,0.2,0.2,0.3,0.2,0.4c0.1,0.3,0.1,0.4,0,0.4c-0.2,0-0.2-0.1-0.3-0.4
		C343.7,414.4,343.6,414,343.7,413.9z"/>
	<path class="st23" d="M351.6,425.9c0.7,0.4,1.6,0.8,2.7,1.2c0.1,0,0.1,0,0.1,0c-0.9-0.3-1.8-0.7-2.5-1.2
		C351.8,425.9,351.7,425.9,351.6,425.9z"/>
	<path class="st23" d="M353.6,427.4C353.8,427.5,353.8,427.5,353.6,427.4c-1-0.4-2.1-0.9-3.3-1.5c-0.1,0-0.3,0-0.4,0
		C350.9,426.5,352.1,427,353.6,427.4z"/>
	<path class="st23" d="M354,427.3C354.2,427.3,354.2,427.3,354,427.3c-1-0.4-2-0.9-2.9-1.4c-0.1,0-0.2,0-0.3,0
		C351.6,426.3,352.6,426.8,354,427.3z"/>
	<path class="st23" d="M351,427c-0.1,0-0.1,0-0.2,0.1c-0.1,0.1,0,0.1,0.1,0c0.1,0,0.1,0,0.2-0.1c0.1,0,0.2,0,0.2,0.1
		c-0.1,0-0.2,0.1-0.2,0.1c-0.1,0.1-0.1,0.1,0.1,0.1c0.1,0,0.2-0.1,0.3-0.1c0.1,0,0.2,0.1,0.2,0.1c-0.4-0.1-0.9-0.3-1.3-0.4
		c0.1,0,0.3,0.1,0.4,0.1c-0.1,0.1-0.2,0.1-0.3,0.2c0.1-0.1,0.2-0.1,0.4-0.2C350.9,427,351,427,351,427z"/>
	<path class="st14" d="M354.8,415.6L354.8,415.6c0-0.1,0-0.3,0.1-0.6c-0.1,0-0.2,0-0.2,0c0,0.2-0.1,0.4-0.3,0.6
		C354.5,415.6,354.6,415.6,354.8,415.6z"/>
	<path class="st14" d="M351,417.6c-0.2,0-0.3,0.1-0.2,0.2c0,0.1,0.1,0.1,0.3,0c0.1-0.1,0.2-0.1,0.3,0
		C351.3,417.6,351.2,417.5,351,417.6z"/>
	<path class="st14" d="M350.7,416.5c0-0.1,0-0.1,0.1-0.2c-0.2-0.1-0.4-0.2-0.5-0.2c0,0.1-0.1,0.2-0.1,0.4c0.2,0,0.4,0.2,0.6,0.7
		C350.9,417.1,350.9,416.8,350.7,416.5z"/>
	<path class="st14" d="M351.9,416.9c0-0.3,0-0.5-0.1-0.6c-0.1,0,0-0.2,0.2-0.6c-0.1,0.1-0.2,0.1-0.3,0.1c0,0.1,0,0.3,0,0.4
		C351.7,416.5,351.8,416.7,351.9,416.9z"/>
	<path class="st14" d="M350.8,414.8c-0.1,0-0.2,0.1-0.3,0.1c0.2,0.2,0.3,0.4,0.4,0.7C350.8,415.1,350.8,414.9,350.8,414.8z"/>
	<path class="st14" d="M350,414.6c-0.1,0-0.2,0-0.3,0.2c0.3,0,0.4,0.1,0.5,0.3C350.2,414.9,350.2,414.7,350,414.6z"/>
	<path class="st24" d="M358.6,420.1c0-1,0-1.7-0.1-2.1c0,0,0,0-0.1,0.1C358.5,419,358.5,419.6,358.6,420.1
		C358.5,420.2,358.5,420.2,358.6,420.1C358.5,420.2,358.6,420.2,358.6,420.1C358.6,420.2,358.6,420.2,358.6,420.1z"/>
	<path class="st24" d="M346.8,418.1C346.8,418.1,346.8,418.1,346.8,418.1c-0.1,0.3-0.2,1-0.2,2c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0C346.8,419.6,346.8,419,346.8,418.1z"/>
	<path class="st24" d="M358.3,419.6c-0.1,0-0.1,0-0.1,0c0,0.1,0.1,0.3,0.1,0.6c0,0,0.1,0,0.1,0C358.4,420,358.3,419.8,358.3,419.6z"
		/>
	<path class="st24" d="M346.9,419.6c0,0.2,0,0.4-0.1,0.6c0,0,0.1,0,0.1,0c0-0.3,0.1-0.5,0.1-0.6C347,419.7,347,419.6,346.9,419.6z"
		/>
	<path class="st24" d="M360.2,419.2c0,0,0-0.1,0-0.1c-0.2,0.4-0.4,0.8-0.5,1.2c0,0,0.1,0,0.1,0C360,419.8,360.1,419.4,360.2,419.2z"
		/>
	<path class="st24" d="M344.9,419.2c0.1,0.2,0.2,0.6,0.4,1.1c0,0,0.1,0,0.1,0c-0.1-0.3-0.3-0.8-0.5-1.2
		C345,419.1,345,419.1,344.9,419.2z"/>
	<path class="st24" d="M360.2,420.2c0-0.3-0.1-0.2,0-0.7c0,0-0.1,0.1-0.1,0.1c0,0.5,0,0.4,0,0.7c0,0,0,0.1,0,0.1c0.1,0,0.1,0,0.2,0
		C360.3,420.2,360.3,420.2,360.2,420.2z"/>
	<path class="st24" d="M345,419.5C345.1,419.5,345,419.4,345,419.5c-0.1,0.5-0.1,0.3-0.1,0.7c0,0,0,0.1,0,0.1c0.1,0,0.1,0,0.2,0
		c0,0,0-0.1,0-0.1C345,419.9,345.1,420,345,419.5z"/>
	<polygon class="st24" points="362.3,419.6 362.3,419.6 362.3,419.6 	"/>
	<path class="st24" d="M361.6,420.3c0.3-0.3,0.6-0.6,0.7-0.7c0,0,0-0.1,0-0.1c-0.2,0.2-0.5,0.5-0.8,0.8
		C361.5,420.3,361.5,420.3,361.6,420.3C361.6,420.3,361.6,420.3,361.6,420.3z"/>
	<path class="st24" d="M342.9,419.5c0,0.1,0,0.1,0,0.1c0,0.1,0.3,0.4,0.7,0.7c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0
		C343.4,420,343,419.7,342.9,419.5z"/>
	<path class="st24" d="M360.1,419.9c0,0.1-0.1,0.1-0.1,0.2c0,0.1,0,0.1,0,0.2c0,0,0.1,0,0.1,0C360,420.1,360.1,420,360.1,419.9z"/>
	<path class="st24" d="M345.2,420.1c0,0-0.1-0.1-0.1-0.2c0,0.1,0,0.2,0,0.3c0,0,0.1,0,0.1,0C345.2,420.2,345.2,420.2,345.2,420.1z"
		/>
	<path class="st24" d="M358.1,420.2C358.1,420.3,358.1,420.3,358.1,420.2C358.1,420.3,358.1,420.3,358.1,420.2
		C358.1,420.3,358.1,420.3,358.1,420.2z"/>
	<path class="st24" d="M347.1,420.2c0,0,0,0.1,0,0.1c0,0,0,0,0.1,0C347.2,420.4,347.2,420.4,347.1,420.2
		C347.2,420.3,347.2,420.3,347.1,420.2z"/>
	<path class="st24" d="M360.7,420.3c0.2-0.5,0.4-1.1,0.5-1.6c0,0-0.1,0-0.1,0c0,0.5-0.2,1-0.5,1.6
		C360.7,420.3,360.7,420.3,360.7,420.3z"/>
	<path class="st24" d="M359.1,420.2c0-0.1,0-0.3,0.1-0.4c0,0-0.1,0-0.1,0C359,419.9,359,420.1,359.1,420.2
		C359,420.2,359,420.2,359.1,420.2C359,420.2,359.1,420.2,359.1,420.2z"/>
	<path class="st24" d="M359.6,422.5c0,0-0.1,0-0.1,0C359.6,422.6,359.6,422.6,359.6,422.5z"/>
	<path class="st24" d="M359.2,423c0.1,0,0.2-0.1,0.2-0.4c0-0.1,0-0.1,0-0.1c0,0-0.1,0-0.1,0C359.4,422.8,359.4,423,359.2,423
		c-0.1-0.1-0.1-0.3,0.1-0.5c0,0,0,0-0.1,0c0,0.1-0.1,0.1-0.1,0.2C359.1,422.9,359.1,423,359.2,423z"/>
	<path class="st24" d="M358.9,423C358.9,422.9,358.9,422.9,358.9,423c0.1,0.3,0.1,0.5-0.1,0.4c0,0,0-0.1,0-0.1c0,0,0,0.1,0,0.1
		c0,0,0,0.1,0,0.1c0,0,0,0,0.1,0c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0.1,0,0.1c0.4-0.4,0.7-0.8,1-1.2c0,0-0.1,0-0.1,0
		c-0.2,0.3-0.4,0.5-0.7,0.8c0-0.1,0-0.1,0-0.2c0-0.2,0-0.4,0.1-0.5c0-0.1,0-0.1,0.1-0.1c0,0-0.1,0-0.1,0c0,0,0,0,0,0
		C359,422.7,359,422.8,358.9,423z"/>
	<path class="st24" d="M359.4,423.4c-0.3,0-0.4,0.1-0.4,0.2c0,0.1,0.2,0.2,0.3,0.1c0.2-0.1,0.3-0.2,0.4-0.3c0.4-0.3,0.8-0.6,1-0.8
		c-0.1,0-0.1,0-0.2,0c-0.4,0.3-0.7,0.6-0.9,0.7C359.6,423.4,359.5,423.4,359.4,423.4z M359,423.6c0-0.1,0.1-0.2,0.5-0.1
		C359.3,423.6,359.1,423.7,359,423.6z"/>
	<path class="st24" d="M359.1,423.9c-0.2,0.1-0.3,0.2-0.4,0.2c0,0,0,0,0,0c0.1,0,0.2,0,0.3-0.1c0.5-0.3,0.9-0.4,0.9-0.5
		c0,0,0-0.1,0-0.1c-0.3,0.2-0.6,0.3-0.7,0.3c-0.2,0-0.3,0-0.4,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0C358.8,423.9,358.9,423.9,359.1,423.9z"
		/>
	<path class="st24" d="M359.3,424.1c-0.4,0.2-0.6,0.3-0.6,0.3c0,0,0,0.1,0,0.1c0.3-0.1,0.6-0.2,0.6-0.3
		C359.3,424.2,359.3,424.1,359.3,424.1z"/>
	<path class="st24" d="M358.7,424.7c0,0,0-0.1,0-0.1c-0.1,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		C358.6,424.7,358.7,424.7,358.7,424.7z"/>
	<path class="st24" d="M359.8,422.7c0.1,0.1,0.2,0.1,0.4-0.1c0,0,0,0,0,0c0,0-0.1,0-0.1,0C360,422.7,359.9,422.8,359.8,422.7
		c0-0.1,0-0.1,0.1-0.2c0,0,0,0-0.1,0C359.8,422.6,359.8,422.7,359.8,422.7z"/>
	<path class="st24" d="M359.7,422.9c-0.2,0-0.3,0.1-0.3,0.2c0,0.1,0.1,0.1,0.3,0.1c0.1,0,0.4-0.2,0.7-0.6c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0c-0.2,0.2-0.3,0.2-0.3,0.3C359.9,422.9,359.8,422.9,359.7,422.9z M359.5,423.1c0-0.1,0.1-0.2,0.5-0.1
		C359.7,423.2,359.5,423.2,359.5,423.1z"/>
	<path class="st25" d="M359.2,423c0.1,0,0.2-0.1,0.1-0.4c0,0,0,0,0,0C359.2,422.8,359.1,422.9,359.2,423z"/>
	<path class="st25" d="M359,422.9C358.9,422.9,358.9,422.9,359,422.9c-0.1,0.2-0.1,0.3-0.1,0.4c0,0,0,0.1,0,0.1
		C359,423.4,359,423.2,359,422.9z"/>
	<path class="st25" d="M359.5,423.1c0.1,0.1,0.2,0.1,0.5-0.1C359.6,422.9,359.4,423,359.5,423.1z"/>
	<path class="st25" d="M359,423.6c0.1,0.1,0.2,0.1,0.5-0.1C359.2,423.4,359,423.4,359,423.6z"/>
	<path class="st25" d="M358.7,423.9c0,0.1,0,0.1,0,0.2c0.1,0,0.2-0.1,0.4-0.2C358.9,423.9,358.8,423.9,358.7,423.9z"/>
	<path class="st25" d="M359.9,422.7c0.1,0.1,0.2,0,0.3-0.1c-0.1,0-0.2,0-0.3,0C359.8,422.6,359.8,422.6,359.9,422.7z"/>
	<path class="st24" d="M356.8,408.1c0.1,0.1,0.2,0.4,0.3,0.7c0.1,0.2,0.2,0.3,0.4,0.3c0.1,0,0.1-0.1,0.1-0.2c0,0,0,0.1,0,0.1
		c0,0.1,0.1,0.2,0.1,0.3c0.1,0.3,0.2,0.4,0.3,0.4c0.1-0.1,0.1-0.3-0.1-0.7c-0.7-1.1-1.4-2-2.2-2.8c0,0-0.1,0-0.1,0.1
		c0.9,1,1.5,1.8,1.8,2.3c-1.1-1.3-1.9-2.1-2.4-2.5h0c0,0,0,0.1,0,0.1C355.7,406.8,356.3,407.4,356.8,408.1z M358,409.7
		c-0.2,0.1-0.3-0.2-0.2-0.6C358,409.4,358.1,409.6,358,409.7z M357.1,408.4c0.3,0.3,0.4,0.5,0.3,0.6
		C357.2,409,357.1,408.8,357.1,408.4z"/>
	<path class="st24" d="M356.9,408.9c0.1-0.1,0.1-0.3-0.1-0.4c-0.7-0.9-1.4-1.5-2-2c0,0,0,0.1,0,0.1c0.6,0.5,1.1,1,1.5,1.5
		c-0.1,0-0.2,0-0.3-0.1c-0.6-0.5-1-0.9-1.4-1.1c0,0,0,0.1,0,0.1c0.4,0.3,0.8,0.6,1.3,1.1c0.1,0.1,0.2,0.2,0.2,0.3
		c-0.7-0.5-1.2-0.9-1.6-1.1c0,0,0,0.1,0,0.1c0.4,0.2,0.9,0.6,1.7,1.3C356.6,408.9,356.8,409,356.9,408.9z M356.9,408.8
		c-0.2,0.1-0.4,0-0.6-0.6C356.8,408.4,357,408.6,356.9,408.8z"/>
	<path class="st24" d="M356.9,409.4c0.2,0.1,0.3,0.1,0.3-0.1c0-0.1-0.1-0.3-0.4-0.4c-0.1,0-0.3-0.1-0.3-0.1c-0.9-0.6-1.5-1-1.9-1.2
		c0,0,0,0,0,0.1c0.7,0.4,1.3,0.8,1.8,1.2C356.5,409.1,356.7,409.3,356.9,409.4z M357.2,409.3c-0.1,0.1-0.3,0-0.5-0.3
		C357,409.1,357.2,409.2,357.2,409.3z"/>
	<path class="st24" d="M356.8,409.6c0.1,0.1,0.3,0.2,0.4,0.3c0.3,0.2,0.5,0.2,0.6,0.1c0,0,0-0.1,0-0.1c0.1,0.1,0.1,0.2,0.2,0.3
		c0,0,0,0,0.1,0c-0.2-0.4-0.5-0.8-1-1.3c0,0-0.1,0.1-0.1,0.1c0.2,0.2,0.4,0.4,0.6,0.7c0,0-0.1,0-0.1,0
		C357.3,409.6,357.1,409.6,356.8,409.6c-0.8-0.7-1.6-1.2-2.3-1.6c0,0,0,0.1,0,0.1C355.1,408.5,355.9,408.9,356.8,409.6z
		 M357.7,409.8c-0.1,0.2-0.3,0.1-0.6-0.2C357.5,409.6,357.7,409.7,357.7,409.8z"/>
	<path class="st24" d="M357.3,410.2c0.2,0.2,0.4,0.3,0.7,0.4c0,0,0-0.1,0-0.1c-0.2,0-0.3-0.1-0.4-0.2c0.2,0,0.3,0,0.4,0.1
		c0,0,0-0.1,0-0.1c-0.2,0-0.4,0-0.6-0.1c-1.1-0.8-2.1-1.4-3-1.8c0,0.1,0,0.1,0,0.1C355.2,408.8,356.1,409.3,357.3,410.2z"/>
	<path class="st24" d="M357.4,410.6c0.4,0.4,0.7,0.6,0.9,0.6c0,0-0.1-0.1-0.1-0.1c-0.2-0.1-0.4-0.2-0.4-0.3c0.1,0,0.2,0,0.3,0
		c0-0.1-0.1-0.1-0.1-0.1c-0.1,0-0.2,0-0.4-0.1c-0.6-0.5-1.2-0.9-1.9-1.3c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0.1,0.1c0,0,0,0,0,0
		C356.8,410.1,357.3,410.5,357.4,410.6z"/>
	<path class="st24" d="M358.2,410.9C358.2,410.9,358.2,410.9,358.2,410.9C358.2,410.9,358.2,410.9,358.2,410.9z"/>
	<path class="st24" d="M357,410.6c0.3,0.3,0.7,0.6,1,0.9c0.4,0.4,0.7,0.5,0.9,0.5c0,0,0-0.1-0.1-0.1c-0.3-0.1-0.4-0.1-0.5-0.3
		c0.1,0,0.2,0,0.3,0c0-0.1-0.1-0.1-0.1-0.2c-0.2,0-0.4,0-0.6-0.2c-0.4-0.4-0.9-0.8-1.3-1.1c0,0,0,0,0,0c0,0,0,0,0,0.1
		C356.8,410.4,356.9,410.5,357,410.6z"/>
	<path class="st24" d="M357.5,411.3c0.3,0.3,0.6,0.5,0.9,0.9c0.1,0.1,0.2,0.2,0.2,0.3c-0.1,0-0.1,0-0.1,0c0.2,0.6,0.4,1.3,0.7,2.2v0
		c0,0,0,0.2-0.1,0.5c0,0.2,0,0.3,0.2,0.3c0.2,0,0.2-0.2,0.2-0.5c-0.3-1.2-0.6-2-0.7-2.5c0.1,0.1,0.2,0.1,0.2,0.1
		c0.1-0.1,0-0.2-0.2-0.4c-0.2-0.1-0.4-0.2-0.4-0.3c-0.3-0.3-0.7-0.6-1.1-0.9c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0.1,0,0.1,0,0.1
		C357.4,411.1,357.5,411.2,357.5,411.3z M359.3,415.4c-0.2,0-0.1-0.2,0.1-0.6C359.5,415.1,359.4,415.3,359.3,415.4z M358.9,412.5
		c-0.1,0-0.2-0.1-0.2-0.3C358.9,412.3,359,412.4,358.9,412.5z"/>
	<path class="st24" d="M357.9,411.9c0.1,0.1,0.3,0.2,0.5,0.5c0,0,0.1,0,0.1,0c-0.2-0.2-0.4-0.4-0.7-0.6
		C357.8,411.8,357.8,411.8,357.9,411.9C357.8,411.9,357.9,411.9,357.9,411.9C357.9,411.9,357.9,411.9,357.9,411.9z"/>
	<path class="st24" d="M358.2,409.4c-0.7-1.2-1.1-2-1.4-2.3c0,0-0.1,0-0.1,0C357,407.5,357.5,408.3,358.2,409.4
		C358.1,409.5,358.2,409.4,358.2,409.4z"/>
	<path class="st24" d="M358.3,409.2c-0.3-0.5-0.5-0.9-0.7-1.2c0,0-0.1,0-0.1,0C357.7,408.3,358,408.7,358.3,409.2
		C358.3,409.3,358.3,409.2,358.3,409.2z"/>
	<path class="st24" d="M359.4,411.3c-0.4-0.8-0.8-1.4-1.2-1.8c0,0,0,0.1,0,0.1c0.7,1,1.2,1.7,1.3,2c0.1,0.2,0.3,0.3,0.4,0.3
		c0.1-0.1,0.1-0.2,0.1-0.4c-0.4-1-0.7-1.9-1.1-2.4l-0.1,0c0.6,1.2,0.9,1.9,0.9,2.1c-0.1-0.1-0.1-0.1-0.2-0.2c-0.3-0.7-0.7-1.4-1.1-2
		c-0.1,0-0.1,0.1-0.1,0.1c0.4,0.6,0.7,1.1,0.9,1.6C359.4,411,359.4,411.2,359.4,411.3z M359.9,411.9c-0.2,0.1-0.3-0.1-0.4-0.7
		C359.9,411.5,360,411.8,359.9,411.9z"/>
	<path class="st24" d="M361.4,417.8c0.2-0.6,0.2-1.2,0.3-1.8c-0.1,0-0.1,0-0.1,0c0,0.6-0.1,1.1-0.2,1.4c0,0.2-0.1,0.3-0.2,0.4
		c0.1-0.7,0.1-1.2,0.1-1.7c0,0-0.1,0-0.1,0.1c0,1-0.1,1.6-0.2,1.9c0,0.2,0,0.4,0.1,0.4c0.1,0,0.2-0.1,0.2-0.2
		c0.3-0.8,0.5-1.6,0.6-2.1l-0.1-0.1c-0.2,1-0.4,1.7-0.5,1.9C361.4,418,361.4,417.9,361.4,417.8z M361.2,418.5
		c-0.2-0.1-0.1-0.3,0.2-0.7C361.4,418.3,361.4,418.6,361.2,418.5z"/>
	<path class="st24" d="M359.3,419.5c0.2-0.9,0.4-1.5,0.4-2.1c0,0-0.1-0.1-0.1-0.1c-0.2,1-0.3,1.6-0.4,1.8c0-0.1,0-0.1-0.1-0.2
		c0.1-0.6,0.1-1.2,0.1-1.8c-0.1,0-0.1,0-0.1,0c0,0.6,0,1.1-0.1,1.5c0,0.2-0.1,0.3-0.1,0.4c0.1-0.7,0-1.3,0-1.7c0,0-0.1,0-0.1,0.1
		c0,1,0.1,1.6,0,1.9c0,0.2,0,0.4,0.2,0.4C359.2,419.7,359.3,419.6,359.3,419.5z M359.1,419.6c-0.2-0.1-0.1-0.3,0.1-0.7
		C359.3,419.4,359.3,419.6,359.1,419.6z"/>
	<path class="st24" d="M360.1,412.1c0,0.2,0.1,0.4,0.2,0.3c0.2,0,0.2-0.2,0.1-0.5c-0.5-1.2-0.8-2.1-1-2.6c-0.1,0-0.1,0-0.2,0
		c0.3,0.6,0.6,1.4,0.9,2.3C360.2,411.6,360.2,411.8,360.1,412.1z M360.3,412.3c-0.2,0-0.2-0.2,0-0.6
		C360.4,412.1,360.5,412.3,360.3,412.3z"/>
	<path class="st24" d="M361.3,418.9c-0.1,0.1-0.1,0.2,0,0.3c0.1,0.1,0.2,0,0.3-0.2c0.3-1,0.6-2,0.7-2.4c0,0-0.1-0.1-0.1-0.1
		c-0.1,0.5-0.4,1.4-0.7,2.1C361.6,418.6,361.5,418.7,361.3,418.9z M361.3,419.1c-0.1-0.1,0-0.2,0.3-0.4
		C361.5,419.1,361.4,419.2,361.3,419.1z"/>
	<path class="st24" d="M359.5,419.5c0,0-0.1,0.1-0.3,0.3c-0.1,0.2-0.1,0.3,0,0.3c0.1,0,0.2,0,0.3-0.3c0.3-1,0.4-1.6,0.5-2
		c0,0-0.1-0.1-0.1-0.1C359.9,418.2,359.7,418.8,359.5,419.5z M359.2,420.1c-0.1-0.1,0-0.3,0.3-0.5
		C359.5,420,359.4,420.1,359.2,420.1z"/>
	<path class="st24" d="M359.3,411.9c0.2,0.4,0.4,0.7,0.6,0.7c0.4,0-0.1-0.5-0.2-0.5C359.6,412,359.5,411.9,359.3,411.9
		c-0.3-0.8-0.7-1.4-1.2-1.9c0,0.1,0,0.1,0,0.1C358.5,410.6,358.9,411.2,359.3,411.9z M359.9,412.5c-0.1,0.1-0.3-0.1-0.4-0.5
		C359.8,412.2,360,412.4,359.9,412.5z"/>
	<path class="st24" d="M358.8,419.6c0.2,0.3,0.2,0.5,0.1,0.6c0,0,0.1,0,0.1,0c0-0.1,0-0.3,0-0.4c-0.1-0.1-0.1-0.2-0.1-0.3
		c0.1-0.6,0-1.4-0.1-2c0,0-0.1,0.1-0.1,0.1C358.7,418.1,358.8,418.9,358.8,419.6c-0.1,0.3-0.1,0.5,0,0.6c0,0,0,0,0.1,0
		C358.7,420.2,358.7,420,358.8,419.6z"/>
	<path class="st24" d="M360.6,412.3c0,0.1-0.1,0.2-0.1,0.3c-0.1,0.2-0.1,0.4,0,0.5c0.1,0.1,0.2,0,0.3-0.3c0-0.1,0-0.5-0.2-1.1
		c-0.1-0.6-0.4-1.3-0.7-2.2c-0.1,0-0.1,0-0.1,0C360.3,411.2,360.6,412.1,360.6,412.3z M360.6,412.4c0.1,0.4,0,0.6-0.1,0.6
		C360.4,413,360.4,412.8,360.6,412.4z"/>
	<path class="st24" d="M361.2,419.4c-0.2,0.1-0.3,0.2-0.2,0.3c0.1,0.1,0.2,0.1,0.4,0c0.1-0.1,0.3-0.3,0.4-0.8c0.2-0.4,0.6-1.3,0.8-2
		c0-0.1-0.1-0.1-0.1-0.1c-0.5,1.4-1,2.4-1.1,2.5C361.4,419.4,361.3,419.4,361.2,419.4z M361.1,419.7c-0.1-0.1,0.1-0.2,0.4-0.3
		C361.3,419.7,361.2,419.8,361.1,419.7z"/>
	<path class="st24" d="M359.8,419.8c0.2-0.4,0.5-1.6,0.7-2.3c0,0-0.1-0.1-0.1-0.1c-0.4,1.4-0.8,2.7-0.9,2.8c0,0,0.1,0,0.1,0
		C359.7,420.1,359.7,420,359.8,419.8z"/>
	<path class="st24" d="M359.5,412.7c0.1,0.1,0.2,0.3,0.3,0.4c0.2,0.2,0.3,0.2,0.4,0.1c0.1-0.1,0-0.3-0.3-0.4
		c-0.2-0.1-0.4-0.2-0.4-0.2c-0.7-1.1-1.2-1.8-1.6-2.2c0,0,0,0.1,0,0.1C358.6,411.3,359.2,412,359.5,412.7z M360.2,413.1
		c-0.1,0.1-0.3,0-0.5-0.4C360.1,412.9,360.3,413,360.2,413.1z"/>
	<path class="st24" d="M360.8,419.4c-0.1-0.2-0.2-0.3-0.2-0.4c0.1-1,0.1-1.7,0-2.1c0,0,0,0-0.1,0.1c0,0.8,0,1.5,0,2.1
		c0,0.1,0,0.2,0,0.4c0,0.2,0.1,0.3,0.2,0.3C360.8,419.7,360.8,419.6,360.8,419.4z M360.7,419.7c-0.1,0-0.2-0.2-0.1-0.5
		C360.8,419.5,360.8,419.7,360.7,419.7z"/>
	<path class="st24" d="M360.4,419.8c0.1,0.2,0.2,0.4,0.2,0.4c0,0,0,0,0,0c0-0.1,0-0.1,0-0.3c-0.2-0.4-0.1-0.8-0.1-1.2
		c-0.1,0-0.1,0-0.1,0c0,0.2,0,0.2,0,1.1c0,0.2,0,0.3,0,0.3c0,0,0,0,0.1,0C360.4,420.2,360.4,420.1,360.4,419.8z"/>
	<path class="st24" d="M360.7,413.2c-0.1,0.3-0.2,0.5,0,0.6c0.2,0,0.3-0.1,0.3-0.3c0-0.2,0-0.4,0-0.6c-0.1-0.9-0.2-1.5-0.3-1.9
		c0,0-0.1-0.1-0.1-0.1c0.2,0.9,0.3,1.6,0.3,2.1C360.8,413,360.8,413.1,360.7,413.2z M360.7,413.7c-0.2-0.1-0.1-0.2,0.1-0.6
		C360.9,413.6,360.9,413.8,360.7,413.7z"/>
	<path class="st24" d="M361.2,419.8c-0.2,0.1-0.4,0.2-0.3,0.3c0.1,0.1,0.2,0.1,0.4-0.1c0.1-0.1,0.2-0.3,0.3-0.4
		c0.4-0.6,1-1.5,1.1-1.8c0,0,0-0.1,0-0.1c-0.4,0.7-1,1.7-1.2,1.9C361.4,419.8,361.3,419.8,361.2,419.8z M361,420.2
		c-0.1-0.1,0.1-0.2,0.4-0.3C361.2,420.1,361.1,420.2,361,420.2z"/>
	<path class="st24" d="M360.9,414.6c0.2,0,0.2-0.1,0.3-0.5c0.1-0.7,0.1-1.2,0.1-1.3c0,0,0-0.1-0.1-0.1c0,0.5,0,0.8-0.1,0.9
		c-0.1,0.2-0.2,0.3-0.2,0.4C360.8,414.4,360.8,414.5,360.9,414.6z M361.1,413.9c0.1,0.4,0,0.6-0.1,0.6
		C360.8,414.5,360.9,414.3,361.1,413.9z"/>
	<path class="st24" d="M362.4,419.2C362.4,419.1,362.4,419.1,362.4,419.2c-0.3,0.2-1.1,1-1.2,1.1c0,0-0.1,0-0.1,0c0.1,0,0.1,0,0.2,0
		C361.7,419.8,362.3,419.2,362.4,419.2z"/>
	<path class="st24" d="M361.1,415.5c0.2,0,0.2-0.1,0.3-0.4c0.1-0.6,0.1-1,0.1-1.2c0,0,0-0.1-0.1-0.1c0,0.5-0.1,0.8-0.1,0.9
		c-0.1,0.2-0.2,0.3-0.2,0.4C361,415.3,361,415.5,361.1,415.5z M361.1,415.4c-0.1-0.1-0.1-0.3,0.2-0.6
		C361.3,415.3,361.3,415.5,361.1,415.4z"/>
	<path class="st24" d="M360.8,415.5c0.1-0.1,0.1-0.3-0.2-0.5c-0.1-0.1-0.3-0.2-0.4-0.3c-0.2-0.4-0.6-0.9-1-1.6c0,0.1,0,0.2,0.1,0.3
		c0.5,0.6,0.8,1.1,1,1.6C360.5,415.4,360.7,415.6,360.8,415.5z M360.8,415.5c-0.1,0.1-0.3-0.1-0.4-0.5
		C360.8,415.2,360.9,415.4,360.8,415.5z"/>
	<path class="st24" d="M361.2,416.2c0,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c-0.1-0.1-0.1-0.3,0.2-0.6c0,0.3,0,0.4-0.1,0.5
		c0,0,0.1,0,0.1-0.1c0.1-0.1,0.1-0.2,0-0.5c0.1-0.3,0.1-0.5,0.1-0.8c0,0-0.1-0.1-0.1-0.1c0,0.5-0.1,0.8-0.2,0.8
		C361.2,415.8,361.1,416.1,361.2,416.2z"/>
	<path class="st24" d="M360,412.2c0.2,0.4,0.3,0.9,0.5,1.5c0-0.1-0.1-0.1-0.2-0.2c-0.3-0.1-0.4-0.3-0.5-0.4
		c-0.5-0.6-0.8-1.1-0.9-1.2c0,0-0.1,0.1-0.1,0c0.1,0.2,0.5,0.7,1.2,1.6c0.2,0.3,0.4,0.4,0.5,0.3c0,0,0-0.1,0-0.1
		c0.2,0.7,0.4,1.4,0.6,2.3c0,0-0.1-0.1-0.1-0.1c-0.1-0.1-0.3-0.3-0.5-0.5c-0.1-0.4-0.4-0.9-0.8-1.6c0,0-0.1,0-0.1,0c0,0,0,0,0,0.1
		c0,0,0,0-0.1,0c0.1,0.9,0.2,1.6,0.2,2c0,0.1-0.1,0.2-0.1,0.3c-0.2,0.3-0.2,0.4-0.1,0.5c0.2,0,0.3,0,0.3-0.3c0-0.2,0-0.4,0-0.6
		c-0.1-0.8-0.1-1.3-0.2-1.7c0.2,0.3,0.4,0.8,0.7,1.4c0.2,0.6,0.4,0.8,0.5,0.9c0,0,0,0,0,0c0,0.5,0.1,1.3,0,2c-0.1,0.4-0.1,0.6,0,0.7
		c0.3,0.2,0.2-0.3,0.2-0.4c-0.1-0.1-0.1-0.2-0.1-0.3c0.1-0.6,0.1-1.4,0-2c0.1-0.1,0.1-0.1,0.3-0.2
		C360.9,414.7,360.5,413.3,360,412.2C360.1,412.1,360,412.2,360,412.2z M360.5,413.8c-0.1,0.1-0.3,0-0.5-0.4
		C360.4,413.6,360.5,413.7,360.5,413.8z M359.6,416.7c-0.1-0.1-0.1-0.3,0.2-0.6C359.8,416.6,359.8,416.7,359.6,416.7z M360.9,419.1
		c-0.1,0-0.1-0.2,0-0.5C361,418.9,361,419.1,360.9,419.1z M361,416.3c-0.1,0.1-0.3,0-0.4-0.4C360.9,416.1,361.1,416.2,361,416.3z"/>
	<path class="st24" d="M360.7,416.6c-0.1-0.4-0.3-0.9-0.6-1.6c0,0-0.1,0-0.1,0C360.2,415.6,360.4,416.1,360.7,416.6L360.7,416.6z"/>
	<path class="st24" d="M358.6,414.7c0.1,0.2,0.3,0.3,0.4,0.3c0.1-0.1,0.2-0.2,0.1-0.3c-0.3-1-0.5-1.6-0.7-2.2l-0.1,0
		c0.5,1.1,0.6,1.6,0.6,1.9c-0.1-0.1-0.1-0.1-0.2-0.2c-0.3-0.7-0.6-1.4-1-2c-0.1,0-0.1,0.1-0.1,0.1c0.4,0.6,0.7,1.1,0.8,1.6
		c0.1,0.2,0.1,0.4,0.1,0.5c-0.4-0.8-0.8-1.4-1.1-1.8c0,0,0,0.1,0,0.1C358.1,413.7,358.4,414.4,358.6,414.7z M358.9,414.9
		c-0.2,0.1-0.3-0.1-0.3-0.5C359,414.6,359.1,414.8,358.9,414.9z"/>
	<path class="st24" d="M358.8,415.1c-0.1-0.1-0.2-0.1-0.3-0.3c-0.3-0.7-0.7-1.3-1.1-1.8c0,0.1,0,0.1,0,0.1c0.4,0.4,0.7,1,1.1,1.8
		c0.1,0.4,0.3,0.7,0.5,0.7C359.3,415.6,358.8,415.1,358.8,415.1z M358.9,415.5c-0.1,0.1-0.3-0.1-0.4-0.4
		C358.9,415.3,359,415.4,358.9,415.5z"/>
	<path class="st24" d="M359.7,415.8c0.1-0.1,0-0.5-0.1-1c-0.1-0.5-0.2-1.2-0.5-2c0.4,0.5,0.7,0.9,0.9,1.2c0.2,0.6,0.5,0.8,0.7,0.7
		c0.1-0.2-0.1-0.5-0.6-0.8c-0.2-0.3-0.6-0.8-1-1.3c0,0,0,0.1,0,0.1c0,0,0,0,0,0c-0.1,0-0.1,0-0.1,0c0.4,1.7,0.6,2.6,0.6,2.8
		c0,0.1-0.1,0.2-0.1,0.3c-0.1,0.2-0.1,0.4,0,0.5C359.5,416.2,359.6,416.1,359.7,415.8z M360.6,414.6c-0.1,0.1-0.3-0.1-0.4-0.5
		C360.5,414.3,360.7,414.5,360.6,414.6z M359.6,415.5c0,0.4,0,0.6-0.2,0.6C359.3,416,359.4,415.8,359.6,415.5z"/>
	<path class="st24" d="M357.1,413.4c0,0,0,0,0,0.1c0,0,0,0,0,0c0.6,0.8,1.1,1.5,1.4,2.1c0,0.1,0.1,0.3,0.3,0.4
		c0.2,0.2,0.3,0.2,0.4,0.1c0.1-0.1,0-0.3-0.2-0.4c-0.2-0.1-0.3-0.2-0.4-0.3C357.9,414.5,357.4,413.8,357.1,413.4
		C357.1,413.4,357.1,413.4,357.1,413.4L357.1,413.4z M359.1,416.1c-0.1,0.1-0.3,0-0.4-0.4C359,415.9,359.2,416,359.1,416.1z"/>
	<path class="st24" d="M358.9,416.5c0.2,0.3,0.4,0.4,0.5,0.3c0,0.1,0,0.1,0,0.2c0,0,0.1,0,0.1,0c-0.1-0.8-0.3-1.4-0.4-1.9
		c0,0-0.1,0-0.1,0.1c0.2,0.5,0.3,1,0.4,1.4c0,0-0.1-0.1-0.1-0.1c-0.2-0.1-0.4-0.3-0.5-0.4c-0.4-0.6-0.7-1-0.8-1.2h0c0,0-0.1,0-0.1,0
		C358,415.1,358.3,415.6,358.9,416.5z M359.3,416.8c-0.1,0.1-0.3,0-0.4-0.3C359.3,416.6,359.4,416.7,359.3,416.8z"/>
	<path class="st24" d="M360.2,416C360.2,416,360.1,416,360.2,416c0,0.3,0.1,0.5,0.2,0.8c0,0,0,0,0.1,0
		C360.4,416.5,360.3,416.2,360.2,416z"/>
	<path class="st24" d="M359,417.2c-0.1,0-0.1-0.2-0.1-0.3c0.1,0.1,0.2,0.1,0.3,0.2c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.4-0.4
		c-0.2-0.3-0.4-0.7-0.7-1.1c0.1,0.2,0.1,0.4,0.1,0.4c0.2,0.3,0.4,0.6,0.5,0.8C358.9,417.1,358.9,417.2,359,417.2
		C359,417.3,359,417.3,359,417.2z"/>
	<path class="st24" d="M358.4,416.7C358.4,416.7,358.4,416.7,358.4,416.7c0.2,0.3,0.3,0.5,0.4,0.7c0,0,0.1-0.1,0.1-0.1
		c-0.1-0.3-0.3-0.6-0.5-0.9C358.4,416.5,358.4,416.6,358.4,416.7C358.4,416.7,358.4,416.7,358.4,416.7
		C358.4,416.7,358.4,416.7,358.4,416.7z"/>
	<path class="st24" d="M359.9,417c0,0.2,0,0.3-0.1,0.4c0,0,0,0.1,0.1,0.1c0.1-0.4,0.2-1.2,0.1-2.1c0,0-0.1,0.1-0.1,0.1
		c0,0.8,0,1.3-0.1,1.4c-0.1,0.1-0.1,0.2-0.2,0.3c0,0,0,0.1,0.1,0.1C359.7,417.2,359.8,417.1,359.9,417z"/>
	<path class="st24" d="M360.1,417.7C360.1,417.7,360.1,417.8,360.1,417.7c0.2-0.3,0.2-0.6,0.3-0.9c0,0,0-0.1-0.1-0.1
		C360.2,417,360.1,417.4,360.1,417.7z"/>
	<path class="st25" d="M358.8,419.6c-0.1,0.4-0.1,0.6,0.1,0.6c0,0,0,0,0,0C359,420.2,359,420,358.8,419.6z"/>
	<path class="st25" d="M360.6,419.2c-0.1,0.3,0,0.5,0.1,0.5C360.8,419.7,360.8,419.5,360.6,419.2z"/>
	<path class="st25" d="M360.4,419.8c0,0.2,0,0.4,0,0.4c0.1,0,0.1,0,0.2,0C360.6,420.2,360.5,420.1,360.4,419.8z"/>
	<path class="st25" d="M360.9,419.1c0.1,0,0.1-0.2,0-0.5C360.7,418.9,360.8,419.1,360.9,419.1z"/>
	<path class="st25" d="M359.2,420.1c0.1,0.1,0.2-0.1,0.3-0.5C359.2,419.8,359.1,420,359.2,420.1z"/>
	<path class="st25" d="M361.1,419.7c0.1,0.1,0.2,0,0.4-0.3C361.1,419.5,361,419.6,361.1,419.7z"/>
	<path class="st25" d="M361,420.2c0.1,0.1,0.2,0,0.4-0.3C361,420,360.9,420.1,361,420.2z"/>
	<path class="st25" d="M361.3,419.1c0.1,0.1,0.2-0.1,0.3-0.4C361.3,418.9,361.1,419.1,361.3,419.1z"/>
	<path class="st25" d="M361.3,416.1C361.3,416.1,361.3,416.1,361.3,416.1c0.1,0,0.1,0,0.1-0.1c0.1-0.1,0.1-0.2,0.1-0.5
		C361.2,415.9,361.2,416.1,361.3,416.1z"/>
	<path class="st25" d="M360.6,415.9c0.2,0.4,0.3,0.5,0.4,0.4C361.1,416.2,360.9,416.1,360.6,415.9z"/>
	<path class="st25" d="M360.8,415.5c0.1-0.1,0-0.3-0.4-0.5C360.6,415.4,360.7,415.6,360.8,415.5z"/>
	<path class="st25" d="M360.6,414.6c0.1-0.1,0-0.3-0.4-0.5C360.3,414.5,360.5,414.7,360.6,414.6z"/>
	<path class="st25" d="M360,413.5c0.2,0.4,0.4,0.5,0.5,0.4C360.5,413.7,360.4,413.6,360,413.5z"/>
	<path class="st25" d="M360.2,413.1c0.1-0.1-0.1-0.2-0.5-0.4C359.9,413.1,360.1,413.3,360.2,413.1z"/>
	<path class="st25" d="M359.6,416.7c0.1,0,0.2-0.2,0.2-0.6C359.5,416.5,359.5,416.7,359.6,416.7z"/>
	<path class="st25" d="M359.6,415.5c-0.3,0.3-0.3,0.5-0.2,0.6C359.6,416,359.6,415.8,359.6,415.5z"/>
	<path class="st25" d="M359.3,415.4c0.1,0,0.2-0.2,0.1-0.6C359.2,415.1,359.1,415.3,359.3,415.4z"/>
	<path class="st25" d="M358.9,414.9c0.2-0.1,0.1-0.3-0.3-0.5C358.6,414.8,358.7,415,358.9,414.9z"/>
	<path class="st25" d="M358.9,415.5c0.1-0.1,0-0.2-0.4-0.4C358.7,415.4,358.8,415.6,358.9,415.5z"/>
	<path class="st25" d="M359.1,416.1c0.1-0.1-0.1-0.2-0.4-0.4C358.8,416.1,359,416.2,359.1,416.1z"/>
	<path class="st25" d="M359.3,416.8c0.1-0.1-0.1-0.2-0.4-0.3C359.1,416.8,359.2,416.9,359.3,416.8z"/>
	<path class="st25" d="M361.1,415.4c0.1,0,0.2-0.2,0.2-0.6C361.1,415.2,361,415.4,361.1,415.4z"/>
	<path class="st25" d="M361,414.5c0.1,0,0.2-0.2,0.1-0.6C360.9,414.3,360.8,414.5,361,414.5z"/>
	<path class="st25" d="M360.7,413.7c0.1,0,0.2-0.2,0.1-0.6C360.6,413.5,360.6,413.7,360.7,413.7z"/>
	<path class="st25" d="M360.5,413c0.1,0,0.2-0.2,0.1-0.6C360.4,412.8,360.4,413,360.5,413z"/>
	<path class="st25" d="M360.3,412.3c0.1,0,0.1-0.2,0-0.6C360.2,412.1,360.2,412.3,360.3,412.3z"/>
	<path class="st25" d="M358,409.7c0.1-0.1,0-0.3-0.2-0.6C357.7,409.5,357.8,409.7,358,409.7z"/>
	<path class="st25" d="M357.4,409c0.1-0.1,0-0.3-0.3-0.6C357.1,408.8,357.2,409,357.4,409z"/>
	<path class="st25" d="M357.2,409.3c0-0.1-0.1-0.2-0.5-0.3C356.9,409.4,357.1,409.4,357.2,409.3z"/>
	<path class="st25" d="M357.7,409.8c0-0.1-0.2-0.2-0.6-0.2C357.5,409.9,357.7,410,357.7,409.8z"/>
	<path class="st25" d="M356.9,408.8c0.1-0.2-0.1-0.4-0.6-0.6C356.5,408.7,356.7,408.9,356.9,408.8z"/>
	<path class="st25" d="M359.9,411.9c0.1-0.1,0-0.4-0.4-0.7C359.6,411.8,359.7,412,359.9,411.9z"/>
	<path class="st25" d="M359.9,412.5c0.1-0.1-0.1-0.3-0.4-0.5C359.6,412.4,359.8,412.6,359.9,412.5z"/>
	<path class="st25" d="M359.2,418.9c-0.2,0.4-0.3,0.6-0.1,0.7C359.3,419.6,359.3,419.4,359.2,418.9z"/>
	<path class="st25" d="M361.2,418.5c0.2,0,0.2-0.2,0.2-0.7C361.1,418.2,361,418.4,361.2,418.5z"/>
	<path class="st25" d="M359.9,417.5C359.9,417.5,359.9,417.5,359.9,417.5c0.1-0.1,0.1-0.3,0.1-0.4c-0.1,0.1-0.2,0.2-0.2,0.3
		c0,0,0,0,0,0C359.7,417.3,359.8,417.4,359.9,417.5C359.8,417.4,359.8,417.4,359.9,417.5z"/>
	<path class="st25" d="M359,417.2C359.1,417.2,359.1,417.2,359,417.2c0.1,0,0.1-0.1,0.2-0.1c0,0,0,0,0,0c-0.1-0.1-0.2-0.2-0.3-0.2
		C359,417.1,359,417.2,359,417.2z"/>
	<path class="st25" d="M357.9,410.5C357.9,410.5,357.9,410.5,357.9,410.5c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c-0.1,0-0.3-0.1-0.4-0.1
		C357.7,410.4,357.8,410.4,357.9,410.5z"/>
	<path class="st25" d="M358.3,411.1C358.3,411.1,358.3,411.1,358.3,411.1c0-0.1-0.1-0.1-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0,0,0c-0.1,0-0.2,0-0.3,0C357.9,410.9,358.1,411,358.3,411.1z"/>
	<path class="st25" d="M358.3,411.5c0.1,0.1,0.3,0.2,0.5,0.3c0,0,0,0,0,0c-0.1-0.1-0.1-0.2-0.2-0.2c0,0,0,0,0,0
		C358.5,411.5,358.4,411.5,358.3,411.5z"/>
	<path class="st25" d="M358.9,412.5c0.1-0.1,0-0.2-0.2-0.3C358.8,412.4,358.9,412.5,358.9,412.5z"/>
	<path class="st24" d="M344,418.7c0.1,0.5,0.2,1.1,0.5,1.6c0,0,0.1,0,0.1,0c-0.3-0.6-0.4-1.1-0.5-1.6
		C344.1,418.7,344,418.7,344,418.7z"/>
	<path class="st24" d="M346.1,419.8c0,0.1,0,0.3,0.1,0.4c0,0,0.1,0,0.1,0c0-0.1,0-0.3,0-0.4C346.1,419.8,346,419.8,346.1,419.8z"/>
	<path class="st24" d="M345.7,422.5c0,0-0.1,0-0.1,0C345.6,422.6,345.6,422.6,345.7,422.5z"/>
	<path class="st24" d="M346,423C346,423,346,423,346,423C346,423,346,423,346,423C346,422.9,346,422.9,346,423
		c-0.1-0.1-0.2-0.2-0.1-0.4c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0.1,0,0.1C345.8,422.9,345.9,423,346,423z"/>
	<path class="st24" d="M346.1,423.4c-0.1,0-0.2-0.1-0.3-0.1c-0.1,0-0.2,0-0.3,0c-0.2-0.1-0.5-0.4-0.9-0.7c-0.1,0-0.1,0-0.2,0
		c0.2,0.2,0.6,0.5,1,0.8c0.1,0.1,0.3,0.2,0.4,0.3c0.1,0.1,0.2,0,0.3,0c0,0,0,0,0,0c0,0,0,0,0,0C346.1,423.5,346.1,423.5,346.1,423.4
		z M345.7,423.4c0.3,0,0.5,0,0.5,0.1C346.1,423.7,345.9,423.6,345.7,423.4z"/>
	<path class="st24" d="M345.3,423.5C345.3,423.5,345.3,423.6,345.3,423.5c0.1,0.2,0.4,0.3,0.9,0.6c0,0,0-0.1,0-0.1
		c0,0-0.1,0-0.1-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0-0.1c-0.1,0-0.1,0-0.2,0C345.9,423.8,345.7,423.7,345.3,423.5z"/>
	<path class="st24" d="M345.9,424.2c0,0,0.2,0.1,0.3,0.2c0,0,0-0.1,0-0.1c-0.1,0-0.2-0.1-0.4-0.2
		C345.9,424.1,345.9,424.2,345.9,424.2z"/>
	<path class="st24" d="M346,423.1c-0.2-0.2-0.4-0.4-0.5-0.6c0,0-0.1,0-0.1,0c0.2,0.2,0.4,0.5,0.6,0.7
		C346.1,423.2,346,423.2,346,423.1z"/>
	<path class="st24" d="M345.4,422.7c0.1-0.1,0-0.1,0-0.2c0,0,0,0-0.1,0C345.3,422.6,345.4,422.6,345.4,422.7c-0.1,0-0.2,0-0.3-0.2
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0C345.2,422.8,345.3,422.8,345.4,422.7z"/>
	<path class="st24" d="M345.5,423.2c0.2,0,0.3,0,0.3-0.1c0-0.1-0.1-0.2-0.3-0.2c-0.1,0-0.2,0-0.3,0c-0.1,0-0.2-0.1-0.3-0.3
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0C345.1,423,345.3,423.2,345.5,423.2z M345.7,423.1c-0.1,0.1-0.2,0.1-0.5-0.1
		C345.6,422.9,345.8,423,345.7,423.1z"/>
	<path class="st25" d="M346,423C346,422.9,346,422.9,346,423c0-0.1-0.1-0.2-0.1-0.4C345.8,422.8,345.8,423,346,423z"/>
	<path class="st25" d="M345.7,423.1c0-0.1-0.1-0.2-0.5-0.1C345.5,423.2,345.7,423.2,345.7,423.1z"/>
	<path class="st25" d="M345.7,423.4c0.3,0.2,0.4,0.2,0.5,0.1C346.2,423.4,346,423.4,345.7,423.4z"/>
	<path class="st25" d="M346.2,424C346.2,424,346.2,423.9,346.2,424c0-0.1-0.1-0.1-0.1-0.1C346.2,423.9,346.2,424,346.2,424z"/>
	<path class="st25" d="M345.3,422.7c0,0,0-0.1,0-0.1c-0.1,0-0.2,0-0.3,0C345.2,422.7,345.3,422.8,345.3,422.7z"/>
	<path class="st24" d="M348.3,408.4c-0.1,0.2-0.2,0.3-0.1,0.4c0.1,0.1,0.3,0,0.5-0.2c0.8-0.6,1.4-1.1,1.7-1.3c0,0,0-0.1,0-0.1
		c-0.4,0.2-0.9,0.6-1.6,1.1c0-0.1,0.1-0.2,0.2-0.3c0.5-0.5,0.9-0.8,1.3-1.1c0,0,0-0.1,0-0.1c-0.4,0.2-0.8,0.6-1.4,1.1
		c-0.1,0.1-0.2,0.1-0.3,0.1c0.4-0.5,0.9-1,1.5-1.5c0,0,0-0.1,0-0.1C349.7,406.9,349,407.6,348.3,408.4z M348.9,408.2
		c-0.2,0.5-0.4,0.7-0.6,0.6C348.2,408.6,348.4,408.4,348.9,408.2z"/>
	<path class="st24" d="M348.3,409c-0.3,0.1-0.4,0.2-0.4,0.4c0.1,0.1,0.2,0.1,0.3,0.1c0.2-0.1,0.4-0.3,0.5-0.4
		c0.5-0.4,1.1-0.8,1.8-1.2c0,0,0-0.1,0-0.1c-0.4,0.2-1.1,0.6-1.9,1.2C348.6,408.9,348.5,409,348.3,409z M348,409.3
		c0-0.1,0.1-0.2,0.5-0.3C348.3,409.4,348.1,409.4,348,409.3z"/>
	<path class="st24" d="M347.7,409.6c0,0-0.1,0-0.1,0c0.2-0.3,0.4-0.5,0.6-0.7c0,0,0,0-0.1-0.1c-0.5,0.5-0.8,0.9-1,1.3
		c0.1,0,0.1,0,0.1,0c0.1-0.1,0.2-0.2,0.2-0.3c0,0,0,0.1,0,0.1c0.1,0.1,0.3,0.1,0.6-0.1c0.1-0.1,0.2-0.1,0.4-0.3
		c0.9-0.6,1.6-1.1,2.3-1.4c0,0,0-0.1,0-0.1c-0.7,0.4-1.5,0.9-2.4,1.5C348.1,409.6,347.8,409.6,347.7,409.6z M347.5,409.8
		c0-0.1,0.2-0.2,0.6-0.2C347.7,409.9,347.5,410,347.5,409.8z"/>
	<path class="st24" d="M347.8,410.1c-0.2,0.1-0.4,0.1-0.6,0.1c0,0,0,0.1,0,0.1c0.1,0,0.3-0.1,0.4-0.1c-0.1,0.1-0.2,0.2-0.4,0.2
		c0,0,0,0.1,0,0.1c0.2-0.1,0.4-0.2,0.7-0.4c1.1-0.8,2.1-1.4,2.9-1.7c0,0,0-0.1,0-0.1C349.9,408.7,348.9,409.3,347.8,410.1z"/>
	<path class="st24" d="M347.2,409.7c0.2,0,0.3-0.1,0.3-0.4c0-0.2,0-0.3,0.1-0.3c0,0,0-0.1,0-0.1c0,0.1,0,0.1,0.1,0.2
		c0.2,0.1,0.3,0,0.4-0.3c0.1-0.3,0.2-0.6,0.3-0.7c0.5-0.7,1.1-1.3,1.8-1.9c0,0,0-0.1,0-0.1c-0.5,0.4-1.3,1.3-2.4,2.5
		c0.3-0.5,0.9-1.3,1.8-2.3c0,0-0.1-0.1-0.1-0.1c-0.7,0.8-1.5,1.8-2.2,2.8C347.1,409.4,347.1,409.7,347.2,409.7z M347.8,409
		c-0.1-0.1,0-0.3,0.3-0.6C348.1,408.8,348,409,347.8,409z M347.2,409.7c-0.1-0.1,0-0.3,0.2-0.6C347.5,409.5,347.4,409.7,347.2,409.7
		z"/>
	<path class="st24" d="M349.4,409.4C349.4,409.4,349.4,409.3,349.4,409.4c-0.6,0.3-1.3,0.8-1.9,1.2c-0.2,0.1-0.3,0.1-0.4,0.1
		c0,0-0.1,0.1-0.1,0.1c0.1,0,0.2,0,0.3,0c-0.1,0.1-0.2,0.2-0.4,0.3c0,0,0,0.1-0.1,0.1c0.2-0.1,0.6-0.3,0.9-0.6
		C347.9,410.5,348.4,410.1,349.4,409.4C349.4,409.4,349.4,409.4,349.4,409.4C349.4,409.4,349.4,409.4,349.4,409.4z"/>
	<path class="st24" d="M347,410.9C347,410.9,347,410.9,347,410.9C347,410.9,347,410.9,347,410.9z"/>
	<path class="st24" d="M348.5,410.2C348.5,410.2,348.5,410.2,348.5,410.2c-0.4,0.3-0.8,0.7-1.3,1.1c-0.2,0.1-0.4,0.2-0.6,0.2
		c0,0.1-0.1,0.1-0.1,0.2c0.1-0.1,0.3-0.1,0.3,0c-0.1,0.1-0.3,0.2-0.5,0.3c0,0,0,0.1-0.1,0.1h0c-0.1,0.2-0.4,0.6-0.9,1.2
		c-0.1,0.1-0.2,0.2-0.5,0.4c-0.1,0.1-0.1,0.1-0.2,0.2c0.2-0.5,0.3-1,0.5-1.5c0,0-0.1-0.1-0.1-0.1c-0.5,1.2-0.9,2.6-1.1,4.1
		c0.1,0.1,0.2,0.1,0.3,0.2c0,0.6-0.1,1.4,0,2c0,0.1-0.1,0.2-0.1,0.3c0,0.1-0.1,0.6,0.2,0.4c0.1-0.1,0.1-0.3,0-0.7
		c-0.1-0.7-0.1-1.5,0-2c0,0,0,0,0,0c0.1,0,0.3-0.3,0.5-0.9c0.3-0.6,0.5-1.1,0.7-1.4c-0.1,0.4-0.1,1-0.2,1.7c0,0.2,0,0.4,0,0.6
		c0,0.2,0.1,0.3,0.3,0.3c0.1-0.1,0.1-0.3-0.1-0.5c-0.1-0.1-0.1-0.2-0.1-0.3c0-0.4,0.1-1.1,0.2-2c0,0,0,0-0.1,0c0,0,0,0,0-0.1
		c0,0-0.1,0-0.1,0c-0.4,0.7-0.7,1.2-0.8,1.6c-0.2,0.3-0.4,0.4-0.5,0.5c0,0-0.1,0-0.1,0.1c0.2-0.9,0.4-1.6,0.6-2.3c0,0,0,0.1,0,0.1
		c0.1,0.1,0.3,0,0.5-0.3c0.6-0.9,1-1.5,1.2-1.6c0,0-0.1,0-0.1,0c0.2,0.1,0.5-0.1,0.9-0.5c0.3-0.3,0.7-0.6,1-0.9
		C348.3,410.4,348.4,410.3,348.5,410.2C348.5,410.2,348.5,410.2,348.5,410.2z M345.6,416.7c-0.1,0-0.2-0.2-0.2-0.6
		C345.7,416.5,345.7,416.7,345.6,416.7z M344.4,418.6c0.1,0.3,0.1,0.5,0,0.5C344.2,419.1,344.2,418.9,344.4,418.6z M344.6,415.9
		c-0.2,0.4-0.3,0.5-0.4,0.4C344.1,416.2,344.2,416.1,344.6,415.9z M344.7,413.8c-0.1-0.1,0.1-0.2,0.5-0.4
		C345,413.8,344.8,413.9,344.7,413.8z"/>
	<path class="st24" d="M347.9,410.9C347.9,410.9,347.9,410.9,347.9,410.9c-0.4,0.3-0.8,0.7-1.1,1c-0.1,0.1-0.2,0.1-0.4,0.3
		c-0.2,0.2-0.2,0.3-0.2,0.4c0.1,0,0.1,0,0.2-0.1c-0.2,0.5-0.4,1.3-0.7,2.5c0,0.3,0,0.4,0.2,0.5c0.2,0,0.2-0.1,0.2-0.3
		c-0.1-0.3-0.1-0.4-0.1-0.5v0c0.2-0.9,0.5-1.6,0.7-2.2c0,0-0.1,0-0.1,0c0.1-0.1,0.1-0.2,0.2-0.3c0.3-0.3,0.6-0.6,1-0.9
		c0.1-0.1,0.1-0.1,0.2-0.2C347.9,411,347.9,411,347.9,410.9z M345.9,415.4c-0.1,0-0.2-0.2-0.1-0.6C346,415.1,346,415.3,345.9,415.4z
		 M346.3,412.5c-0.1-0.1,0-0.2,0.2-0.3C346.4,412.4,346.3,412.5,346.3,412.5z"/>
	<path class="st24" d="M347.3,411.9c0,0,0-0.1,0-0.1c-0.3,0.2-0.5,0.4-0.7,0.6c0,0,0.1,0,0.1,0C347.1,412.1,347.3,411.9,347.3,411.9
		z"/>
	<path class="st24" d="M347.1,409.4c0.7-1.2,1.1-2,1.4-2.4c0,0-0.1,0-0.1,0C348.1,407.4,347.7,408.2,347.1,409.4
		C347,409.4,347.1,409.5,347.1,409.4z"/>
	<path class="st24" d="M347,409.3c0.3-0.5,0.5-1,0.7-1.3c0,0-0.1,0-0.1,0C347.4,408.2,347.2,408.6,347,409.3
		C346.9,409.2,346.9,409.3,347,409.3z"/>
	<path class="st24" d="M345.3,412c0.2,0,0.3-0.1,0.4-0.3c0.1-0.4,0.6-1,1.3-2c0-0.1,0-0.1,0-0.1c-0.4,0.4-0.8,1-1.2,1.8
		c0-0.2,0.1-0.3,0.2-0.6c0.2-0.5,0.5-1,0.9-1.6c0,0,0-0.1-0.1-0.1c-0.4,0.6-0.8,1.3-1.1,2c-0.1,0.1-0.2,0.1-0.2,0.2
		c0-0.2,0.3-0.9,0.9-2.1l-0.1,0c-0.3,0.6-0.7,1.4-1.1,2.4C345.1,411.8,345.1,411.9,345.3,412z M345.7,411.2
		c-0.1,0.5-0.2,0.8-0.4,0.7C345.2,411.8,345.3,411.5,345.7,411.2z"/>
	<path class="st24" d="M344,418.6c0.1-0.1,0.2-0.2,0.1-0.4c-0.1-0.3-0.1-0.9-0.2-1.9c0,0-0.1-0.1-0.1-0.1c0,0.4,0,1,0.1,1.7
		c-0.1-0.1-0.1-0.2-0.2-0.4c-0.1-0.4-0.2-0.9-0.2-1.4c0,0,0-0.1-0.1,0c0,0.6,0.1,1.2,0.3,1.8c0,0.1,0,0.2,0,0.2
		c-0.1-0.2-0.3-0.9-0.5-1.9l-0.1,0.1c0.1,0.5,0.3,1.3,0.6,2.1C343.8,418.5,343.9,418.6,344,418.6z M343.9,417.8
		c0.3,0.4,0.3,0.6,0.2,0.7C343.8,418.6,343.8,418.3,343.9,417.8z"/>
	<path class="st24" d="M345.4,417.4c0.1,0.5,0.2,1.2,0.4,2.1c0,0.1,0.1,0.2,0.2,0.2c0.1,0,0.2-0.2,0.2-0.4c-0.1-0.3,0-0.9,0-1.9
		c0,0-0.1-0.1-0.1-0.1c0,0.4-0.1,1,0,1.7c-0.1-0.1-0.1-0.2-0.1-0.4c-0.1-0.4-0.1-0.9-0.1-1.5c0,0,0-0.1-0.1,0c0,0.6,0,1.2,0.1,1.8
		c0,0.1,0,0.2-0.1,0.2C345.8,418.9,345.6,418.3,345.4,417.4C345.5,417.3,345.4,417.4,345.4,417.4z M346,418.9
		c0.2,0.4,0.3,0.6,0.1,0.7C345.9,419.6,345.9,419.4,346,418.9z"/>
	<path class="st24" d="M344.9,412.4c0.2,0,0.2-0.1,0.2-0.3c-0.1-0.3-0.1-0.5-0.1-0.5c0.3-0.9,0.6-1.7,0.9-2.3c0,0-0.1,0-0.2,0
		c-0.2,0.5-0.6,1.3-1,2.6C344.7,412.2,344.7,412.4,344.9,412.4z M344.9,411.7c0.1,0.4,0.1,0.6,0,0.6
		C344.7,412.3,344.7,412.1,344.9,411.7z"/>
	<path class="st24" d="M343.9,419.2c0.1-0.1,0.1-0.2,0-0.3c-0.2-0.2-0.3-0.3-0.3-0.3c-0.3-0.7-0.5-1.6-0.7-2.1c0,0,0,0.1-0.1,0.1
		c0.1,0.4,0.4,1.4,0.7,2.4C343.7,419.2,343.8,419.2,343.9,419.2z M343.9,419.1c-0.1,0.1-0.2-0.1-0.3-0.4
		C343.9,418.9,344,419.1,343.9,419.1z"/>
	<path class="st24" d="M345.7,419.5c-0.2-0.7-0.4-1.3-0.5-1.8c0,0,0,0-0.1,0.1c0.1,0.4,0.3,1,0.5,2c0.1,0.2,0.2,0.3,0.3,0.3
		c0.1-0.1,0.1-0.2,0-0.3C345.8,419.6,345.7,419.5,345.7,419.5z M346,420.1c-0.1,0.1-0.2-0.1-0.3-0.5C346,419.8,346.1,420,346,420.1z
		"/>
	<path class="st24" d="M347.1,410c-0.5,0.5-0.9,1.2-1.3,1.8c-0.1,0.1-0.2,0.2-0.4,0.3c-0.1,0-0.5,0.5-0.2,0.5c0.2,0,0.4-0.2,0.6-0.7
		c0.4-0.7,0.9-1.3,1.3-1.8C347.1,410.1,347.1,410.1,347.1,410z M345.3,412.5c-0.1-0.1,0.1-0.3,0.4-0.5
		C345.6,412.4,345.4,412.6,345.3,412.5z"/>
	<path class="st24" d="M346.4,419.6c0-0.7,0.1-1.5,0.1-2c0,0,0,0-0.1-0.1C346.4,418.1,346.3,418.9,346.4,419.6
		c-0.1,0.1-0.1,0.2-0.2,0.3c0,0-0.1,0.3,0,0.4c0.1,0,0.1,0,0.2,0C346.5,420.1,346.5,419.9,346.4,419.6z M346.3,420.2
		c-0.1,0-0.1-0.2,0.1-0.6C346.5,420,346.5,420.2,346.3,420.2z"/>
	<path class="st24" d="M344.4,412.8c0.1,0.3,0.2,0.4,0.3,0.3c0.1-0.1,0.1-0.2,0-0.5c-0.1-0.1-0.1-0.2-0.1-0.3c0-0.2,0.2-1.1,0.8-2.9
		c0,0-0.1,0-0.1,0c-0.3,0.9-0.5,1.6-0.7,2.2C344.5,412.3,344.4,412.6,344.4,412.8z M344.7,413c-0.1,0-0.2-0.2-0.1-0.6
		C344.8,412.8,344.8,413,344.7,413z"/>
	<path class="st24" d="M343.8,419.7c0.2,0.1,0.3,0.1,0.4,0c0-0.1,0-0.2-0.2-0.3c-0.1,0-0.2-0.1-0.2-0.1c-0.1-0.1-0.6-1.2-1.1-2.5
		c0,0,0,0-0.1,0.1c0.3,0.7,0.6,1.6,0.8,2C343.6,419.4,343.7,419.6,343.8,419.7z M344.1,419.7c-0.1,0.1-0.2,0-0.4-0.3
		C344.1,419.5,344.2,419.6,344.1,419.7z"/>
	<path class="st24" d="M344.7,417.6c0.2,0.7,0.6,1.8,0.7,2.3c0.1,0.2,0.1,0.3,0.2,0.4c0,0,0.1,0,0.1,0
		C345.6,420.1,345.2,418.9,344.7,417.6C344.8,417.5,344.7,417.5,344.7,417.6z"/>
	<path class="st24" d="M345.6,412.5c-0.1,0.1-0.2,0.2-0.4,0.2c-0.2,0.2-0.3,0.3-0.3,0.4c0.1,0.1,0.2,0.1,0.4-0.1
		c0.1-0.1,0.2-0.3,0.3-0.4c0.4-0.7,0.9-1.4,1.6-2.2c0-0.1,0-0.1,0-0.1C346.9,410.7,346.3,411.4,345.6,412.5z M345,413.1
		c-0.1-0.1,0.1-0.2,0.5-0.4C345.3,413.1,345.1,413.3,345,413.1z"/>
	<path class="st24" d="M344.7,419.5c0-0.2,0-0.3,0-0.4c0-0.6-0.1-1.3,0-2.1c0,0-0.1-0.1-0.1-0.1c0,0.4,0,1.1,0,2.1
		c0,0.1-0.1,0.2-0.2,0.4c-0.1,0.2-0.1,0.3,0,0.4C344.6,419.8,344.7,419.7,344.7,419.5z M344.6,419.2c0.1,0.3,0,0.5-0.1,0.5
		C344.4,419.7,344.4,419.5,344.6,419.2z"/>
	<path class="st24" d="M344.8,418.8c0,0,0,0-0.1,0c0,0.4,0.1,0.8-0.1,1.2c-0.1,0.1-0.1,0.2,0,0.3c0,0,0,0,0,0c0-0.1,0-0.2,0.2-0.4
		c0,0.2,0,0.4,0,0.4c0,0,0,0,0.1,0c0-0.1,0-0.2,0-0.3C344.8,419.1,344.8,419,344.8,418.8z"/>
	<path class="st24" d="M344.5,413.8c0.1-0.1,0.1-0.3,0-0.6c-0.1-0.1-0.1-0.2-0.1-0.3c0-0.4,0.1-1.1,0.3-2.1c0,0-0.1,0.1-0.1,0.1
		c-0.1,0.4-0.2,1-0.3,1.9c0,0.2-0.1,0.4,0,0.6C344.2,413.7,344.3,413.8,344.5,413.8z M344.3,413.2c0.2,0.3,0.3,0.5,0.1,0.6
		C344.3,413.8,344.3,413.6,344.3,413.2z"/>
	<path class="st24" d="M344,420.1c0.2,0.1,0.3,0.2,0.4,0.1c0-0.1-0.1-0.2-0.3-0.3c-0.1,0-0.2-0.1-0.2-0.1c-0.2-0.3-0.8-1.3-1.2-1.9
		c0,0,0,0.1,0,0.1c0.2,0.3,0.7,1.2,1.1,1.8C343.7,419.9,343.8,420,344,420.1z M344.2,420.2c-0.1,0.1-0.2,0-0.4-0.3
		C344.2,420,344.3,420.1,344.2,420.2z"/>
	<path class="st24" d="M344.3,414.6c0.1-0.1,0.1-0.3,0-0.5c0-0.1-0.1-0.2-0.2-0.4c0-0.2,0-0.5-0.1-0.9c0,0-0.1,0-0.1,0.1
		c0,0.1,0,0.5,0.1,1.3C344,414.5,344.1,414.6,344.3,414.6z M344.1,413.9c0.2,0.3,0.3,0.5,0.1,0.6C344.1,414.5,344,414.3,344.1,413.9
		z"/>
	<path class="st24" d="M342.8,419.1C342.8,419.1,342.8,419.1,342.8,419.1c0,0.2,0.6,0.8,1.1,1.2c0.1,0,0.1,0,0.2,0c0,0-0.1,0-0.1,0
		C343.9,420.2,343.1,419.4,342.8,419.1z"/>
	<path class="st24" d="M344.1,415.5c0.1,0,0.1-0.2,0-0.4c-0.1-0.1-0.1-0.2-0.2-0.4c0-0.1-0.1-0.4-0.1-0.9c0,0.1-0.1,0.1-0.1,0.1
		c0,0.1,0,0.5,0.1,1.2C343.8,415.4,343.9,415.5,344.1,415.5z M343.9,414.9c0.3,0.3,0.3,0.5,0.2,0.6
		C343.9,415.5,343.8,415.3,343.9,414.9z"/>
	<path class="st24" d="M346,413c-0.5,0.7-0.8,1.2-1,1.6c-0.1,0.2-0.2,0.3-0.4,0.3c-0.3,0.3-0.3,0.5-0.2,0.5c0.2,0.1,0.3-0.1,0.5-0.6
		c0.2-0.5,0.6-1,1-1.6C345.9,413.3,345.9,413.2,346,413z M344.4,415.5c-0.1-0.1,0-0.3,0.4-0.5C344.6,415.4,344.5,415.6,344.4,415.5z
		"/>
	<path class="st24" d="M343.7,416C343.7,416.1,343.7,416.1,343.7,416c0,0,0-0.2,0-0.5c0.3,0.3,0.3,0.5,0.2,0.6c0,0,0,0,0,0
		c0.1,0,0.1,0.1,0.2,0.1c0.1-0.2,0-0.4-0.3-0.7c-0.1-0.1-0.1-0.4-0.2-0.8c0,0-0.1,0-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0.3,0.1,0.6,0.1,0.8C343.6,415.8,343.6,416,343.7,416z"/>
	<path class="st24" d="M344.6,416.7c0.2-0.6,0.4-1.1,0.6-1.6c-0.1,0-0.1,0-0.1,0C344.8,415.7,344.6,416.2,344.6,416.7L344.6,416.7z"
		/>
	<path class="st24" d="M346.6,414.7c0.1-0.3,0.5-1,1.2-2c0-0.1,0-0.1,0-0.1c-0.3,0.4-0.7,1-1.1,1.8c0-0.1,0-0.3,0.1-0.5
		c0.2-0.5,0.4-1,0.8-1.6c0,0,0-0.1-0.1-0.1c-0.4,0.6-0.7,1.3-1,2c-0.1,0.1-0.2,0.1-0.2,0.2c0-0.2,0.1-0.7,0.6-1.9l-0.1,0
		c-0.3,0.6-0.4,1.2-0.7,2.2c-0.1,0.2,0,0.3,0.1,0.3C346.4,415.1,346.5,415,346.6,414.7z M346.6,414.3c0,0.5-0.1,0.6-0.3,0.5
		C346.1,414.8,346.2,414.6,346.6,414.3z"/>
	<path class="st24" d="M346.8,414.8c-0.1,0.1-0.2,0.2-0.3,0.3c-0.1,0.1-0.5,0.5-0.1,0.5C346.5,415.6,346.7,415.3,346.8,414.8
		c0.4-0.6,0.8-1.2,1.2-1.7c0,0,0-0.1,0-0.1C347.5,413.6,347.1,414.2,346.8,414.8z M346.2,415.5c-0.1-0.1,0-0.2,0.4-0.4
		C346.5,415.4,346.4,415.6,346.2,415.5z"/>
	<path class="st24" d="M345.8,416.1c0.1-0.1,0.1-0.2,0-0.5c-0.1-0.1-0.1-0.2-0.1-0.3c-0.1-0.2,0.1-1.1,0.6-2.8c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c-0.4,0.5-0.8,1-1,1.3c-0.5,0.3-0.7,0.6-0.6,0.8c0.2,0.1,0.4-0.1,0.7-0.7c0.2-0.3,0.5-0.7,0.9-1.2
		c-0.2,0.8-0.4,1.5-0.5,2c-0.1,0.6-0.2,0.9-0.1,1C345.6,416.1,345.7,416.2,345.8,416.1z M344.6,414.6c-0.1-0.1,0-0.3,0.4-0.5
		C344.9,414.5,344.7,414.7,344.6,414.6z M345.7,416c-0.1,0-0.2-0.2-0.2-0.6C345.8,415.8,345.9,416,345.7,416z"/>
	<path class="st24" d="M348.1,413.4C348.1,413.4,348.1,413.4,348.1,413.4c-0.3,0.3-0.8,1.1-1.4,2.1c-0.1,0.1-0.2,0.2-0.4,0.3
		c-0.2,0.2-0.3,0.3-0.2,0.4c0.1,0.1,0.2,0,0.4-0.1c0.1-0.1,0.2-0.3,0.3-0.4c0.3-0.6,0.8-1.4,1.4-2.1
		C348.1,413.5,348.1,413.5,348.1,413.4C348.1,413.4,348.1,413.4,348.1,413.4L348.1,413.4z M346.1,416.1c-0.1-0.1,0.1-0.2,0.4-0.4
		C346.3,416.1,346.2,416.2,346.1,416.1z"/>
	<path class="st24" d="M345,416c-0.1,0.2-0.2,0.5-0.3,0.8c0,0,0.1,0,0.1,0C344.9,416.5,345,416.3,345,416C345.1,416,345,416,345,416
		z"/>
	<path class="st24" d="M345.9,417.1C345.9,417.1,346,417.1,345.9,417.1c0.1,0,0.2-0.1,0.3-0.2c0,0.2-0.1,0.3-0.1,0.3c0,0,0,0,0.1,0
		c0.1-0.1,0.1-0.2,0.2-0.4c0.1-0.3,0.3-0.6,0.5-0.8c0,0,0.1-0.2,0.1-0.4c-0.3,0.4-0.5,0.8-0.7,1.1C346.1,416.9,346,417,345.9,417.1z
		"/>
	<path class="st24" d="M346.4,417.4c0.1-0.2,0.2-0.5,0.4-0.7c0-0.1,0-0.2,0-0.3C346.6,416.8,346.4,417.1,346.4,417.4
		C346.3,417.4,346.3,417.4,346.4,417.4z"/>
	<path class="st24" d="M345.8,417c0-0.1,0-0.1,0-0.2c0.1,0.1,0.3,0,0.5-0.3c0.6-0.9,0.9-1.5,1.1-1.6c0,0-0.1,0-0.1,0
		c-0.1,0.2-0.4,0.6-0.8,1.2c-0.1,0.1-0.2,0.2-0.5,0.4c-0.1,0-0.1,0.1-0.1,0.1c0.1-0.5,0.2-0.9,0.4-1.4c0,0-0.1-0.1-0.1-0.1
		C345.9,415.6,345.8,416.2,345.8,417C345.7,417,345.8,417,345.8,417z M346.3,416.4c-0.2,0.3-0.3,0.4-0.4,0.3
		C345.8,416.7,345.9,416.6,346.3,416.4z"/>
	<path class="st24" d="M345.2,415.5C345.2,415.5,345.2,415.4,345.2,415.5c-0.1,0.9-0.1,1.6,0,2.1c0,0,0-0.1,0.1-0.1
		c-0.1-0.1-0.1-0.2-0.1-0.4c0.1,0.1,0.2,0.2,0.2,0.3c0,0,0-0.1,0.1-0.1c-0.1-0.1-0.2-0.2-0.2-0.3
		C345.2,416.8,345.2,416.3,345.2,415.5z"/>
	<path class="st24" d="M345,416.6c0,0-0.1,0.1-0.1,0.1c0,0.3,0.1,0.7,0.2,1c0,0,0,0,0.1-0.1C345.1,417.4,345,417,345,416.6z"/>
	<path class="st25" d="M346.4,419.6c-0.2,0.3-0.2,0.5-0.1,0.6C346.5,420.2,346.5,420,346.4,419.6z"/>
	<path class="st25" d="M344.6,419.2c-0.2,0.3-0.2,0.5-0.1,0.5C344.6,419.7,344.7,419.5,344.6,419.2z"/>
	<path class="st25" d="M344.8,419.8c-0.1,0.2-0.2,0.4-0.2,0.4c0.1,0,0.1,0,0.2,0C344.8,420.2,344.8,420.1,344.8,419.8z"/>
	<path class="st25" d="M344.3,419.1c0.1,0,0.1-0.2,0-0.5C344.2,418.9,344.2,419.1,344.3,419.1z"/>
	<path class="st25" d="M345.6,419.6c0.1,0.4,0.2,0.5,0.3,0.5C346.1,420,346,419.8,345.6,419.6z"/>
	<path class="st25" d="M344.1,419.7c0.1-0.1-0.1-0.2-0.4-0.3C343.9,419.7,344,419.8,344.1,419.7z"/>
	<path class="st25" d="M344.2,420.2c0.1-0.1-0.1-0.2-0.4-0.3C344,420.1,344.1,420.2,344.2,420.2z"/>
	<path class="st25" d="M343.9,419.1c0.1-0.1,0-0.2-0.3-0.4C343.7,419.1,343.8,419.2,343.9,419.1z"/>
	<path class="st25" d="M343.7,415.6c0,0.3,0,0.4,0.1,0.5c0,0,0,0,0.1,0c0,0,0,0,0,0C344,416.1,344,415.9,343.7,415.6z"/>
	<path class="st25" d="M344.6,415.9c-0.4,0.2-0.5,0.3-0.4,0.4C344.3,416.4,344.4,416.3,344.6,415.9z"/>
	<path class="st25" d="M344.4,415.5c0.1,0.1,0.3-0.1,0.4-0.5C344.4,415.2,344.3,415.4,344.4,415.5z"/>
	<path class="st25" d="M344.6,414.6c0.1,0.1,0.3-0.1,0.4-0.5C344.6,414.3,344.5,414.5,344.6,414.6z"/>
	<path class="st25" d="M344.7,413.8c0.1,0.1,0.3,0,0.5-0.4C344.8,413.6,344.7,413.7,344.7,413.8z"/>
	<path class="st25" d="M345,413.1c0.1,0.1,0.3,0,0.5-0.4C345.1,412.9,344.9,413,345,413.1z"/>
	<path class="st25" d="M345.6,416.7c0.1-0.1,0.1-0.3-0.2-0.6C345.4,416.6,345.4,416.7,345.6,416.7z"/>
	<path class="st25" d="M345.7,416c0.1-0.1,0.1-0.3-0.2-0.6C345.5,415.8,345.6,416,345.7,416z"/>
	<path class="st25" d="M345.9,415.4c0.2,0,0.1-0.2-0.1-0.6C345.7,415.1,345.8,415.3,345.9,415.4z"/>
	<path class="st25" d="M346.6,414.3c-0.3,0.3-0.4,0.4-0.3,0.5C346.5,415,346.6,414.8,346.6,414.3z"/>
	<path class="st25" d="M346.6,415.1c-0.3,0.2-0.5,0.3-0.4,0.4C346.4,415.6,346.5,415.4,346.6,415.1z"/>
	<path class="st25" d="M346.1,416.1c0.1,0.1,0.3,0,0.4-0.4C346.1,415.9,346,416,346.1,416.1z"/>
	<path class="st25" d="M345.9,416.8c0.1,0.1,0.3,0,0.4-0.3C345.9,416.6,345.8,416.7,345.9,416.8z"/>
	<path class="st25" d="M344,415.4c0.1-0.1,0.1-0.3-0.2-0.6C343.8,415.3,343.9,415.5,344,415.4z"/>
	<path class="st25" d="M344.2,414.5c0.2-0.1,0.1-0.2-0.1-0.6C344,414.3,344.1,414.5,344.2,414.5z"/>
	<path class="st25" d="M344.5,413.7c0.2-0.1,0.1-0.2-0.1-0.6C344.3,413.6,344.3,413.8,344.5,413.7z"/>
	<path class="st25" d="M344.7,413c0.2,0,0.1-0.2-0.1-0.6C344.5,412.8,344.5,413,344.7,413z"/>
	<path class="st25" d="M344.9,412.3c0.2,0,0.2-0.2,0-0.6C344.7,412.1,344.7,412.3,344.9,412.3z"/>
	<path class="st25" d="M347.2,409.7c0.2,0.1,0.3-0.2,0.2-0.6C347.2,409.4,347.1,409.6,347.2,409.7z"/>
	<path class="st25" d="M347.8,409c0.2,0.1,0.3-0.1,0.3-0.6C347.8,408.7,347.7,408.9,347.8,409z"/>
	<path class="st25" d="M348,409.3c0.1,0.1,0.3,0,0.5-0.3C348.2,409.1,348,409.2,348,409.3z"/>
	<path class="st25" d="M347.5,409.8c0.1,0.2,0.3,0.1,0.6-0.2C347.7,409.6,347.5,409.7,347.5,409.8z"/>
	<path class="st25" d="M348.3,408.8c0.2,0.1,0.4,0,0.6-0.6C348.4,408.4,348.2,408.6,348.3,408.8z"/>
	<path class="st25" d="M345.7,411.2c-0.4,0.3-0.5,0.6-0.4,0.7C345.5,412,345.6,411.8,345.7,411.2z"/>
	<path class="st25" d="M345.3,412.5c0.1,0.1,0.3-0.1,0.4-0.5C345.4,412.2,345.2,412.4,345.3,412.5z"/>
	<path class="st25" d="M346.1,419.6c0.2-0.1,0.1-0.3-0.1-0.7C345.9,419.4,345.9,419.6,346.1,419.6z"/>
	<path class="st25" d="M344,418.5c0.2-0.1,0.1-0.3-0.2-0.7C343.8,418.3,343.8,418.6,344,418.5z"/>
	<path class="st25" d="M345.3,417c0,0.2,0,0.3,0.1,0.4c0,0,0,0,0,0c0,0,0-0.1,0.1-0.1c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0
		C345.4,417.2,345.4,417.1,345.3,417z"/>
	<path class="st25" d="M346.3,416.9c-0.1,0.1-0.2,0.1-0.3,0.2c0,0,0,0,0,0c0,0,0.1,0.1,0.2,0.1c0,0,0,0,0,0
		C346.2,417.2,346.2,417.1,346.3,416.9z"/>
	<path class="st25" d="M347.2,410.3C347.2,410.3,347.2,410.3,347.2,410.3c0,0,0,0.1,0,0.2c0,0,0,0,0,0c0.2,0,0.3-0.1,0.4-0.2
		C347.5,410.2,347.3,410.3,347.2,410.3z"/>
	<path class="st25" d="M347.1,410.9C347.1,410.9,347.1,410.9,347.1,410.9C347.1,410.9,347,410.9,347.1,410.9
		C347,410.9,347,410.9,347.1,410.9c-0.1,0.1-0.1,0.2-0.2,0.2c0,0,0,0,0,0c0.2-0.1,0.4-0.2,0.4-0.3
		C347.3,410.8,347.2,410.8,347.1,410.9z"/>
	<path class="st25" d="M346.5,411.6C346.5,411.6,346.5,411.6,346.5,411.6c0,0.1-0.1,0.1-0.2,0.2c0,0,0,0,0,0
		c0.3-0.1,0.4-0.1,0.5-0.3C346.8,411.5,346.7,411.5,346.5,411.6z"/>
	<path class="st25" d="M346.3,412.5c0.1,0,0.2-0.1,0.2-0.3C346.3,412.3,346.2,412.4,346.3,412.5z"/>
	<path class="st2" d="M352,424.1l0,0.9c0.1,0,0.3,0,0.4,0l0.2-0.9C352.3,424.1,352.2,424.1,352,424.1z"/>
	<path class="st2" d="M350.3,424.1c-0.1,0-0.3,0-0.4,0l0,0.9c0.1,0,0.2,0,0.4,0L350.3,424.1z"/>
	<path class="st2" d="M352.8,425L352.8,425c0.1,0,0.2,0,0.3,0l0,0L352.8,425z"/>
	<path class="st2" d="M351.2,424.4l0.1-0.4c-0.1,0-0.1,0-0.2,0L351.2,424.4z"/>
	<path class="st2" d="M353,424.1l-0.1,0.6h0.2L353,424.1C353,424.1,353,424.1,353,424.1z"/>
	<path class="st2" d="M350.8,425c0.1,0,0.1,0,0.2,0l-0.2-0.7L350.8,425z"/>
	<path class="st2" d="M354.4,424.5l0,0.5c0.1,0,0.1,0,0.2,0L354.4,424.5z"/>
	<path class="st2" d="M353.5,424.1l0.1,0.9c0.1,0,0.2,0,0.3,0l0-0.9C353.8,424.1,353.7,424.1,353.5,424.1z"/>
	<path class="st2" d="M354.8,424.5l0-0.4c-0.1,0-0.1,0-0.2,0L354.8,424.5z"/>
	<path class="st2" d="M351.3,425c0.1,0,0.1,0,0.2,0l0-0.7L351.3,425z"/>
	<path class="st2" d="M358.6,424.7C358.6,424.7,358.6,424.6,358.6,424.7C358.6,424.7,358.6,424.7,358.6,424.7
		C358.6,424.7,358.6,424.7,358.6,424.7C358.6,424.7,358.6,424.7,358.6,424.7z"/>
	<path class="st2" d="M356.5,424.9l0.1-0.8c-0.2,0-0.3,0-0.5,0l0.1,0.9c0.1,0,0.1,0,0.2,0C356.4,425,356.5,425,356.5,424.9
		C356.5,424.9,356.5,424.9,356.5,424.9L356.5,424.9z"/>
	<path class="st2" d="M355.6,424.1c-0.1,0-0.3,0-0.4,0l0,0.9c0.1,0,0.3,0,0.4,0L355.6,424.1C355.6,424.1,355.6,424.1,355.6,424.1z"
		/>
	<path class="st2" d="M357.2,424.5l-0.1-0.5c0,0,0,0,0,0l0,0.5L357.2,424.5z"/>
	<path class="st2" d="M346.3,424.3c0.3,0.2,0.6,0.4,0.9,0.5l0.1-0.9c-0.5-0.1-0.9-0.2-1-0.3c0,0,0,0,0,0c0,0.1,0,0.1,0,0.2
		c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1C346.2,424.1,346.2,424.2,346.3,424.3C346.3,424.3,346.3,424.3,346.3,424.3
		c0,0.1,0,0.1,0,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0C346.3,424.5,346.3,424.4,346.3,424.3z"/>
	<path class="st2" d="M349.2,425C349.2,425,349.2,425,349.2,425L349.2,425L349.2,425l0.2,0h0c0,0,0,0,0,0c0,0,0,0,0-0.1v0v0l0-0.8
		c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.3,0c0,0,0,0,0,0L349.2,425C349.2,424.9,349.2,424.9,349.2,425
		C349.2,425,349.2,425,349.2,425z"/>
	<path class="st2" d="M348.4,424.1C348.4,424.1,348.4,424.1,348.4,424.1l-0.1,0.3c0,0,0,0,0,0c0,0.1,0,0.1-0.1,0.1c0,0-0.1,0-0.1,0
		c0.1,0.1,0.1,0.3,0.2,0.5c0.1,0,0.2,0,0.3,0l0-0.9C348.6,424.1,348.5,424.1,348.4,424.1z"/>
	<path class="st2" d="M358.7,424.1c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0
		c-0.2,0.2-0.6,0.3-1.2,0.4l0.2,0.8c0.5-0.1,0.8-0.3,0.9-0.4C358.7,424.3,358.7,424.2,358.7,424.1
		C358.7,424.1,358.7,424.1,358.7,424.1z"/>
	<path class="st2" d="M357.3,424.8l-0.3,0l0,0.1C357.1,424.9,357.2,424.9,357.3,424.8L357.3,424.8z"/>
	<path class="st2" d="M347.7,424.5l0,0.4c0.1,0,0.2,0,0.3,0L347.7,424.5z"/>
	<path class="st2" d="M347.9,424.1L347.9,424.1L347.9,424.1C347.9,424.1,347.9,424.1,347.9,424.1
		C347.9,424.1,347.9,424.1,347.9,424.1l0-0.1c-0.1,0-0.1,0-0.2,0l0,0.1L347.9,424.1z"/>
	<path class="st3" d="M349.1,425.9c0.1,0,0.2,0,0.4,0c0,0,0,0,0.1,0c0.1,0,0.3,0,0.4,0c0.1,0,0.3,0,0.4,0c0.2,0,0.3,0,0.5,0
		c0.1,0,0.2,0,0.3,0c0.1,0,0.3,0,0.4,0c0.1,0,0.2,0,0.3,0c0.1,0,0.3,0,0.4,0c0,0,0,0,0,0c0.2,0,0.4,0,0.6,0c0,0,0,0,0,0
		c0.1,0,0.3,0,0.4,0c0.1,0,0.2,0,0.3,0c0.1,0,0.3,0,0.4,0c0.1,0,0.2,0,0.3,0c0.2,0,0.3,0,0.5,0c0.1,0,0.3,0,0.4,0c0.2,0,0.3,0,0.5,0
		c0.1,0,0.2,0,0.4,0c0,0,0.1,0,0.1,0c0.2,0,0.3,0,0.5,0c1,0,1.3-0.1,1.6-0.4c0.1-0.3,0.2-0.5,0.3-0.8c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0.2-0.4,0.3-0.9,0.4l0,0.2c0,0,0,0,0,0v0c0,0,0,0,0,0
		c0,0,0,0,0.1,0.1l0.1,0l-0.1,0l-0.6,0.1l-0.1,0l0-0.1c0.1-0.1,0.1-0.1,0.1-0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0-0.1
		c-0.1,0-0.2,0-0.3,0l0,0.1c0,0,0,0.1,0.1,0.2l0,0l-0.1,0l-0.6,0.1l-0.1,0l0-0.1c0.1-0.1,0.1-0.2,0.1-0.3c-0.1,0-0.1,0-0.2,0
		c-0.1,0-0.1,0-0.2,0l0,0.1c0,0.1,0.1,0.1,0.1,0.2l0,0l-0.1,0l-0.7,0l-0.1,0l0.1-0.1c0,0,0.1-0.1,0.1-0.2l0-0.1c-0.1,0-0.3,0-0.4,0
		l0,0.1c0,0.1,0,0.1,0.1,0.2l0.1,0.1l-0.1,0l-0.6,0h0l0,0l-0.1-0.3c-0.1,0-0.1,0-0.2,0l0,0.1c0,0,0,0,0,0c0,0,0,0,0.1,0.1l0.1,0.1
		l-0.1,0l-0.6,0l-0.1,0l0-0.1c0-0.1,0.1-0.1,0.1-0.2v0v0l0-0.1c-0.1,0-0.2,0-0.3,0l0,0.1v0v0c0,0.1,0.1,0.2,0.1,0.2l0.1,0.1l-0.1,0
		l-0.7,0l-0.1,0l0,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0-0.1v0l0-0.1c-0.1,0-0.2,0-0.3,0l0,0.2l0,0c0,0,0,0,0,0.1c0,0,0,0,0,0l0.1,0.1
		l-0.1,0l-0.6,0l-0.1,0l0.1-0.1c0.1-0.1,0.1-0.1,0.1-0.2h0l0-0.1c-0.1,0-0.3,0-0.4,0l0,0.2c0,0.1,0,0.1,0.1,0.2l0,0.1l-0.1,0l-0.6,0
		l-0.1,0l0.1-0.1c0.1-0.1,0.1-0.1,0.1-0.2l0-0.1c-0.1,0-0.1,0-0.2,0l-0.1,0.3l0,0l0,0l0,0l0,0l0,0L351,425c-0.1,0-0.1,0-0.2,0l0,0.1
		c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0.1,0.1l0,0.1l-0.1,0l-0.6,0l-0.1,0l0,0c0,0,0.1-0.1,0.1-0.1c0,0,0-0.1,0-0.1v0l0-0.1
		c-0.1,0-0.2,0-0.4,0l0,0.1v0l0,0c0,0,0,0.1-0.1,0.2s-0.1,0.1-0.2,0.1h0h0l-0.8,0h0h0c0,0-0.1,0-0.1-0.1c0,0-0.1-0.1-0.1-0.2v0v0
		l0-0.1c-0.1,0-0.2,0-0.3,0c0,0.1,0.1,0.1,0.2,0.2l0.1,0.1l-0.1,0l-0.7-0.1l-0.1,0l0.1-0.1c0.1,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0h0
		l0-0.1c-0.1,0-0.2,0-0.3,0l0,0v0c0,0,0,0.1,0,0.1c0,0,0,0,0.1,0.1l0,0.1l-0.1,0l-0.6-0.1l-0.1,0l0.1,0c0,0,0.1,0,0.1-0.1
		c0,0,0-0.1,0-0.1v0l0-0.1c-0.3-0.1-0.6-0.2-0.9-0.5c0,0.1,0,0.2,0,0.3c0,0.4,0.2,0.7,0.3,0.8c0.2,0.3,0.8,0.4,1.9,0.5
		C348.6,425.9,348.9,425.9,349.1,425.9z"/>
	<path class="st13" d="M355.7,421.9c-0.4-0.3-0.8-0.1-1.3,0.1c-0.6,0.2-1.2,0.2-1.8,0.3c-0.5,0-1,0.2-1.5,0.3
		c-0.3-0.3-1,0.1-1.4,0.1c-0.4,0.1-0.8,0.1-1.2,0.1c0,0.1,0,0.2,0,0.3c2.2,0.1,5.3,0,7.6,0c0.2,0,0.5,0,0.7,0
		c-0.1-0.2,0-0.4,0.2-0.6c0,0,0,0,0,0c0,0,0,0,0-0.1c-2,0-3.6,0.4-5.5,0.6c2.1-0.3,3.6-1.3,5.6-0.9c0-0.1,0.1-0.2,0.1-0.2
		c0,0,0,0,0,0c0.1-0.1,0.1-0.2,0.1-0.3C356.7,421.6,356.2,421.7,355.7,421.9z M350.5,422.7c0.4-0.1,0.8-0.1,1-0.1
		c0.4-0.1,0.8-0.2,1.1-0.2C352,422.9,351.2,422.8,350.5,422.7z"/>
	<path class="st26" d="M351.4,423.1c1.8-0.2,3.5-0.7,5.5-0.6c0-0.1,0.1-0.2,0.1-0.2C355,421.8,353.5,422.8,351.4,423.1z"/>
	<path class="st26" d="M350.5,422.7c0.7,0.1,1.5,0.2,2.1-0.3c-0.3,0-0.7,0-1.1,0.2C351.3,422.7,350.9,422.7,350.5,422.7z"/>
	<path class="st27" d="M348.2,423.1c0,0,0.1,0,0.2,0c0.1-0.1,0.1-0.2,0-0.3c0-0.1-0.1-0.2-0.2-0.3c-0.8-0.2-1.5-0.1-2.3,0
		C346.3,422.8,347.1,423,348.2,423.1z"/>
	<path class="st27" d="M356.6,423.1c1.1,0,1.6-0.1,2.3-0.6c-0.7-0.1-1.4-0.1-2.1,0C356.7,422.7,356.5,422.9,356.6,423.1z"/>
	<path class="st28" d="M353,424.1L353,424.1L353,424.1C353,424.1,353,424.1,353,424.1L353,424.1z"/>
	<path class="st28" d="M357.1,424L357.1,424C357.1,424,357.1,424,357.1,424L357.1,424z"/>
	<path class="st28" d="M349.4,424C349.4,424,349.4,424,349.4,424l-0.2,0h0c0,0,0,0,0,0c0,0,0,0,0,0
		C349.3,424.1,349.4,424.1,349.4,424C349.5,424,349.5,424,349.4,424z"/>
	<path class="st28" d="M347.1,423.5L347.1,423.5L347.1,423.5l1,0h0l0,0c0.1,0,0.1,0.1,0.2,0.1s0.1,0.1,0.1,0.1v0v0l0,0.3
		c0,0,0,0,0,0c0.1,0,0.2,0,0.3,0l0-0.2h0c0-0.1,0.1-0.2,0.2-0.2h0h0l0.7,0h0c0.1,0,0.1,0,0.2,0c0,0,0.1,0,0.1,0.1c0,0,0,0.1,0,0.1v0
		l0,0.1c0.1,0,0.3,0,0.4,0l0-0.1l-0.1-0.3l0,0l0,0l0.7,0l0,0l0,0l0.1,0.3c0.1,0,0.1,0,0.2,0l0.1-0.3l0,0l0,0l0.6,0l0.1,0l0,0
		L352,424l0,0.1c0.2,0,0.4,0,0.5,0l0-0.1c0-0.1-0.1-0.1-0.1-0.2l0-0.1l0.1,0l1.1,0l0.1,0l0,0c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0.1
		c0,0,0,0,0,0v0l0,0l0,0.1c0.2,0,0.3,0,0.5,0l0-0.1l-0.1-0.2l0,0h0.1l0.6,0h0l0,0l0.1,0.4c0.1,0,0.1,0,0.2,0l0-0.2c0,0,0,0,0,0
		c0-0.1-0.1-0.1-0.1-0.2l0,0l0.1,0l0.6,0l0.1,0l0,0.1c0,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0,0l0,0.2c0.1,0,0.3,0,0.4,0c0,0,0,0,0,0l0-0.2
		v0c0-0.1,0-0.1,0-0.1s0,0-0.1-0.1l-0.1-0.1l0.1,0l0.6,0l0.1,0l-0.1,0.1c-0.1,0.1-0.1,0.2-0.1,0.2l0,0.2c0.2,0,0.4,0,0.5,0l0-0.1
		c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0-0.1-0.1-0.1-0.1l0,0l0,0l1.1-0.1l0.1,0l0,0c0,0.1-0.1,0.2-0.1,0.3v0l0,0.1
		c0.6-0.1,1-0.2,1.2-0.4c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0-0.1,0-0.1c0-0.1,0.1-0.2,0.1-0.4c0-0.1,0.1-0.3,0.1-0.5c0,0,0,0,0,0
		c0,0-0.1,0-0.1,0c-0.7,0.5-1.2,0.6-2.3,0.6c-0.2,0-0.4,0-0.7,0c-2.3,0-5.4,0.1-7.6,0c0,0-0.1,0-0.2,0c-1.1,0-2-0.3-2.3-0.6
		c0,0-0.1,0-0.1,0c0,0,0,0.1,0,0.1c0,0.1,0.1,0.2,0.1,0.3c0,0,0,0,0,0.1c0,0,0,0.1,0,0.1c0,0,0,0.1,0,0.1c0,0.1,0,0.1,0,0.1
		c0,0.1,0,0.1,0,0.2c0,0,0,0,0,0c0.2,0.1,0.5,0.2,1,0.3l0-0.1C347.2,423.8,347.2,423.7,347.1,423.5z M353.3,423.7l-0.7,0l-0.1,0
		l0.1-0.1l0.3-0.2l0,0l0,0L353.3,423.7L353.3,423.7L353.3,423.7z"/>
	<path class="st28" d="M347.9,424l0-0.1v0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l-0.2,0l0,0.1C347.8,424,347.8,424,347.9,424z"/>
	<path class="st2" d="M360.4,421.1c-1-0.1-1.6-0.2-1.9-0.1c-0.4,0-0.8,0-1,0.2c0,0,0,0,0-0.1c0,0.2-0.1,0.4-0.2,0.6
		c0,0.1-0.1,0.2-0.1,0.3c0,0,0,0,0,0c0,0,0,0,0,0c0.5-0.2,1.2-0.2,2.2-0.1c0.4,0.1,0.9,0.1,1.5,0.1c0.5,0,0.8,0,0.9-0.1
		c0,0.1-0.1,0.1-0.1,0.2c0,0,0,0,0,0c0.2-0.5,0.4-0.9,0.6-1.2c0,0,0,0,0,0c0,0,0,0.1,0,0.1C362,421.1,361.4,421.1,360.4,421.1z
		 M357.8,421.7C357.8,421.7,357.8,421.7,357.8,421.7c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1l0.1,0
		C357.8,421.5,357.7,421.6,357.8,421.7C357.8,421.6,357.8,421.6,357.8,421.7C357.8,421.6,357.8,421.6,357.8,421.7
		c0-0.1,0.1-0.1,0.1-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1c0,0,0.1-0.1,0.1-0.1
		c0,0,0.1,0,0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0,0.1l-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1s0,0,0,0.1c0,0,0,0,0,0.1
		C357.9,421.6,357.9,421.6,357.8,421.7C357.9,421.7,357.8,421.7,357.8,421.7z M358.4,421.6C358.4,421.6,358.4,421.6,358.4,421.6
		c-0.1,0.1-0.1,0.1-0.1,0.1c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0-0.1l0.2-0.3c0,0,0,0,0-0.1
		c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1L358.4,421.6
		C358.5,421.5,358.5,421.6,358.4,421.6z M358.8,421.6C358.8,421.6,358.8,421.7,358.8,421.6c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1l0.2-0.3c0,0,0,0,0-0.1c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0.1l0,0l-0.1,0l0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0
		l-0.2,0.3c0,0,0,0,0,0c0,0,0,0,0,0C358.8,421.6,358.8,421.6,358.8,421.6c0-0.1,0-0.1,0-0.1l0-0.1l0.1,0l0,0.1
		C358.9,421.6,358.9,421.6,358.8,421.6C358.9,421.6,358.9,421.6,358.8,421.6z M359,421.7l0.3-0.6l0.1,0l-0.3,0.6L359,421.7z
		 M359.5,421.7l0-0.1l-0.1,0l-0.1,0.1l-0.1,0l0.4-0.6l0.2,0l-0.2,0.6L359.5,421.7z M360,421.2l0.1,0l-0.3,0.5l0.2,0l0,0.1l-0.3,0
		L360,421.2z M360.1,421.7l0.3-0.6h0.1l-0.3,0.6H360.1z M360.6,421.7C360.5,421.8,360.5,421.8,360.6,421.7c-0.1,0-0.1,0-0.2,0
		c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1l0.1,0C360.5,421.6,360.5,421.6,360.6,421.7C360.5,421.7,360.5,421.7,360.6,421.7
		C360.6,421.7,360.6,421.7,360.6,421.7c0.1-0.1,0.1-0.1,0.1-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1
		c0,0,0,0,0-0.1c0,0,0.1-0.1,0.1-0.1c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0,0.1l-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0,0,0-0.1,0.1C360.7,421.7,360.7,421.7,360.6,421.7C360.6,421.7,360.6,421.7,360.6,421.7z
		 M360.9,421.8l0.3-0.5l-0.1,0l0-0.1l0.4,0l0,0.1l-0.1,0l-0.3,0.5H360.9z M361.6,421.8l-0.1,0l0-0.1l-0.1,0l-0.1,0.1l-0.1,0l0.4-0.6
		l0.1,0L361.6,421.8z M361.8,421.1C361.8,421.1,361.8,421.1,361.8,421.1C361.8,421.1,361.8,421.1,361.8,421.1
		C361.7,421.2,361.7,421.2,361.8,421.1c-0.1,0.1-0.1,0.1-0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0.1,0l0,0
		c0,0,0,0,0,0c0,0,0,0,0,0C361.7,421.1,361.7,421.1,361.8,421.1C361.7,421.1,361.7,421.1,361.8,421.1L361.8,421.1L361.8,421.1
		L361.8,421.1z"/>
	<polygon class="st2" points="361.6,421.3 361.6,421.3 361.6,421.3 361.4,421.6 361.5,421.6 	"/>
	<polygon class="st2" points="359.7,421.3 359.5,421.5 359.6,421.5 359.7,421.3 	"/>
	<path class="st2" d="M358.5,421.2C358.5,421.2,358.5,421.2,358.5,421.2C358.5,421.2,358.5,421.2,358.5,421.2
		C358.5,421.2,358.4,421.2,358.5,421.2c-0.1,0-0.1,0-0.1,0l-0.2,0.3c0,0,0,0,0,0c0,0,0,0,0,0s0,0,0.1,0c0,0,0,0,0,0L358.5,421.2z"/>
	<path class="st28" d="M361.6,420.3C361.6,420.3,361.6,420.3,361.6,420.3c-0.1,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0c-0.1,0-0.1,0-0.2,0
		c-0.1,0-0.2,0-0.3,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0
		c-0.1,0-0.1,0-0.2,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0
		c-0.1,0-0.3,0-0.4,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0-0.1,0c-0.1,0-0.1,0-0.2,0
		c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.2,0.1-0.3,0.1
		c-0.2,0.2-0.3,0.4-0.3,0.6c0,0,0,0,0,0.1c0.2-0.2,0.5-0.2,1-0.2c0.3,0,0.9,0,1.9,0.1c1,0.1,1.6,0,1.8-0.2c0,0,0-0.1,0-0.1
		c0.2-0.3,0.2-0.7,0.1-1c0,0,0,0,0,0C362.1,420.1,361.9,420.3,361.6,420.3z"/>
	<path class="st3" d="M360.8,421.9c-0.6,0-1.1,0-1.5-0.1c-1-0.1-1.7-0.1-2.2,0.1c0,0,0,0,0,0c0,0.1-0.1,0.2-0.1,0.2
		c0,0.1-0.1,0.2-0.1,0.2c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0.7-0.2,1.4-0.1,2.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0.1,0,0.2,0,0.3,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0
		c0.1,0,0.1,0,0.2,0c0,0,0.1,0,0.1,0c0.1,0,0.3,0,0.4-0.1c0.2-0.1,0.3-0.3,0.4-0.5c0-0.1,0.1-0.1,0.1-0.2
		C361.7,421.9,361.4,421.9,360.8,421.9z"/>
	<path class="st2" d="M344.3,421.9c0.6,0,1.1,0,1.4-0.1c1-0.1,1.7-0.1,2.1,0.1c0,0,0,0,0-0.1c-0.1-0.3-0.2-0.5-0.3-0.7
		c-0.2-0.2-0.5-0.2-1-0.2c-0.3,0-0.9,0-1.9,0.1c-0.9,0.1-1.5,0-1.8-0.2c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0.2,0.3,0.4,0.6,0.6,1.2
		c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.2C343.5,421.9,343.8,421.9,344.3,421.9z M347.2,421.1l0.4,0.6l-0.1,0l-0.1-0.1l-0.1,0l0,0.1
		l-0.1,0l-0.1-0.6L347.2,421.1z M346.6,421.1C346.6,421.1,346.6,421.1,346.6,421.1c0.1,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0
		c0,0,0,0,0.1,0.1c0,0,0,0,0,0.1l0,0l-0.1,0l0,0c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0.1,0.3c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0-0.1l0.1,0l0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0
		c0,0,0,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0-0.1l-0.1-0.3C346.6,421.2,346.6,421.2,346.6,421.1C346.6,421.1,346.6,421.1,346.6,421.1z
		 M346.4,421.1l0.2,0.6l-0.1,0l-0.2-0.6L346.4,421.1z M345.9,421.1l0.1,0l0.2,0.5l0.2,0l0,0.1l-0.3,0L345.9,421.1z M345.6,421.1
		c0.1,0,0.1,0,0.2,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0,0.1,0.1,0.1
		c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0-0.1,0l-0.2,0l-0.2-0.6L345.6,421.1z M344.9,421.2l0.1,0l0.2,0.4
		c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0.1,0,0-0.1l-0.2-0.4l0.1,0l0.2,0.4c0,0.1,0,0.1,0,0.1c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0
		c0,0-0.1-0.1-0.1-0.1L344.9,421.2z M344.6,421.2c0.1,0,0.1,0,0.2,0c0,0,0.1,0.1,0.1,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1
		c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0l-0.1,0l0.1,0.2l-0.1,0l-0.2-0.6L344.6,421.2z M344.3,421.2L344.3,421.2l-0.2,0.1l0,0.2l0.2,0l0,0.1
		l-0.2,0l0.1,0.2l0.2,0l0,0.1l-0.3,0l-0.2-0.6L344.3,421.2z M343.6,421.2c0.1,0,0.1,0,0.2,0.1c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0.2,0.3l-0.1,0l-0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0l0.1,0.2l-0.1,0l-0.2-0.6L343.6,421.2z"/>
	<path class="st2" d="M345.6,421.4C345.7,421.3,345.7,421.3,345.6,421.4C345.7,421.3,345.7,421.3,345.6,421.4c0-0.1,0-0.2-0.1-0.2
		l0,0L345.6,421.4L345.6,421.4z"/>
	<path class="st2" d="M345.6,421.4l0.1,0.2l0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1
		C345.7,421.4,345.7,421.4,345.6,421.4L345.6,421.4z"/>
	<path class="st2" d="M343.7,421.4C343.7,421.4,343.7,421.4,343.7,421.4C343.8,421.4,343.8,421.4,343.7,421.4
		C343.8,421.4,343.8,421.4,343.7,421.4C343.8,421.4,343.8,421.4,343.7,421.4c0-0.1,0-0.1,0-0.2c0,0,0,0-0.1,0l0,0L343.7,421.4
		L343.7,421.4z"/>
	<path class="st2" d="M344.6,421.4L344.6,421.4C344.7,421.4,344.7,421.4,344.6,421.4c0.1,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0l0,0L344.6,421.4z"/>
	<polygon class="st2" points="347.3,421.4 347.4,421.4 347.2,421.2 347.2,421.2 	"/>
	<path class="st28" d="M344.8,421.1c1-0.1,1.6-0.2,1.9-0.1c0.4,0,0.8,0,1,0.2c0,0,0,0,0,0c0-0.2-0.1-0.4-0.3-0.6c0,0,0,0,0-0.1
		c0,0-0.1,0-0.1-0.1c0,0,0,0-0.1,0c-0.1,0-0.1-0.1-0.2-0.1c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0
		c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.2,0-0.4,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0
		c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c-0.1,0-0.1,0-0.2,0c0,0,0,0-0.1,0c0,0,0,0-0.1,0c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0-0.1,0-0.1,0c-0.1,0-0.2,0-0.3,0c-0.1,0-0.1,0-0.2,0c-0.1,0-0.2,0-0.2,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0
		c-0.3,0-0.5-0.2-0.7-0.5c0,0,0,0,0,0c-0.2,0.3-0.2,0.7,0.1,1c0,0,0,0.1,0,0.1C343.2,421.1,343.8,421.1,344.8,421.1z"/>
	<path class="st3" d="M344.6,422.6C344.6,422.6,344.6,422.6,344.6,422.6c0.1,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0
		c0,0,0.1,0,0.1,0c0.1,0,0.2,0,0.3,0c0,0,0,0,0.1,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0
		c0,0,0,0,0,0c0,0,0.1,0,0.1,0c0.8-0.1,1.5-0.2,2.3,0c0,0,0,0,0,0c-0.1-0.2-0.2-0.4-0.3-0.6c0,0,0,0,0,0c-0.5-0.2-1.2-0.2-2.1-0.1
		c-0.4,0.1-0.9,0.1-1.4,0.1c-0.5,0-0.8,0-0.9-0.1c0,0.1,0.1,0.1,0.1,0.2c0.1,0.2,0.2,0.4,0.4,0.5c0.2,0,0.3,0.1,0.4,0.1
		c0,0,0.1,0,0.1,0C344.5,422.6,344.6,422.6,344.6,422.6z"/>
	<path class="st20" d="M349.1,419.8c0,0,0.1-0.1,0.1-0.1C349.2,419.8,349.1,419.8,349.1,419.8z"/>
	<path class="st20" d="M349.3,419.8c-0.1,0-0.1,0.1-0.2,0.1c0.1,0,0.3,0,0.4-0.1C349.5,419.7,349.3,419.7,349.3,419.8
		C349.2,419.8,349.3,419.8,349.3,419.8z"/>
	<path class="st20" d="M349.2,419.7C349.2,419.7,349.2,419.7,349.2,419.7C349.2,419.7,349.2,419.7,349.2,419.7c0-0.1,0-0.1-0.2-0.2
		c0,0,0,0,0,0C349,419.6,349.1,419.7,349.2,419.7z"/>
	<path class="st20" d="M348.9,419.8C348.9,419.8,348.9,419.8,348.9,419.8c0.1,0,0.1-0.1,0.2-0.1C349.1,419.8,349,419.8,348.9,419.8z
		"/>
	<path class="st20" d="M350,419.6c-0.1-0.1-0.1-0.1-0.1-0.1c0,0.2,0,0.2,0,0.3C349.9,419.7,350,419.7,350,419.6
		C350,419.6,350,419.6,350,419.6z"/>
	<path class="st20" d="M349.4,419.6c0.1,0,0.2,0.1,0.2,0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2c0,0,0-0.1,0-0.1
		C349.6,419.5,349.4,419.6,349.4,419.6z"/>
	<path class="st20" d="M349.5,419.5c-0.1,0-0.3,0-0.4,0c0,0,0,0,0,0c0.1,0.1,0.2,0.1,0.2,0.1C349.4,419.6,349.5,419.5,349.5,419.5z"
		/>
	<path class="st20" d="M350,419.4C350,419.4,350,419.4,350,419.4C350,419.4,350,419.4,350,419.4C350,419.4,350,419.4,350,419.4
		C350,419.4,350,419.4,350,419.4C350,419.4,350,419.4,350,419.4z"/>
	<path class="st20" d="M349.6,419.3c0,0,0,0-0.2-0.1c-0.1,0-0.2,0.1-0.2,0.2C349.3,419.4,349.4,419.3,349.6,419.3
		C349.6,419.3,349.6,419.3,349.6,419.3z"/>
	<path class="st20" d="M349.3,419.1c-0.1,0-0.1-0.1-0.2-0.1c0,0.1,0,0.2,0,0.3C349.1,419.3,349.2,419.2,349.3,419.1
		C349.3,419.2,349.3,419.1,349.3,419.1z"/>
	<path class="st20" d="M350.1,419.3C350.1,419.2,350,419.2,350.1,419.3c-0.1-0.1-0.2-0.1-0.2,0c0,0,0,0,0,0c0,0,0.1,0,0.1,0v0
		C350,419.3,350,419.3,350.1,419.3C350.1,419.3,350.1,419.3,350.1,419.3z"/>
	<path class="st20" d="M349.5,419.1C349.5,419.1,349.5,419.1,349.5,419.1c0.1,0.1,0.2,0.1,0.2,0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.3
		C349.6,419,349.5,419.1,349.5,419.1z"/>
	<path class="st20" d="M349.9,419C349.9,419,349.9,419,349.9,419c0,0.1,0,0.1,0,0.2c0.1,0,0.1,0,0.1-0.1
		C350,419.1,349.9,419,349.9,419z"/>
	<path class="st20" d="M350.1,419.2C350.1,419.2,350.1,419.2,350.1,419.2c0.1-0.1,0.1-0.1,0.2-0.1c0,0,0-0.1-0.1-0.1
		C350.1,419.1,350,419.1,350.1,419.2z"/>
	<path class="st20" d="M349.2,419c0,0,0.1,0.1,0.2,0.1c0.1,0,0.1-0.1,0.2-0.1C349.5,418.9,349.2,419,349.2,419z"/>
	<path class="st20" d="M350.1,419c-0.1,0-0.2,0-0.2,0c0,0,0,0,0,0c0,0,0.1,0.1,0.1,0.1C350.1,419,350.1,419,350.1,419
		C350.1,419,350.1,419,350.1,419z"/>
	<path class="st20" d="M349.6,418.8c-0.1,0-0.2-0.1-0.2-0.1c-0.1,0-0.2,0.1-0.2,0.2C349.3,418.9,349.3,418.9,349.6,418.8
		C349.6,418.8,349.6,418.8,349.6,418.8z"/>
	<path class="st20" d="M349.9,418.8c0,0,0.1,0,0.1,0c0,0,0,0,0,0C350.1,418.8,350,418.7,349.9,418.8
		C350,418.7,349.9,418.8,349.9,418.8C349.9,418.8,349.9,418.8,349.9,418.8z"/>
	<path class="st20" d="M349.2,418.7c-0.1,0-0.1-0.1-0.2,0c0,0.1,0,0.1,0,0.2C349.1,418.8,349.2,418.7,349.2,418.7z"/>
	<path class="st20" d="M350.2,418.8C350.2,418.8,350.2,418.8,350.2,418.8c0-0.2,0-0.2-0.1-0.1C350.1,418.7,350.1,418.8,350.2,418.8z
		"/>
	<path class="st20" d="M349.8,418.7c0.1,0,0.1-0.1,0.1-0.1c0,0-0.1,0-0.1,0C349.8,418.7,349.8,418.7,349.8,418.7L349.8,418.7z"/>
	<path class="st20" d="M349.7,418.7C349.7,418.7,349.7,418.7,349.7,418.7C349.6,418.7,349.6,418.7,349.7,418.7
		C349.6,418.7,349.6,418.7,349.7,418.7C349.6,418.7,349.6,418.7,349.7,418.7C349.6,418.7,349.7,418.7,349.7,418.7z"/>
	<path class="st20" d="M350,418.6C350,418.6,350,418.6,350,418.6C350,418.6,350,418.6,350,418.6C350,418.6,350,418.6,350,418.6
		C350,418.6,350,418.6,350,418.6z"/>
	<path class="st20" d="M349.2,418.3C349.1,418.3,349.1,418.3,349.2,418.3c-0.1,0-0.1-0.1-0.2-0.1c0,0.1,0,0.1,0,0.2
		C349,418.4,349.1,418.4,349.2,418.3C349.2,418.3,349.2,418.3,349.2,418.3z"/>
	<path class="st20" d="M350.3,418.4C350.3,418.4,350.3,418.4,350.3,418.4c0.1-0.1,0.1-0.1,0.1-0.1
		C350.3,418.3,350.3,418.3,350.3,418.4C350.2,418.4,350.2,418.4,350.3,418.4z"/>
	<path class="st20" d="M349.9,418.1c0,0,0,0.1,0,0.1c0,0,0.1,0,0.1,0.1c0,0,0,0,0,0C350.1,418.3,350,418.2,349.9,418.1
		C349.9,418.1,349.9,418.1,349.9,418.1z"/>
	<path class="st20" d="M349.6,418.1C349.6,418.1,349.6,418.1,349.6,418.1c-0.1,0-0.2,0.1-0.2,0.1
		C349.5,418.3,349.6,418.3,349.6,418.1z"/>
	<path class="st20" d="M350,418.2C350,418.2,350,418.2,350,418.2c0.1,0.2,0.1,0.2,0.2,0.1c0,0,0,0,0,0c0,0,0,0,0,0v0
		C350.2,418.2,350.1,418.2,350,418.2C350,418.1,350,418.1,350,418.2z"/>
	<path class="st20" d="M349.2,418.3C349.2,418.3,349.2,418.3,349.2,418.3c0.1,0,0.2-0.1,0.3-0.2c-0.1,0-0.2,0.1-0.4,0.1
		C349.1,418.2,349.1,418.2,349.2,418.3C349.1,418.2,349.1,418.2,349.2,418.3z"/>
	<path class="st20" d="M349.4,417.8c-0.1,0-0.2,0.1-0.2,0.2c0.1,0,0.3,0,0.4-0.1C349.6,417.8,349.6,417.8,349.4,417.8z"/>
	<path class="st20" d="M350,417.9c0-0.1,0-0.1-0.1-0.2c0,0,0,0-0.1,0.1c0,0,0,0,0,0C349.9,417.9,350,417.9,350,417.9
		C350,417.9,350,417.9,350,417.9z"/>
	<path class="st20" d="M349.3,417.7c-0.1,0-0.1-0.1-0.2-0.1c0,0.1,0,0.2,0,0.2C349.2,417.8,349.3,417.8,349.3,417.7z"/>
	<path class="st20" d="M350.1,417.9C350.1,417.8,350.1,417.8,350.1,417.9c0-0.2,0-0.2,0-0.2c0,0,0,0,0,0c0,0,0,0-0.1,0.1
		C350,417.8,350,417.8,350.1,417.9z"/>
	<path class="st20" d="M349.6,417.8c0-0.1,0-0.1,0-0.2c0,0,0,0,0,0c0,0-0.1,0.1-0.1,0.1C349.6,417.8,349.6,417.8,349.6,417.8
		C349.6,417.8,349.6,417.8,349.6,417.8z"/>
	<path class="st20" d="M349.9,417.7c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0c0,0.1,0,0.2,0,0.2C349.9,417.8,349.9,417.8,349.9,417.7z"/>
	<path class="st20" d="M349.5,417.6C349.5,417.6,349.5,417.6,349.5,417.6C349.5,417.5,349.5,417.5,349.5,417.6c-0.1,0-0.1,0-0.2,0
		c0,0,0,0,0,0C349.4,417.6,349.4,417.6,349.5,417.6z"/>
	<path class="st20" d="M350,417.6C350,417.6,350,417.6,350,417.6c0-0.1-0.1-0.1-0.1-0.1C349.9,417.6,349.9,417.6,350,417.6
		L350,417.6C350,417.7,350,417.6,350,417.6z"/>
	<path class="st20" d="M349.3,417.4C349.3,417.4,349.3,417.4,349.3,417.4c0.1,0,0.2,0,0.2,0c0,0,0,0,0,0
		C349.5,417.2,349.4,417.3,349.3,417.4z"/>
	<path class="st20" d="M349.9,417.3C349.9,417.3,349.9,417.4,349.9,417.3C349.9,417.4,349.9,417.4,349.9,417.3
		C349.9,417.4,349.9,417.4,349.9,417.3C349.9,417.4,349.9,417.4,349.9,417.3C349.9,417.3,349.9,417.3,349.9,417.3z"/>
	<path class="st20" d="M350,417.4c0.1,0,0-0.2,0-0.2C349.9,417.2,350,417.3,350,417.4z"/>
	<path class="st20" d="M349.4,417.2c0,0-0.1-0.1-0.1-0.1c0,0.2,0,0.2,0,0.2C349.3,417.3,349.4,417.2,349.4,417.2z"/>
	<path class="st20" d="M349.8,417.1c0,0.1,0,0.1,0,0.2c0,0,0,0,0.1,0C349.8,417.2,349.8,417.1,349.8,417.1z"/>
	<path class="st20" d="M349.5,417.2c0,0,0,0,0.1,0.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.2C349.6,417.1,349.6,417.1,349.5,417.2
		C349.5,417.2,349.5,417.2,349.5,417.2z"/>
	<path class="st20" d="M350,417.1c0,0-0.1,0-0.1,0C349.8,417.1,349.9,417.1,350,417.1C349.9,417.1,350,417.1,350,417.1
		C350,417.1,350,417.1,350,417.1z"/>
	<path class="st20" d="M349.5,417c0,0-0.2,0-0.2,0.1c0,0,0,0,0.1,0C349.5,417.1,349.5,417.1,349.5,417z"/>
	<path class="st20" d="M349.4,416.9c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0C349.5,416.8,349.4,416.8,349.4,416.9
		C349.3,416.9,349.4,416.9,349.4,416.9z"/>
	<path class="st20" d="M349.9,416.8C349.9,416.8,349.9,416.8,349.9,416.8C349.9,416.9,349.9,416.9,349.9,416.8
		C349.9,416.9,349.9,416.9,349.9,416.8C349.9,416.9,349.9,416.9,349.9,416.8C349.9,416.9,349.9,416.9,349.9,416.8
		C349.9,416.9,349.9,416.8,349.9,416.8z"/>
	<path class="st20" d="M349.9,416.5C349.9,416.5,349.9,416.5,349.9,416.5C349.8,416.5,349.8,416.5,349.9,416.5
		C349.9,416.5,349.9,416.5,349.9,416.5C349.9,416.5,349.9,416.5,349.9,416.5C349.9,416.5,349.9,416.5,349.9,416.5
		C349.9,416.5,349.9,416.5,349.9,416.5z"/>
	<path class="st20" d="M349.4,416.8C349.4,416.8,349.4,416.7,349.4,416.8C349.3,416.7,349.3,416.7,349.4,416.8
		C349.3,416.8,349.3,416.8,349.4,416.8C349.3,416.8,349.3,416.8,349.4,416.8z"/>
	<path class="st20" d="M349.9,416.7C349.9,416.8,349.9,416.8,349.9,416.7C350,416.8,350,416.8,349.9,416.7
		C350,416.8,350,416.7,349.9,416.7C350,416.7,350,416.7,349.9,416.7C349.9,416.7,349.9,416.7,349.9,416.7z"/>
	<path class="st20" d="M349.5,416.7C349.5,416.7,349.5,416.7,349.5,416.7C349.5,416.8,349.6,416.8,349.5,416.7
		c0.1,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1C349.6,416.6,349.5,416.7,349.5,416.7z"/>
	<path class="st20" d="M349.8,416.7c0,0,0,0.1,0,0.1C349.8,416.8,349.8,416.8,349.8,416.7C349.8,416.7,349.8,416.7,349.8,416.7z"/>
	<path class="st20" d="M349.5,416.6C349.5,416.6,349.6,416.6,349.5,416.6c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0.1,0
		C349.5,416.7,349.5,416.6,349.5,416.6z"/>
	<path class="st20" d="M349.6,416.2c-0.1,0-0.1,0-0.2,0c0,0,0,0,0,0c0,0,0,0,0,0C349.5,416.3,349.5,416.2,349.6,416.2
		C349.6,416.2,349.6,416.2,349.6,416.2z"/>
	<path class="st20" d="M349.9,416.3C349.9,416.3,349.9,416.3,349.9,416.3C349.9,416.3,349.9,416.3,349.9,416.3
		c0-0.1-0.1-0.1-0.1-0.1c0,0,0,0,0,0C349.8,416.3,349.8,416.3,349.9,416.3z"/>
	<path class="st20" d="M349.9,416.6c0,0-0.1,0-0.1,0c0,0,0,0,0,0C349.8,416.6,349.9,416.7,349.9,416.6
		C349.9,416.7,349.9,416.7,349.9,416.6C349.9,416.6,349.9,416.6,349.9,416.6z"/>
	<path class="st20" d="M349.4,416.5c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0C349.5,416.4,349.5,416.4,349.4,416.5
		C349.4,416.5,349.4,416.5,349.4,416.5z"/>
	<path class="st20" d="M349.4,416.3c0,0,0,0.1,0,0.1C349.4,416.4,349.4,416.4,349.4,416.3C349.4,416.3,349.4,416.3,349.4,416.3
		C349.4,416.3,349.4,416.3,349.4,416.3z"/>
	<path class="st20" d="M349.6,416.2C349.6,416.2,349.6,416.2,349.6,416.2C349.6,416.3,349.6,416.3,349.6,416.2c0,0.1,0,0.1,0,0.1
		C349.7,416.3,349.7,416.3,349.6,416.2z"/>
	<path class="st20" d="M349.8,416.3C349.7,416.4,349.8,416.4,349.8,416.3C349.8,416.4,349.8,416.4,349.8,416.3
		C349.9,416.4,349.9,416.4,349.8,416.3C349.9,416.4,349.8,416.4,349.8,416.3C349.8,416.3,349.8,416.3,349.8,416.3z"/>
	<path class="st20" d="M350,416.4C349.9,416.4,350,416.4,350,416.4C349.9,416.3,349.9,416.3,350,416.4
		C349.9,416.4,349.9,416.4,350,416.4C349.9,416.4,349.9,416.4,350,416.4z"/>
	<path class="st20" d="M349.8,415.9c0,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0C350,415.9,349.9,415.9,349.8,415.9
		C349.9,415.8,349.9,415.8,349.8,415.9C349.8,415.9,349.8,415.9,349.8,415.9z"/>
	<path class="st20" d="M349.5,415.9c0,0,0,0-0.1-0.1c0,0-0.1,0.1-0.1,0.1C349.5,416,349.5,416,349.5,415.9
		C349.5,415.9,349.5,415.9,349.5,415.9z"/>
	<path class="st20" d="M349.2,416c0,0,0.1-0.1,0.1-0.2c0,0,0,0-0.1,0C349.2,415.9,349.2,415.9,349.2,416L349.2,416z"/>
	<path class="st20" d="M350,415.9c0-0.1,0-0.1-0.1-0.1C350,415.9,350,415.9,350,415.9C350,415.9,350,415.9,350,415.9z"/>
	<path class="st20" d="M349.6,415.9c0,0,0-0.1,0-0.1c0,0-0.1,0-0.1,0C349.5,415.8,349.5,415.8,349.6,415.9
		C349.6,415.9,349.6,415.9,349.6,415.9z"/>
	<path class="st20" d="M349.9,415.7C349.9,415.7,349.8,415.7,349.9,415.7C349.8,415.7,349.8,415.7,349.9,415.7
		c-0.1,0-0.1,0.1-0.1,0.1C349.9,415.8,349.9,415.8,349.9,415.7z"/>
	<path class="st20" d="M349.7,415.4c-0.1,0-0.2,0-0.3,0.1c0,0,0,0.1,0,0.1v0c0,0,0.1,0,0.2-0.1c0,0,0.1,0,0.1,0
		C349.8,415.5,349.8,415.5,349.7,415.4z"/>
	<path class="st21" d="M349,419.6C349,419.6,349,419.6,349,419.6c0,0,0,0.1,0,0.2c0,0,0,0,0,0c0,0,0.1,0,0.2-0.1c0,0,0,0,0,0
		c0,0,0,0,0,0C349.1,419.7,349,419.6,349,419.6z"/>
	<path class="st21" d="M349.2,419.8C349.2,419.8,349.2,419.8,349.2,419.8C349.2,419.8,349.2,419.8,349.2,419.8c0,0-0.1,0-0.1,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0C349.2,419.9,349.2,419.8,349.2,419.8C349.3,419.8,349.2,419.8,349.2,419.8z"/>
	<path class="st21" d="M349.1,420C349.1,420,349.1,420,349.1,420c0,0,0,0.1,0.1,0.1c0,0,0,0,0,0C349.2,420.1,349.1,420,349.1,420
		C349.1,420,349.1,420,349.1,420z"/>
	<path class="st24" d="M343.8,421.8l-0.1-0.2c0,0,0,0,0,0c0,0,0,0,0,0l0.2,0.3l0.1,0l-0.2-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0-0.1c0-0.1-0.1-0.1-0.1-0.1c0,0-0.1,0-0.2-0.1l-0.2,0l0.2,0.6L343.8,421.8z M343.6,421.3
		C343.7,421.3,343.7,421.3,343.6,421.3c0.1,0,0.1,0.1,0.1,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0L343.6,421.3
		L343.6,421.3z"/>
	<polygon class="st24" points="344.2,421.8 344.5,421.8 344.5,421.7 344.2,421.7 344.2,421.5 344.3,421.5 344.3,421.4 344.2,421.4 
		344.1,421.3 344.3,421.3 344.3,421.2 344,421.2 	"/>
	<path class="st24" d="M344.6,421.8l0.1,0l-0.1-0.2l0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1
		c0-0.1-0.1-0.1-0.1-0.1c0,0-0.1,0-0.2,0l-0.2,0L344.6,421.8z M344.6,421.3C344.6,421.3,344.7,421.3,344.6,421.3
		C344.7,421.3,344.7,421.3,344.6,421.3c0.1,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0
		L344.6,421.3L344.6,421.3z"/>
	<path class="st24" d="M345.1,421.7c0,0,0.1,0,0.2,0c0.1,0,0.1,0,0.1,0c0,0,0-0.1,0-0.1l-0.2-0.4l-0.1,0l0.2,0.4c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0c0,0-0.1,0-0.1-0.1l-0.2-0.4l-0.1,0l0.2,0.4C345.1,421.6,345.1,421.7,345.1,421.7z"/>
	<path class="st24" d="M345.6,421.7l0.2,0c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1c0,0,0-0.1-0.1-0.1
		c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0-0.1-0.1-0.1-0.1-0.1c0,0-0.1,0-0.2,0l-0.2,0L345.6,421.7z
		 M345.8,421.5C345.8,421.5,345.8,421.5,345.8,421.5c0.1,0.1,0.1,0.1,0.1,0.1c0,0,0,0-0.1,0l-0.1,0l-0.1-0.2L345.8,421.5
		C345.7,421.4,345.7,421.4,345.8,421.5z M345.6,421.2c0.1,0,0.1,0,0.1,0.1c0,0,0,0,0,0.1c0,0,0,0-0.1,0l0,0L345.6,421.2L345.6,421.2
		z"/>
	<polygon class="st24" points="346.4,421.7 346.4,421.6 346.2,421.6 346,421.1 345.9,421.1 346.1,421.7 	"/>
	<polygon class="st24" points="346.5,421.6 346.6,421.6 346.4,421.1 346.3,421.1 	"/>
	<path class="st24" d="M346.7,421.5C346.7,421.5,346.7,421.5,346.7,421.5c0,0.1,0.1,0.1,0.1,0.1c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0
		c0,0,0.1,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1l0-0.1l-0.1,0l0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0
		l-0.1-0.3c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1l0,0l0.1,0l0,0c0,0,0,0,0-0.1c0,0,0,0-0.1-0.1c0,0,0,0-0.1,0
		c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0.1L346.7,421.5z"/>
	<path class="st24" d="M347.2,421.6l0.1,0l0-0.1l0.1,0l0.1,0.1l0.1,0l-0.4-0.6l-0.2,0L347.2,421.6z M347.2,421.2l0.1,0.3l-0.1,0
		L347.2,421.2L347.2,421.2z"/>
	<polygon class="st24" points="361.3,421.3 361.4,421.3 361.4,421.2 361.1,421.2 361,421.3 361.1,421.3 360.9,421.8 361,421.8 	"/>
	<path class="st24" d="M360.8,421.6C360.8,421.6,360.8,421.6,360.8,421.6c0-0.1,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0.1,0c0,0,0,0,0-0.1c0,0,0,0,0,0s0,0,0,0
		c0,0,0,0-0.1,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.1,0c0,0-0.1,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0-0.1l-0.1,0c0,0,0,0,0,0.1c0,0,0,0,0,0.1c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0S360.7,421.7,360.8,421.6C360.7,421.7,360.7,421.6,360.8,421.6z"/>
	<path class="st24" d="M361.7,421.1L361.7,421.1C361.7,421.1,361.7,421.1,361.7,421.1C361.7,421.1,361.7,421.1,361.7,421.1
		C361.7,421.1,361.7,421.1,361.7,421.1C361.7,421.1,361.7,421.1,361.7,421.1L361.7,421.1l-0.1,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0C361.6,421.2,361.7,421.2,361.7,421.1C361.7,421.2,361.7,421.2,361.7,421.1C361.7,421.2,361.7,421.2,361.7,421.1
		C361.8,421.1,361.8,421.1,361.7,421.1C361.8,421.1,361.8,421.1,361.7,421.1L361.7,421.1L361.7,421.1z"/>
	<path class="st24" d="M361.6,421.2l-0.4,0.6l0.1,0l0.1-0.1l0.1,0l0,0.1l0.1,0l0.2-0.6L361.6,421.2z M361.4,421.6l0.2-0.3h0h0
		L361.4,421.6L361.4,421.6z"/>
	<polygon class="st24" points="359.5,421.1 359.3,421.1 359,421.7 359.1,421.7 	"/>
	<path class="st24" d="M358,421.6C358,421.6,358,421.5,358,421.6c0.1-0.1,0.1-0.1,0.1-0.1s0,0,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0.1,0c0,0,0,0,0-0.1
		c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c-0.1,0-0.1,0-0.2,0.1c0,0-0.1,0.1-0.1,0.1c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1
		c0,0,0,0,0,0c0,0,0,0,0,0C357.9,421.5,357.9,421.5,358,421.6C357.9,421.5,357.9,421.5,358,421.6c-0.1,0-0.1,0-0.1,0c0,0,0,0-0.1,0
		c0,0,0,0,0,0c0,0,0,0,0-0.1l-0.1,0c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0.1,0,0.1,0
		C357.8,421.7,357.9,421.7,358,421.6C357.9,421.6,357.9,421.6,358,421.6z"/>
	<path class="st24" d="M358.6,421.2C358.7,421.2,358.7,421.2,358.6,421.2c0-0.1,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0-0.1,0
		c0,0-0.1,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0.1l-0.2,0.3c0,0,0,0,0,0.1c0,0,0,0,0,0s0,0,0,0c0,0,0,0,0.1,0
		c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0s0,0,0.1,0c0,0,0,0,0-0.1L358.6,421.2z M358.4,421.5C358.3,421.5,358.3,421.5,358.4,421.5
		C358.3,421.6,358.3,421.6,358.4,421.5c-0.1,0.1-0.1,0.1-0.1,0c0,0,0,0,0,0l0.2-0.3c0,0,0,0,0,0c0,0,0,0,0.1,0c0,0,0,0,0,0
		c0,0,0,0,0,0L358.4,421.5z"/>
	<path class="st24" d="M359,421.5l-0.1,0l0,0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0c0,0,0,0,0,0l0.2-0.3c0,0,0,0,0,0
		c0,0,0,0,0.1,0c0,0,0,0,0,0c0,0,0,0,0,0.1l0,0l0.1,0l0,0c0,0,0,0,0-0.1c0,0,0,0,0-0.1c0,0,0,0,0,0c0,0,0,0-0.1,0c0,0,0,0,0,0
		c0,0,0,0-0.1,0c0,0-0.1,0-0.1,0c0,0,0,0-0.1,0c0,0,0,0,0,0.1l-0.2,0.3c0,0,0,0,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0.1,0
		c0,0,0.1,0,0.1,0c0,0,0.1,0,0.1,0c0,0,0,0,0.1,0C358.9,421.6,358.9,421.6,359,421.5L359,421.5z"/>
	<polygon class="st24" points="360,421.7 360,421.6 359.9,421.6 360.1,421.2 360,421.2 359.7,421.7 	"/>
	<path class="st24" d="M359.8,421.1l-0.2,0l-0.4,0.6l0.1,0l0.1-0.1l0.1,0l0,0.1l0.1,0L359.8,421.1z M359.5,421.5l0.2-0.2h0
		L359.5,421.5L359.5,421.5z"/>
	<polygon class="st24" points="360.5,421.2 360.4,421.2 360.1,421.7 360.2,421.7 	"/>
	<path class="st5" d="M355.1,423.9L355.1,423.9L355.1,423.9c0-0.1,0-0.1,0-0.1l-0.4,0c0,0,0.1,0.1,0.1,0.1l0,0v0l0,0.8l-0.1,0
		l-0.4-0.9l-0.5,0l0.1,0.2l0,0v0l0,1.2c0,0,0,0,0,0c0,0.1,0,0.1-0.1,0.1l0.5,0c0,0,0,0,0,0c0,0,0,0,0-0.1l0,0v0l0-0.8l0.1,0l0.4,0.9
		l0.4,0c-0.1-0.1-0.1-0.1-0.1-0.2l0,0v0L355.1,423.9z"/>
	<path class="st5" d="M348.1,424.5L348.1,424.5L348.1,424.5c0.1,0,0.2,0,0.2,0s0,0,0.1-0.1v0l0-0.6c0,0,0,0,0,0c0,0,0-0.1,0-0.1
		c0,0-0.1-0.1-0.2-0.1l0,0l-0.9-0.1c0.1,0.1,0.1,0.2,0.1,0.3l-0.1,1v0c0,0,0,0.1-0.1,0.1c0,0,0,0,0,0l0.5,0.1c0,0,0,0,0,0
		c0,0,0-0.1,0-0.1c0,0,0,0,0,0l0-0.6l0-0.1l0.1,0.1l0.3,0.6h0c0,0,0,0.1,0,0.1c0,0,0,0-0.1,0.1l0.6,0
		C348.2,424.9,348.2,424.7,348.1,424.5z M347.6,424.2L347.6,424.2L347.6,424.2l0-0.4l0,0l0,0l0.2,0l0,0h0c0,0,0,0,0,0c0,0,0,0,0,0.1
		c0,0,0,0,0,0l0,0.2v0l0,0c0,0,0,0,0,0c0,0,0,0-0.1,0v0L347.6,424.2z"/>
	<path class="st5" d="M351.9,423.9L351.9,423.9L351.9,423.9l0.1-0.1l-0.6,0l-0.2,0.8l0,0.1l0-0.1l-0.2-0.8l-0.6,0l0.1,0.2l0,0v0
		l0,1.1v0c0,0.1,0,0.1-0.1,0.2c0,0,0,0,0,0.1l0.5,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1v0v0l0-1l0.1,0l0.3,1.2h0l0.4-1.2l0.1,0l0,1.1v0l0,0
		c0,0.1,0,0.1-0.1,0.2l0.5,0c0,0-0.1-0.1-0.1-0.1l0,0v0L351.9,423.9z"/>
	<path class="st5" d="M357.5,423.8L357.5,423.8c0-0.1,0-0.2,0.1-0.3l-1,0.1c0,0,0,0,0.1,0.1c0,0,0.1,0.1,0.1,0.2v0v0l-0.1,1v0
		c0,0.1-0.1,0.2-0.1,0.3l0.5-0.1c0-0.1-0.1-0.1-0.1-0.1v0l0,0l0-0.2l0,0l0,0l0.3,0l0,0l0,0l0,0.1l0,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0
		c0,0,0,0.1,0,0.1l0.5-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1v0l0,0L357.5,423.8z M357.3,424.6l-0.3,0l0,0l0,0l0.1-0.7l0,0l0,0l0,0l0,0h0
		l0,0L357.3,424.6L357.3,424.6L357.3,424.6z"/>
	<path class="st5" d="M349.9,423.9L349.9,423.9L349.9,423.9c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0-0.1,0-0.2,0h0l-0.7,0h0
		c-0.1,0-0.2,0.1-0.2,0.1l0,0v0l-0.1,1.2c0,0,0,0,0,0c0,0.1,0,0.1,0,0.1c0,0,0.1,0,0.1,0l0.8,0h0c0.1,0,0.1,0,0.2-0.1
		c0,0,0-0.1,0-0.1L349.9,423.9z M349.4,425L349.4,425L349.4,425l-0.2,0v0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1l0-0.8v0l0,0
		c0,0,0,0,0-0.1c0,0,0,0,0.1-0.1h0h0l0.2,0l0,0l0,0c0,0,0,0,0.1,0s0,0,0,0.1v0v0l0,0.8c0,0,0,0,0,0C349.5,424.9,349.5,425,349.4,425
		C349.4,425,349.4,425,349.4,425z"/>
	<path class="st5" d="M353.4,424L353.4,424C353.4,424,353.4,424,353.4,424c0-0.1,0-0.1,0-0.1c0,0,0,0,0-0.1l-1,0
		c0,0,0.1,0.1,0.1,0.2l0,0l0,0l-0.2,1.1v0v0c0,0.1-0.1,0.1-0.1,0.2l0.5,0c0,0,0,0,0,0c0,0,0-0.1,0-0.1v0l0,0l0-0.3l0,0l0,0l0.3,0
		l0,0l0,0l0,0.2v0v0c0,0,0,0.1,0,0.1c0,0,0,0,0,0.1l0.5,0c0,0-0.1-0.1-0.1-0.2c0,0,0,0,0,0L353.4,424z M353.1,424.8h-0.3h0l0,0
		l0.1-0.7l0,0l0,0l0.1,0l0,0l0,0L353.1,424.8L353.1,424.8L353.1,424.8z"/>
	<polygon class="st5" points="352.8,423.6 353.3,423.6 353,423.4 	"/>
	<path class="st5" d="M356,423.9c0-0.1,0-0.1,0.1-0.2h0l-0.5,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1c0,0,0,0,0,0l0,1.1v0l0,0
		c0,0.1,0,0.1-0.1,0.2l0.5,0c0,0-0.1-0.1-0.1-0.2l0,0v0L356,423.9z"/>
	<path class="st24" d="M349.9,424.1l0-0.1v0c0-0.1,0-0.1,0-0.1c0,0,0-0.1-0.1-0.1c-0.1,0-0.1,0-0.2,0h0l-0.7,0h0h0
		c-0.2,0-0.3,0.1-0.2,0.2h0l0,0.2l0,0.9l0,0.1v0v0c0,0.1,0,0.1,0.1,0.2c0,0,0.1,0,0.1,0.1h0h0l0.8,0h0h0c0.1,0,0.2,0,0.2-0.1
		s0-0.1,0.1-0.2l0,0v0l0-0.1L349.9,424.1z M349.7,425.2L349.7,425.2l-0.8,0c0,0-0.1,0-0.1,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0l0.1-1.2v0
		l0,0c0-0.1,0-0.1,0.2-0.1h0l0.7,0h0c0.1,0,0.1,0,0.2,0c0,0,0,0,0,0c0,0,0,0.1,0,0.1v0v0l0,1.1c0,0.1,0,0.1,0,0.1
		C349.8,425.2,349.8,425.2,349.7,425.2z"/>
	<path class="st24" d="M355.2,424.1l0-0.2c0,0,0,0,0,0c0-0.1,0-0.1,0.1-0.1l0-0.1l-0.1,0l-0.6,0l-0.1,0l0,0c0,0.1,0.1,0.1,0.1,0.2
		c0,0,0,0,0,0l0,0.2l0,0.4l-0.2-0.4l-0.1-0.4l0,0h0l-0.6,0h-0.1l0,0l0.1,0.2l0,0.1l0,0.9l0,0.1v0v0c0,0,0,0.1-0.1,0.2l0,0.1l0.1,0
		l0.6,0l0.1,0l-0.1-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0,0l0-0.1l0-0.5l0.2,0.5l0.1,0.3l0,0h0l0.6,0l0.1,0l-0.1-0.1
		c-0.1-0.1-0.1-0.1-0.1-0.2l0-0.1L355.2,424.1z M355.2,425.1L355.2,425.1L355.2,425.1c0,0,0,0.1,0.1,0.2l-0.4,0l-0.4-0.9l-0.1,0
		l0,0.8v0l0,0c0,0,0,0,0,0.1c0,0,0,0,0,0l-0.5,0c0,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0l0-1.2v0l0,0l-0.1-0.2l0.5,0l0.4,0.9l0.1,0l0-0.8v0
		l0,0c0-0.1,0-0.1-0.1-0.1l0.4,0c0,0,0,0.1,0,0.1v0v0L355.2,425.1z"/>
	<path class="st24" d="M357.6,424l0-0.1v0c0-0.1,0-0.2,0.1-0.3l0,0l-0.1,0l-1.1,0.1l0,0l0,0c0,0.1,0.1,0.1,0.1,0.1c0,0,0,0.1,0,0.2
		c0,0,0,0,0,0l0,0.1l-0.1,0.8v0c0,0,0,0,0,0.1c0,0.1-0.1,0.2-0.1,0.3l0,0.1l0.1,0l0.6-0.1l0.1,0l0,0c-0.1-0.1-0.1-0.1-0.1-0.2l0-0.1
		l0-0.1l0.3,0l0,0.1l0,0.1l0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0-0.1,0.1l0,0.1l0.1,0l0.6-0.1l0.1,0l-0.1,0c0,0-0.1,0-0.1-0.1
		c0,0,0,0,0,0v0c0,0,0,0,0,0l0-0.2L357.6,424z M357.8,425L357.8,425C357.8,425,357.8,425,357.8,425C357.8,425,357.8,425,357.8,425
		l-0.4,0.1c0,0,0-0.1,0-0.1c0,0,0,0,0,0c0,0,0,0,0,0l0,0l0,0l0-0.1l0,0l0,0l-0.3,0l0,0l0,0l0,0.2l0,0v0c0,0,0,0.1,0.1,0.1l-0.5,0.1
		c0.1-0.1,0.1-0.2,0.1-0.3v0l0.1-1v0v0c0-0.1,0-0.2-0.1-0.2c0,0,0,0-0.1-0.1l1-0.1c0,0.1-0.1,0.2-0.1,0.3v0L357.8,425L357.8,425z"/>
	<path class="st24" d="M348.1,424.5c0,0,0.1,0,0.1,0c0.1,0,0.1-0.1,0.1-0.1c0,0,0,0,0,0l0-0.3l0-0.3v0v0c0-0.1,0-0.1-0.1-0.1
		s-0.1-0.1-0.2-0.1l0,0h0l-1-0.1l-0.1,0l0,0c0.1,0.1,0.1,0.3,0.1,0.3l0,0.1l-0.1,0.9l0,0.1v0c0,0,0,0.1,0,0.1c0,0-0.1,0.1-0.1,0.1
		l-0.1,0l0.1,0l0.6,0.1l0.1,0l0-0.1c0,0-0.1-0.1-0.1-0.1c0,0,0,0,0-0.1v0l0,0l0-0.4l0.2,0.4l0,0.1h0c0,0,0,0,0,0c0,0,0,0-0.1,0.1
		l-0.1,0.1l0.1,0l0.7,0.1l0.1,0l-0.1-0.1c-0.1-0.1-0.1-0.2-0.2-0.2C348.3,424.8,348.2,424.6,348.1,424.5z M347.9,425.1
		C347.9,425.1,348,425.1,347.9,425.1c0.1-0.1,0.1-0.1,0.1-0.1h0l-0.3-0.6l-0.1-0.1l0,0.1l0,0.6c0,0,0,0,0,0c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0l-0.5-0.1c0,0,0,0,0,0c0,0,0.1-0.1,0.1-0.1v0l0.1-1c0-0.1,0-0.2-0.1-0.3l0.9,0.1l0,0c0.1,0,0.1,0,0.2,0.1
		c0,0,0,0.1,0,0.1c0,0,0,0,0,0l0,0.6v0c0,0.1,0,0.1-0.1,0.1s-0.1,0-0.2,0l-0.1,0l0,0.1c0.1,0.2,0.2,0.4,0.4,0.7L347.9,425.1z"/>
	<path class="st24" d="M352,424l0.1-0.2l0,0l-0.1,0l-0.6,0l0,0l0,0l-0.1,0.3l-0.1,0.4l-0.1-0.4l-0.1-0.3l0,0l0,0l-0.7,0l0,0l0,0
		l0.1,0.3l0,0.1l0,0.9l0,0.1v0c0,0.1,0,0.1,0,0.1c0,0-0.1,0.1-0.1,0.1l0,0l0.1,0l0.6,0l0.1,0l0-0.1c0,0,0,0-0.1-0.1c0,0,0,0,0-0.1
		c0,0,0,0,0,0l0-0.1l0-0.7l0.2,0.7l0.1,0.3l0,0l0,0l0,0l0,0l0,0l0.1-0.3l0.2-0.7l0,0.7l0,0.1c0,0.1-0.1,0.1-0.1,0.2l-0.1,0.1l0.1,0
		l0.6,0l0.1,0l0-0.1c0-0.1-0.1-0.1-0.1-0.2l0-0.2l0-0.9L352,424z M351.9,425.2c0,0.1,0,0.1,0.1,0.1l-0.5,0c0,0,0.1-0.1,0.1-0.2l0,0
		v0l0-1.1l-0.1,0l-0.4,1.2h0l-0.3-1.2l-0.1,0l0,1v0v0c0,0.1,0,0.1,0,0.1c0,0,0,0,0,0l-0.5,0c0,0,0,0,0-0.1c0,0,0.1-0.1,0.1-0.2v0
		l0-1.1v0l0,0l-0.1-0.2l0.6,0l0.2,0.8l0,0.1l0-0.1l0.2-0.8l0.6,0l-0.1,0.1l0,0v0L351.9,425.2L351.9,425.2L351.9,425.2z"/>
	<path class="st24" d="M353.5,424L353.5,424L353.5,424C353.5,424,353.5,424,353.5,424C353.5,424,353.5,423.9,353.5,424
		c0-0.1,0.1-0.2,0.1-0.2l0,0l-0.1,0l-1.1,0l-0.1,0l0,0.1c0.1,0.1,0.1,0.1,0.1,0.2l0,0.1l-0.2,0.9l0,0.1h0c0,0.1-0.1,0.1-0.1,0.2
		l-0.1,0.1l0.1,0l0.6,0l0.1,0l-0.1-0.1c0,0,0,0,0,0c0,0,0,0,0-0.1l0,0l0-0.2l0,0l0.3,0l0,0l0,0.1v0c0,0,0,0,0,0.1c0,0,0,0.1-0.1,0.1
		l0,0l0.1,0l0.7,0l0.1,0l-0.1-0.1c-0.1,0-0.1-0.1-0.1-0.2v0v0l0-0.1L353.5,424L353.5,424z M353.6,425.1
		C353.6,425.1,353.6,425.1,353.6,425.1c0,0.1,0,0.2,0.1,0.2l-0.5,0c0,0,0,0,0-0.1c0,0,0-0.1,0-0.1v0v0l0-0.2l0,0l0,0l-0.3,0l0,0l0,0
		l0,0.3l0,0v0c0,0,0,0,0,0.1c0,0,0,0,0,0l-0.5,0c0.1,0,0.1-0.1,0.1-0.2v0v0l0.2-1.1l0,0l0,0c0-0.1,0-0.1-0.1-0.2l1,0c0,0,0,0,0,0.1
		c0,0,0,0,0,0.1c0,0,0,0,0,0.1h0L353.6,425.1z"/>
	<path class="st24" d="M353.1,423.4L353.1,423.4L353.1,423.4l-0.4,0.2l-0.1,0.1l0.1,0l0.7,0l0.1,0l-0.1-0.1L353.1,423.4z
		 M352.8,423.6l0.2-0.2l0.2,0.2L352.8,423.6z"/>
	<path class="st24" d="M356.1,423.9c0,0,0-0.1,0.1-0.2l0.1-0.1l-0.1,0l-0.6,0l-0.1,0l0.1,0.1c0,0,0.1,0.1,0.1,0.1s0,0,0,0.1v0l0,0.2
		l0,0.9l0,0.1c0,0.1,0,0.1-0.1,0.2l-0.1,0.1l0.1,0l0.7,0l0.1,0l0,0c-0.1-0.1-0.1-0.1-0.1-0.2l0-0.1l-0.1-0.9L356.1,423.9z
		 M356.1,425.1L356.1,425.1L356.1,425.1c0,0.1,0.1,0.1,0.1,0.2l-0.5,0c0,0,0-0.1,0.1-0.2l0,0v0l0-1.1c0,0,0,0,0,0c0-0.1,0-0.1,0-0.1
		c0,0,0,0,0,0l0.5,0h0c0,0.1-0.1,0.1-0.1,0.2L356.1,425.1z"/>
	<path class="st24" d="M353.1,424L353.1,424L353.1,424l-0.1,0l0,0l0,0l-0.1,0.7l0,0h0h0.3h0l0,0L353.1,424z M352.9,424.7l0.1-0.6
		l0,0l0,0l0,0l0.1,0.6H352.9z"/>
	<path class="st24" d="M347.9,424.2L347.9,424.2C347.9,424.2,347.9,424.2,347.9,424.2C347.9,424.2,348,424.2,347.9,424.2
		L347.9,424.2L347.9,424.2l0.1-0.3c0,0,0,0,0,0c0,0,0-0.1,0-0.1c0,0,0,0,0,0h0l0,0l-0.2,0l0,0l0,0l0,0.3l0,0l0,0L347.9,424.2z
		 M347.7,424l0-0.1l0.2,0l0,0c0,0,0,0,0,0c0,0,0,0,0,0v0l0,0.1l0,0.1c0,0,0,0,0,0c0,0,0,0,0,0h0v0l-0.2,0L347.7,424z"/>
	<path class="st24" d="M349.5,424.9C349.5,424.9,349.5,424.9,349.5,424.9l0-0.8v0v0c0,0,0-0.1,0-0.1s0,0-0.1,0l0,0l0,0l-0.2,0h0h0
		c0,0-0.1,0-0.1,0.1c0,0,0,0.1,0,0.1l0,0v0l0,0.8c0,0,0,0.1,0,0.1c0,0,0,0,0,0c0,0,0,0,0,0v0l0.2,0h0h0c0,0,0.1,0,0.1,0
		C349.5,425,349.5,424.9,349.5,424.9z M349.2,424.1C349.2,424.1,349.2,424.1,349.2,424.1C349.2,424,349.2,424,349.2,424.1
		C349.2,424,349.2,424,349.2,424.1L349.2,424.1l0.2-0.1c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0,0l0,0.8v0v0c0,0,0,0.1,0,0.1
		c0,0,0,0,0,0h0l-0.2,0h0h0c0,0,0,0,0,0c0,0,0,0,0,0c0,0,0,0,0-0.1L349.2,424.1z"/>
	<path class="st24" d="M357.3,424.5l-0.2-0.6l0,0h0l0,0l0,0l0,0l0,0l-0.1,0.7l0,0l0,0L357.3,424.5L357.3,424.5L357.3,424.5z
		 M357.1,424L357.1,424L357.1,424l0.1,0.5l-0.2,0L357.1,424z"/>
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
