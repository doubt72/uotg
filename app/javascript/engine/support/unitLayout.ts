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
  const corner = 4
  return [
    "M", x+corner, y,
    "L", x+80-corner, y, "A", corner, corner, 0, 0, 1, x+80, y+corner,
    "L", x+80, y+12.8, "L", x, y+12.8, "L", x, y+corner,
    "A", corner, corner, 0, 0, 1, x+corner, y,
  ].join(" ")
}

export function nameBackgroundStyle(counter: Counter): SVGStyle {
  const unit = counter.unit
  let fill = clearColor
  if (unit.isDisrupted) {
    fill = unit.style.stroke !== "#000" ? "#FFF" : counterRed()
  }
  return { fill }
}

export function nameLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const name = unit.name
  let size = 9
  if (unit.smallName > 0) { size = 8.25 }
  if (unit.smallName > 1) { size = 7.825 }
  if (unit.smallName > 2) { size = 7.4 }
  if (unit.smallName > 3) { size = 6.85 }
  if (unit.smallName > 3) { size = 6.4 }
  const y = counter.y + 5.875 + size/2
  let fill = unit.style.stroke
  if (unit.isDisrupted) {
    fill = unit.style.stroke === "#000" ? "#FFF" : counterRedText()
  }
  return { x: counter.x + 5, y, size, name, style: { fill } }
}

export function unitIconElement(counter: Counter): React.JSX.Element | false {
  if (!counter.hasUnit || !counter.marker.icon) { return false }
  const unit = counter.unit

  return iconSVG(unit, unit.style, new Coordinate(21, 21), 38)
}

export function strengthLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  let loc = new Coordinate(counter.x + 12, counter.y + 40)
  let color = clearColor
  const fillColor = clearColor
  const textColor = counter.unit.style.stroke as string
  if (unit.armored) {
    color = textColor
    loc = new Coordinate(counter.x + 11, counter.y + 40)
  }
  const path = circlePath(loc, 7.5)
  return {
    x: loc.x, y: loc.y + 5.1, size: 14, value: replaceZero(unit.strength), path,
    style: { fill: fillColor, strokeWidth: 1, stroke: color }, tStyle: { fill: textColor }
  }
}

export function attackLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const x = unit.shock > 0 ? 5 : 0
  const loc = new Coordinate(counter.x + x + 23, counter.y + 67)
  const color = clearColor
  const fillColor = clearColor
  const textColor = counter.unit.style.stroke as string
  let value = `${counter.unit.attack}`
  if (counter.unit.shock > 0) {
    value += `+${counter.unit.shock}`
  }
  if (counter.unit.attack == 0) {
    value = "-"
  }
  return {
    x: loc.x, y: loc.y + 5.1, size: 18, value: replaceZero(value),
    style: { fill: fillColor, strokeWidth: 1, stroke: color }, tStyle: { fill: textColor }
  }
}

export function moveLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const x = unit.shock > 0 ? 5 : 0
  const loc = new Coordinate(counter.x + x + 57, counter.y + 67)
  const counterColor = counter.unit.style.stroke as string
  let color = clearColor
  let fillColor = clearColor
  const textColor = unit.style.stroke as string
  let value = `${unit.movement}`
  const path = circlePath(new Coordinate(loc.x - 14.5, loc.y - 1), 2.5)
  if (unit.movement == 0) {
    value = unit.airMobileMovement ? `${unit.airMobileMovement}` : "-"
  }
  if (unit.organicTransport) {
    value += "*"
  } else if (unit.transportMovement) {
    value += "+"
  }
  if (unit.airMobileMovement) {
    color = counterColor
    fillColor = color
  }
  return {
    x: loc.x, y: loc.y + 5.1, size: 18, value: replaceZero(value), path,
    style: { fill: fillColor, strokeWidth: 1, stroke: color }, tStyle: { fill: textColor }
  }
}

export function extraMoveLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const loc = new Coordinate(counter.x + 63, counter.y + 54)
  const counterColor = unit.style.stroke as string
  const color = clearColor
  const fillColor = clearColor
  let textColor = clearColor
  let value = 0
  const path = circlePath(new Coordinate(loc.x - 20.5, loc.y), 2)
  if (unit.organicTransport && unit.airMobileMovement) {
    textColor = counterColor
    value = unit.airMobileMovement
  }
  return {
    x: loc.x, y: loc.y + 5.1, size: 10, value: replaceZero(value), path,
    style: { fill: fillColor, strokeWidth: 1, stroke: color }, tStyle: { fill: textColor }
  }
}

export function rangeLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  let loc = new Coordinate(counter.x + 69, counter.y + 40)
  const counterColor = unit.style.stroke as string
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
  if (unit.airDefenseRange > 0) {
    range = unit.airDefenseRange
    color = counterColor
    textColor = color
  }
  if (unit.commandRange > 0) {
    range = unit.commandRange
    color = counterColor
    textColor = color
    loc = new Coordinate(counter.x + 69, counter.y + 42)
  }
  if (unit.supplyRange > 0) {
    range = unit.supplyRange
    color = counterColor
    textColor = color
    loc = new Coordinate(counter.x + 69, counter.y + 42)
  }
  let value: string | number = range
  if (range >= 99) {
    value = "∞"
    y = -0.75
  } else if (range > 9) {
    size = 9
    y = -2
  }
  const path = hexPath(loc, 8.5, true)
  return {
    x: loc.x, y: loc.y + y + 5.1, size, value: replaceZero(value), path,
    tStyle: { fill: textColor }, style: { fill: fillColor, strokeWidth: 1, stroke: color },
  }
}

export function powerLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const loc = new Coordinate(counter.x + 69, counter.y + 22)
  const counterColor = unit.style.stroke as string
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
      path = circlePath(new Coordinate(loc.x - 8, loc.y), 2)
      color = counterColor
      fillColor = color
    }
  }
  if (unit.airDefenseStrength > 0) {
    range = unit.airDefenseStrength
    path = circlePath(new Coordinate(loc.x - 8, loc.y), 2)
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
    value = "∞"
    y = -0.75
  } else if (range > 9) {
    size = 9
    y = -2
  }
  return {
    x: loc.x, y: loc.y + y + 5.1, size, value: replaceZero(value), path,
    tStyle: { fill: textColor }, style: { fill: fillColor, strokeWidth: 1, stroke: color },
  }
}

export function capabilityLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasUnit) { return false }
  const unit = counter.unit
  const loc = new Coordinate(counter.x + 62, counter.y + 40)
  const counterColor = unit.style.stroke as string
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
    tStyle: { fill: textColor }, style: { fill: fillColor, strokeWidth: 1, stroke: color },
  }
}

export function tempStatsLayout(counter: Counter): CounterLayout[] | false {
  if (!counter.hasUnit) { return false }
  const rc: CounterLayout[] = []
  const unit = counter.unit
  const offset = 20
  if (unit.commandBonus > 0) {
    let y = 0
    const loc = new Coordinate(counter.x + 11, counter.y + 23)
    const path = circlePath(loc, 9)
    let size = 14
    if (unit.commandBonus > 9) {
      size = 9
      y = -2
    }
    rc.push({
      x: loc.x, y: loc.y + 5.1, size, value: replaceZero(unit.commandBonus), path,
      style: { fill: counterGreen(), strokeWidth: 1, stroke: "#FFF" }, tStyle: { fill: "#FFF" }
    })
  }
  if (unit.spareSupply > 0) {
    let x = 0
    let y = 0
    if (unit.commandBonus > 0) { x += offset }
    const loc = new Coordinate(counter.x + 11 + x, counter.y + 23)
    const path = circlePath(loc, 9)
    let size = 14
    if (unit.spareSupply > 9) {
      size = 9
      y = -2
    }
    rc.push({
      x: loc.x, y: loc.y + y + 5.1, size, value: replaceZero(unit.spareSupply), path,
      style: { fill: "#FFF", strokeWidth: 1, stroke: "#000" }, tStyle: { fill: "#000" }
    })
  }
  if (unit.fatigue > 0) {
    let x = 0
    let y = 0
    if (unit.commandBonus > 0) { x += offset }
    if (unit.spareSupply > 0) { x += offset }
    const loc = new Coordinate(counter.x + 11 + x, counter.y + 23)
    const path = circlePath(loc, 9)
    let size = 14
    if (unit.fatigue > 9) {
      size = 9
      y = -2
    }
    rc.push({
      x: loc.x, y: loc.y + y + 5.1, size, value: replaceZero(unit.fatigue), path,
      style: { fill: counterRed(), strokeWidth: 1, stroke: "#FFF" }, tStyle: { fill: "#FFF" }
    })
  }
  return rc
}
