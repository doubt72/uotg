import {
  baseCounterPath, clearColor, factionColorLookup, selectColor, selectLastColor, selectSupportColor,
  selectTargetColor, SVGStyle,
} from "../../utilities/graphics"
import Counter from "../Counter"

export function counterPath(counter: Counter, xOffset: number = 0, yOffset: number = 0): string {
  return baseCounterPath(counter.x + xOffset, counter.y + yOffset)
}

export function counterColor(counter: Counter): string {
  if (counter.hasMarker) {
    const marker = counter.marker
    if (counter.marker.type === "Initiative") {
      return factionColorLookup(marker.value as string)
    } else if ("Turn" === marker.type) {
      return "#DFDFDF"
    }
  }
  if (counter.hasUnit) { return counter.unit.counterStyle.fill as string }
  return "#FFF"
}

export function counterStyle(counter: Counter): SVGStyle {
  return { fill: counterColor(counter) }
}

export function counterOutlineStyle(counter: Counter, smoke: boolean = false): SVGStyle {
  const color = clearColor
  if (counter.hasMarker && counter.marker.type === "Turn") {
    return { fill: color, stroke: "black", strokeWidth: 1.5 }
  }
  if (counter.hasMarker) {
    return { fill: color, stroke: "black", strokeWidth: 1.5 }
  }
  if (counter.unit.selected) {
    return { fill: color, stroke: smoke ? "white" : selectColor(), strokeWidth: 4 }
  } else if (counter.unit.selectedTarget) {
    return { fill: color, stroke: selectTargetColor(), strokeWidth: 4 }
  } else if (counter.unit.selectedSupport) {
    return { fill: color, stroke: selectSupportColor(), strokeWidth: 4 }
  } else if (counter.unit.selectedLast) {
    return { fill: color, stroke: selectLastColor(), strokeWidth: 4 }
  } else {
    return { fill: color, stroke: "black", strokeWidth: 1.5 }
  }
}

export function shadowPath(counter: Counter): string | false {
  if (counter.hideShadow) { return false }
  let angle = 0
  if (counter.map?.rotated) {
    if (counter.hasMarker && [
          "Weather", "Initiative", "Turn",
        ].includes(counter.marker.type)) {
      angle += 90
    }
    if (!counter.hasMarker && !counter.onMap) {
      angle += 90
    }
    angle -= 90
  }
  return counterPath(
    counter,
    -counter.stackOffset * Math.sqrt(2) * Math.cos((angle + 45) / 180 * Math.PI),
    counter.stackOffset * Math.sqrt(2) * Math.sin((angle + 45) / 180 * Math.PI)
  )
}
