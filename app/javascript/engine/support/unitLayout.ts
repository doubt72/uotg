import { iconSVG } from "../../components/utilities/icons"
import { Coordinate } from "../../utilities/commonTypes"
import {
  circlePath, clearColor, counterGreen, CounterLayout, counterRed, counterRedText, hexPath, squarePath, SVGStyle
} from "../../utilities/graphics"
import Counter from "../Counter"

export function replaceZero(text: string | number): string {
  return `${text}`.replaceAll("0", "O")
}

export function nameBackgroundPath(counter: Counter): string {
  const x = counter.x
  const y = counter.y
  const corner = 7
  const height = 18
  return [
    "M", x+corner, y,
    "L", x+80-corner, y, "A", corner, corner, 0, 0, 1, x+80, y+corner,
    "L", x+80, y+height, "L", x, y+height, "L", x, y+corner,
    "A", corner, corner, 0, 0, 1, x+corner, y,
  ].join(" ")
}

export function nameBackgroundStyle(counter: Counter): SVGStyle {
  const unit = counter.unit
  let fill = clearColor
  if (unit.isDisrupted) {
    fill = unit.counterStyle.stroke !== "#000" ? "#FFF" : counterRed()
  }
  return { fill }
}

export function nameLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const name = unit.name
  let size = 16
  if (unit.smallName > 0) { size = 14.4 }
  if (unit.smallName > 1) { size = 12.96 }
  if (unit.smallName > 2) { size = 11.66 }
  if (unit.smallName > 3) { size = 10.5 }
  if (unit.smallName > 4) { size = 9.5 }
  const y = counter.y + 9 + size/2.4
  let fill = unit.counterStyle.stroke
  if (unit.isDisrupted) {
    fill = unit.counterStyle.stroke === "#000" ? "#FFF" : counterRedText()
  }
  return { x: counter.x + 5, y, size, name, style: { fill } }
}

export function unitIconElement(counter: Counter): React.JSX.Element | false {
  if (!counter.hasUnit || !counter.marker.icon) { return false }
  const unit = counter.unit

  return iconSVG(unit, unit.iconStyle, new Coordinate(counter.x + 21, counter.y + 21), 38)
}

export function strengthLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  let loc = new Coordinate(counter.x + 12, counter.y + 40)
  let color = clearColor
  const fillColor = clearColor
  const textColor = counter.unit.counterStyle.stroke as string
  if (unit.armored) {
    color = textColor
    loc = new Coordinate(counter.x + 11, counter.y + 40)
  }
  const path = circlePath(loc, 7.5)
  return {
    x: loc.x, y: loc.y + 5.1, size: 14, value: replaceZero(unit.strength), path,
    style: { fill: fillColor, strokeWidth: 1.33, stroke: color }, tStyle: { fill: textColor }
  }
}

export function attackLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const x = unit.shock > 0 ? 5 : 0
  const loc = new Coordinate(counter.x + x + 23, counter.y + 67)
  const color = clearColor
  const fillColor = clearColor
  const textColor = counter.unit.counterStyle.stroke as string
  let value = `${counter.unit.attack}`
  if (counter.unit.shock > 0) {
    value += `+${counter.unit.shock}`
  }
  if (counter.unit.attack == 0) {
    value = "-"
  }
  return {
    x: loc.x, y: loc.y + 5.1, size: 18, value: replaceZero(value),
    style: { fill: fillColor, strokeWidth: 1.33, stroke: color }, tStyle: { fill: textColor }
  }
}

export function moveLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const x = unit.shock > 0 ? 5 : 0
  const loc = new Coordinate(counter.x + x + 57, counter.y + 67)
  const counterColor = counter.unit.counterStyle.stroke as string
  let color = clearColor
  let fillColor = clearColor
  const textColor = unit.counterStyle.stroke as string
  let value = `${unit.movement}`
  let path = circlePath(new Coordinate(loc.x - 14.5, loc.y - 1), 2.5)
  if (unit.movement == 0) {
    value = "-"
  }
  if (unit.organicTransport) {
    value += "*"
  } else if (unit.transportMovement) {
    value += "+"
  } else if (unit.vehicleMovement) {
    path = circlePath(new Coordinate(loc.x, loc.y - 1.5), 10)
    color = counterColor
  }
  if (unit.aircraft && unit.movement > 0) {
    color = counterColor
    fillColor = color
  }
  return {
    x: loc.x, y: loc.y + 5.1, size: 18, value: replaceZero(value), path,
    style: { fill: fillColor, strokeWidth: 1.33, stroke: color }, tStyle: { fill: textColor }
  }
}

export function extraMoveLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const loc = new Coordinate(counter.x + 69, counter.y + 53)
  const counterColor = unit.counterStyle.stroke as string
  let color = clearColor
  let fillColor = clearColor
  let textColor = clearColor
  let value = 0
  const path = circlePath(new Coordinate(loc.x, loc.y - 7), 2)
  if (unit.organicTransport && unit.airmobileMovement) {
    color = counterColor
    fillColor = color
    textColor = color
    value = unit.airmobileMovement
  }
  return {
    x: loc.x, y: loc.y + 5.1, size: 10, value: replaceZero(value), path,
    style: { fill: fillColor, strokeWidth: 1.33, stroke: color }, tStyle: { fill: textColor }
  }
}

export function rangeLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  let loc = new Coordinate(counter.x + 69, counter.y + 45)
  const counterColor = unit.counterStyle.stroke as string
  let color = clearColor
  const fillColor = clearColor
  let textColor = clearColor
  let range = 0
  let size = 14
  let y = 0
  if (unit.range > 0) {
    range = unit.range
    color = counterColor
    textColor = color
  }
  if (unit.supplyCapable || unit.command > 0) {
    loc = new Coordinate(counter.x + 69, counter.y + 47)
  }
  let value: string | number = range
  if (range >= 99) {
    value = "*"
  } else if (range > 9) {
    size = 9
    y = -2
  }
  const path = hexPath(loc, 8.5, true)
  return {
    x: loc.x, y: loc.y + y + 5.1, size, value: replaceZero(value), path,
    tStyle: { fill: textColor }, style: { fill: fillColor, strokeWidth: 1.33, stroke: color },
  }
}

export function powerLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const loc = new Coordinate(counter.x + 69, counter.y + 27)
  const counterColor = unit.counterStyle.stroke as string
  let color = clearColor
  let fillColor = clearColor
  let textColor = clearColor
  let range = 0
  let size = 14
  let y = 0
  let path = circlePath(loc, 7.5)
  if (unit.rangedAttack > 0) {
    range = unit.rangedAttack
    textColor = counterColor
    if (unit.aircraft) {
      path = circlePath(new Coordinate(loc.x - 8, loc.y - 3), 2)
      color = counterColor
      fillColor = color
    }
  }
  if (unit.airDefenseAttack > 0) {
    range = unit.airDefenseAttack
    path = circlePath(new Coordinate(loc.x - (range > 9 ? 9 : 8), loc.y - 3), 2)
    color = counterColor
    textColor = color
  }
  if (unit.command > 0) {
    range = unit.command
    path = squarePath(loc, 7)
    color = counterColor
    textColor = color
  }
  if (unit.supplyCapable) {
    range = 99
    color = counterColor
    textColor = color
  }
  if (unit.airSupply > 0) {
    range = unit.airSupply
    color = counterColor
    textColor = color
  }
  let value: string | number = range
  if (range >= 99) {
    value = "*"
  } else if (range > 9) {
    size = 9
    y = -2
  }
  return {
    x: loc.x, y: loc.y + y + 5.1, size, value: replaceZero(value), path,
    tStyle: { fill: textColor }, style: { fill: fillColor, strokeWidth: 1.33, stroke: color },
  }
}

export function extraPowerLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const loc = new Coordinate(counter.x + 66, counter.y + 22)
  const counterColor = unit.counterStyle.stroke as string
  let color = clearColor
  let fillColor = clearColor
  let size = 14
  let y = 0
  let path = circlePath(new Coordinate(loc.x - 8, loc.y), 2)
  if (unit.airSupply) {
    color = counterColor
    fillColor = color
  }
  return {
    x: loc.x, y: loc.y + y + 5.1, size, value: "", path,
    tStyle: { fill: clearColor }, style: { fill: fillColor, strokeWidth: 1.33, stroke: color },
  }
}

export function capabilityLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const loc = new Coordinate(counter.x + 62, counter.y + 40)
  const counterColor = unit.counterStyle.stroke as string
  const color = clearColor
  const fillColor = clearColor
  let textColor = clearColor
  let value = ""
  let size = 14
  let y = 0
  const path = hexPath(loc, 8.5, true)
  if (unit.engineerCapable) {
    value = "E"
    textColor = counterColor
  }
  if (unit.reconCapable) {
    value = "R"
    textColor = counterColor
  }
  if (unit.antitankCapable) {
    value = "AT"
    textColor = counterColor
    size = 12
    y = -1
  }
  return {
    x: loc.x, y: loc.y + y + 5.1, size, value: replaceZero(value), path,
    tStyle: { fill: textColor }, style: { fill: fillColor, strokeWidth: 1.33, stroke: color },
  }
}

export function tempStatsLayout(counter: Counter): CounterLayout[] | false {
  if (!counter.hasUnit) { return false }
  const badges: { value: number, color: string, fill: string }[] = []
  const unit = counter.unit
  if (unit.commandBonus > 0) {
    badges.push({ value: unit.commandBonus, color: "#FFF", fill: counterGreen() })
  }
  if (unit.spareSupply > 0) {
    badges.push({ value: unit.spareSupply, color: "#000", fill: "#FFF" })
  }
  if (unit.fatigue > 0) {
    badges.push({ value: unit.fatigue, color: "#FFF", fill: counterRed() })
  }
  if (badges.length === 0) { return false }
  return badges.map((b, i) => {
    let x = 40
    let y = 44
    let width = 24
    let size = 42
    if (badges.length === 2) {
      size = 28
      width = 16
      x = x - width
    }
    let loc = new Coordinate(x + i * (width+1)*2 - 1, y)
    if (badges.length === 3) {
      size = 28
      width = 16
      x = -Math.sin(2*i/3 * Math.PI) * (width/Math.sin(2/3 * Math.PI)+1) + 40
      y = -Math.cos(2*i/3 * Math.PI) * (width/Math.sin(2/3 * Math.PI)+1) + 44
      loc = new Coordinate(x, y)
    }
    if (b.value > 9) { size = size / 14 * 9 }
    const path = circlePath(loc, width)
    return {
      x: loc.x, y: loc.y + size/14*5.1, size, value: replaceZero(b.value), path,
      style: { fill: b.fill, strokeWidth:4/(badges.length + 1), stroke: b.color},
      tStyle: { fill: b.color }
    }
  })
}
