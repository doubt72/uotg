import { CircleLayout, CounterLayout, MarkerLayout, roundedRectangle, TextLayout, weatherBackgrounds } from "../../utilities/graphics"
import Counter from "../Counter"
import { replaceZero } from "./unitLayout"

export function markerLayout(counter: Counter): MarkerLayout[] | false {
  if (!counter.hasMarker || counter.marker.type === "Initiative") { return false }
  const texts: MarkerLayout[] = []
  const marker = counter.marker
  let text: string = marker.type
  let y = counter.y + 25
  let size = 22
  if (marker.type === "Weather") {
    y += 18
    size = 15
  }
  if (marker.type === "Conditions") {
    y += 2
    size = 16
  }
  if (marker.type === "Conditions") {
    const colors = weatherBackgrounds(marker, counter.map)
    const x = counter.x + 40
    y = counter.y + 40
    texts.push({
      path: roundedRectangle(x-32, y-32, 64, 30, 5), style: { fill: colors.sky },
      text: {
        size, value: marker.value as string, x, y: y - 12, style: { fill: colors.skyText }
      }
    })
    texts.push({
      path: roundedRectangle(x-32, y+2, 64, 30, 5), style: { fill: colors.ground },
      text: {
        size, value: marker.value2 as string, x, y: y + 22,
        style: { fill: colors.groundText }
      }
    })
  } else if (["Command Bonus", "Spare Supply", "Fatigue"].includes(marker.type)) {
    const x = counter.x + 40
    let text2 = "supply"
    text = `+${marker.value}`
    if (marker.type === "Command Bonus") { text2 = "attack" }
    if (marker.type === "Fatigue") {
      text2 = "fatigue"
      text = `-${marker.value}`
    }
    size = 20
    y -= 6.5
    texts.push({
      text: { size, value: replaceZero(text), x: x - 3, y, style: { fill: "#000" } }
    })
    y = 69
    texts.push({
      path: roundedRectangle(x-36, y-7, 72, 14, 3), style: { fill: "#DDD" },
      text: {
        size: 11.5, value: replaceZero(text2), x, y: y + 3, style: { fill: "#000" }
      }
    })
  } else {
    texts.push({
      text: { size, value: replaceZero(text), x: counter.x + 40, y, style: { fill: "#000" } }
    })
  }
  return texts
}

export function markerIconLayout(counter: Counter): CounterLayout | false {
  if (!counter.hasMarker || !counter.marker.icon) { return false }

  const marker = counter.marker
  let icon = marker.icon
  const x = counter.x + marker.xIcon
  const y = counter.y + marker.yIcon
  const size = marker.iconSize
  return {
    x: x, y: y, size: size, icon: icon
  }
}

export function turnLayout(counter: Counter): CircleLayout[] | false {
  if (!counter.marker.isMarker || counter.marker.type !== "Turn" ) { return false }
  return [
    {
      x: counter.x + 22, y: counter.y + 50, r: 16,
      style: {
        fill: `url(#faction-${counter.marker.value})`, strokeWidth: 1, stroke: "#000"
      }
    },
    {
      x: counter.x + 58, y: counter.y + 50, r: 16,
      style: {
        fill: `url(#faction-${counter.marker.value2})`, strokeWidth: 1, stroke: "#000"
      }
    }
  ]
}
