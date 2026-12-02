import { Coordinate } from "../../utilities/commonTypes"
import { HelpLayout, roundedRectangle } from "../../utilities/graphics"
import { coordinateToLabel } from "../../utilities/utilities"
import Hex from "../Hex"

export function hexHelpLayout(
  hex: Hex, loc: Coordinate, max: Coordinate, scale: number
): HelpLayout {
  const text = hexHelpText(hex)
  return mapHelpLayout(loc, max, text, scale)
}

function hexHelpText(hex: Hex): string[] {
  const text = [`${coordinateToLabel(hex.mapCoord)}: ${hex.terrain.type}`]
  // if (hex.terrain.name === "water" && hex.map.baseTerrain === baseTerrainType.Snow) {
  //   text.push("frozen")
  //   text.push("movement cost 2")
  //   text.push("- vehicles cannot enter")
  // }
  // if (hex.elevation > 0) {
  //   text.push(`elevation ${hex.elevation}`)
  // }
  // if (hex.elevation < 0) {
  //   text.push(`depression`)
  // }
  // if (hex.terrain.cover !== false) {
  //   text.push(`cover ${hex.terrain.cover}`)
  // }
  // if (hex.terrain.hindrance) {
  //   text.push(`hindrance ${hex.terrain.hindrance}`)
  // }
  // if (hex.terrain.los) {
  //   text.push("blocks line-of-sight")
  // }
  // if (hex.terrain.move !== false) {
  //   text.push(`movement cost ${hex.terrain.move}`)
  //   let rise = false
  //   hex.map.hexNeighbors(hex.coord).forEach(n => {
  //     if (n && n.elevation < hex.elevation) {
  //       rise = true
  //     }
  //   })
  //   if (rise) {
  //     text.push("- add 1 movement cost if moving from lower elevation")
  //   }
  //   if (!hex.terrain.gun) {
  //     text.push("- crewed weapons cannot enter")
  //   } else if (hex.terrain.gun === "back") {
  //     text.push("- crewed weapons can only back in")
  //   }
  //   if (!hex.terrain.vehicle) {
  //     text.push("- vehicles cannot enter")
  //   }
  // }
  // if (hex.road) {
  //   if (hex.roadType === 'p') {
  //     text.push("path")
  //     text.push("- foot movement cost 1 if moving along path")
  //   } else if (hex.roadType === 'a') {
  //     text.push("airfield")
  //     text.push("- movement bonus +1 if moving along runway")
  //   } else if (hex.roadType === 't') {
  //     if (hex.river) {
  //       text.push("bridge")
  //     } else {
  //       text.push("paved road")
  //     }
  //     text.push("- movement bonus +1 if moving along road")
  //     text.push("- except wheeled movement cost 1/2")
  //     if (!hex.terrain.gun || !hex.terrain.vehicle) {
  //       text.push("- all units can move along road")
  //     }
  //   } else {
  //     if (hex.river) {
  //       text.push("wooden bridge")
  //     } else {
  //       text.push("unpaved road")
  //     }
  //     text.push("- movement bonus +1 if moving along road")
  //     if (!["m", "s"].includes(hex.map.baseTerrain)) {
  //       text.push("- except wheeled movement cost 1/2")
  //     }
  //     if (!hex.terrain.gun || !hex.terrain.vehicle) {
  //       text.push("- all units can move along road")
  //     }
  //   }
  // }
  // if (hex.railroad) {
  //   text.push("railroad")
  //   text.push("- 1 cover")
  // }
  // if (hex.river && hex.terrain.move) {
  //   text.push(hex.terrain.streamAttr.name)
  //   if (hex.map.baseTerrain === baseTerrainType.Snow && hex.riverType === streamType.Stream) {
  //     text.push("- frozen, no movement effects")
  //   } else {
  //     let cost = hex.terrain.inMove
  //     if (cost > 0) { text.push(`- movement cost +${cost} when entering`) }
  //     cost = hex.terrain.outMove
  //     if (cost > 0) { text.push(`- movement cost +${cost} when leaving`) }
  //     cost = hex.terrain.alongMove
  //     if (cost > 0) { text.push(`- movement cost +${cost} when moving along`) }
  //     if (hex.road) {
  //       text.push("- unless following road")
  //     }
  //     const cover = hex.terrain.streamAttr.cover
  //     if (cover > 0) { text.push(`- ${cover} cover`) }
  //   }
  // }
  // const borderText: { [index: string]: string[] } = {}
  // for (let i = 1; i <= 6; i++) {
  //   const bd = hex.terrain.borderText(i as Direction)
  //   if (bd) {
  //     borderText[bd.key] = bd.text
  //   }
  // }
  // hex.map.hexNeighbors(hex.coord).forEach((n, i) => {
  //   if (n) {
  //     const bd = n.terrain.borderText(normalDir(i + 1))
  //     if (bd) {
  //       borderText[bd.key] = bd.text
  //     }
  //   }
  // })
  // Object.keys(borderText).forEach(k => borderText[k].forEach(t => text.push(t)))
  // const vp = hex.map.victoryAt(hex.coord)
  // if (vp) {
  //   text.push("victory point hex")
  //   text.push(`- 10 vp for ${vp === 1 ?
  //     alliedCodeToName(hex.map.game?.playerOneNation ?? "") :
  //     axisCodeToName(hex.map.game?.playerTwoNation ?? "")} player`)
  // }
  return text
}

export function mapHelpLayout(
  loc: Coordinate, max: Coordinate, text: string[], scale: number
): HelpLayout {
  const size = 20 / scale
  let width = 32
  const char = 0.42 * size
  const edge = 16 / scale
  text.forEach(t => {
    const n = t.length * char + edge
    if (n > width) { width = n }
  })
  let x1 = loc.x
  let x2 = x1 + width
  let y1 = loc.y
  let y2 = y1 + text.length * size + size/2
  if (x2 > max.x) {
    const diff = -(width + 20)
    x1 += diff
    x2 += diff
  }
  if (y2 > max.y) {
    const diff = y2 - y1 + 20
    y1 -= diff
    y2 -= diff
  }
  const diff = size
  const color = "black"
  const textColor = "white"
  return {
    path: roundedRectangle(x1, y1, x2 - x1, y2 - y1), style: { fill: color },
    opacity: 0.9, size: size-(6/scale), texts: text.map((t, i) => {
      return { x: x1+(8/scale), y: y1 + i*diff + size - 1, value: t }
    }), tStyle: { fill: textColor }, x0: x1, y0: y1,
  }
}
