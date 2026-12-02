import { Coordinate, MapDirection } from "../../utilities/commonTypes"
import {
  ActionButtonLayout, CircleLayout, clearColor, iconSymbols,
  PathLayout, roundedRectangle, SVGPathArray, SVGStyle
} from "../../utilities/graphics"
import { normalDir } from "../../utilities/utilities"
import Hex from "../Hex"
import Map from "../Map"
  
export function hexBackground(hex: Hex): SVGStyle {
  if (hex.elevationEdges === "all") {
    return elevationStyles(hex)[hex.elevation]
  } else {
    if (hex.elevation > 0) {
      return elevationStyles(hex)[hex.elevation ? hex.elevation - 1 : 0]
    } else {
      return elevationStyles(hex)[0]
    }
  }
}

export function hexTerrainCircle(hex: Hex): CircleLayout | false {
  if (hex.terrainEdges !== "none" || hex.terrain.type === "Open") { return false }
  return {
    x: hex.xOffset, y: hex.yOffset, r: hex.narrow/2 - 5,
    style: patternStyles(hex)[hex.terrain.type] || { fill: "rgba(0,0,0,0" }
  }
}

export function hexTerrainContinuous(hex: Hex): PathLayout | false {
  const edges = hex.terrainEdges
  if (edges == "none" || edges === "all") { return false }
  return {
    path: generatePaths(hex, edges, 4),
    style: patternStyles(hex)[hex.terrain.type] || { fill: "rgba(0,0,0,0" }
  }
}

export function hexTerrainPattern(hex: Hex): SVGStyle | false {
  if (!patternStyles(hex)[hex.terrain.type]) { return false }
  return patternStyles(hex)[hex.terrain.type]
}

// export function hexEdgeCoords(hex: Hex, dir: MapDirection): string {
//   return [
//     "M", hex.xCorner(normalDir(dir-1)), hex.yCorner(normalDir(dir-1)),
//     "L", hex.xCorner(dir), hex.yCorner(dir),
//   ].join(" ")
// }

export function hexElevation(hex: Hex): PathLayout | false {
  if (hex.elevationEdges !== "none" || hex.elevation < 1) { return false }
  return {
    path: hexRoundCoordsInset(hex, 5), style: elevationStyles(hex)[hex.elevation]
  }
}

export function hexElevationContinuous(hex: Hex): PathLayout | false {
  const edges = hex.elevationEdges
  if (edges === "none" || edges === "all") { return false }
  return {
    path: generatePaths(hex, edges, 2), style: elevationStyles(hex)[hex.elevation || 0]
  }
}

export function elevationStyles(hex: Hex): { [index: number]: SVGStyle } {
  return {
    "-1": { fill: "#ACA" },
    0: { fill: hex.map.baseTerrainColor },
    1: { fill: "#DB9" },
    2: { fill: "#CA8" },
    3: { fill: "#B97" },
    4: { fill: "#A86" },
    5: { fill: "#975" },
  }
}

export function roadPath(hex: Hex): string {
  return path(hex, hex.roadDirs)
}

export function roadStyle(hex: Hex): SVGStyle {
  let stroke = hex.road === "Primary" ? "#DDD" : "#B85"
  let width = 12
  return {
    fill: clearColor,
    strokeWidth: width,
    stroke,
    strokeDasharray: hex.road === "Tertiary" ? [5, 5] : undefined,
    strokeLinejoin: "round",
  }
}

export function roadEdgeStyle(hex: Hex): SVGStyle {
  const stroke = (hex.road === "Primary") ?
    "#AAA" : "#FD7"
  const width = hex.road === "Tertiary" ? 0 : 16
  return {
    fill: clearColor,
    strokeWidth: width,
    stroke: stroke,
    strokeLinejoin: "round",
  }
}

export function roadOutlineStyle(hex: Hex): SVGStyle {
  const width = hex.road === "Tertiary" ? 10 : 28
  return {
    fill: clearColor,
    strokeWidth: (["j", "f", "b"].includes(hex.terrain.type)) ? width : 0,
    stroke: elevationStyles(hex)[hex.elevation || 0]["fill"],
    strokeLinejoin: "round",
  }
}

export function railroadPath(hex: Hex): string {
  if (!hex.railroad) { return "" }
  return path(hex, hex.railroadDirs)
}

export function railroadtieStyle(): SVGStyle {
  return {
    fill: clearColor,
    strokeWidth: 16,
    stroke: "#777",
    strokeDasharray: [3, 20],
    strokeLinejoin: "round",
  }
}

export function railroadTrackStyle(): SVGStyle {
  return {
    fill: clearColor,
    strokeWidth: 6,
    stroke: "#777",
    strokeLinejoin: "round",
  }
}

export function railroadOutlineStyle(hex: Hex): SVGStyle {
  const width = hex.road === "Tertiary" ? 10 : 28
  return {
    fill: clearColor,
    strokeWidth: (["j", "f", "b"].includes(hex.terrain.type)) ? width : 0,
    stroke: elevationStyles(hex)[hex.elevation || 0]["fill"],
    strokeLinejoin: "round",
  }
}

export function hexEdgePath(hex: Hex): string | false {
  if (!hex.border || !hex.borderEdges) { return false }
  return hex.borderEdges.map(d => {
    return [
      "M", hex.xCorner(normalDir(d-1)), hex.yCorner(normalDir(d-1)),
      "L", hex.xCorner(d), hex.yCorner(d)
    ].join(" ")
  }).join(" ")
}

export function hexEdgeCoreStyle(hex: Hex): SVGStyle | false {
  if (!hex.border) { return false }
  return borderStyles[hex.border]
}

export function hexEdgeDecorationStyle(hex: Hex): SVGStyle | false {
  if (!hex.border) { return false }
  return borderDecorationStyles[hex.border]
}

const borderStyles: { [index: string]: SVGStyle } = {
  f: { stroke: "#963", strokeWidth: 3 },
  w: { stroke: "#BBB", strokeWidth: 8, strokeLinecap: "round" },
  b: { stroke: "#070", strokeWidth: 8, strokeLinecap: "round" },
  c: { stroke: "#320", strokeWidth: 8, strokeLinecap: "round" },
}

const borderDecorationStyles: { [index: string]: SVGStyle } = {
  f: { stroke: "#963", strokeWidth: 8, strokeDasharray: [2, 11.1] },
  w: { stroke: "#888", strokeWidth: 8, strokeDasharray: [2, 2] },
  b: { stroke: clearColor },
  c: { stroke: clearColor },
}

export function victoryLayout(hex: Hex): CircleLayout | false {
  if (!hex.vp) { return false }
  const x = hex.map.rotated ? hex.xCorner(6, 20) : hex.xCorner(5, 20)
  const y = hex.map.rotated ? hex.yCorner(6, 20) : hex.yCorner(5, 20)
  return {
    x: x, y: y, r: 12, style: {
      fill: `url(#nation-${hex.map.game?.factionForPlayer(hex.vp)})`,
      strokeWidth: 1, stroke: "#000"
    },
  }
}

const lightWater = "#59C"
const darkWater = "#46A"

function patternStyles(hex: Hex): { [index: string]: SVGStyle } {
  return {
    f: { fill: "url(#forest-pattern)" },
    b: { fill: "url(#brush-pattern)" },
    j: { fill: "url(#jungle-pattern)" },
    p: { fill: "url(#palm-pattern)" },
    s: { fill: "url(#sand-pattern)" },
    r: { fill: "url(#rough-pattern)" },
    m: { fill: "url(#marsh-pattern)" },
    g: { fill: "url(#grain-pattern)" },
    t: { fill: "url(#soft-pattern)" },
    x: { fill: "url(#debris-pattern)" },
    w: { fill: darkWater },
    y: { fill: lightWater },
  }
}

// Used for "isolated" terrain hexes (e.g., summits)
function hexRoundCoordsInset(hex: Hex, inset: number): string {
  let path = [
    "M", hex.xCornerOffset(6, inset, 1, inset),
    hex.yCornerOffset(6, inset, 1, inset)
  ]
  for (let i = 1; i <= 6; i++) {
    path = path.concat([
      "L", hex.xCornerOffset(i as MapDirection, inset, -1, inset),
      hex.yCornerOffset(i as MapDirection, inset, -1, inset)
    ])
    path = path.concat([
      "A", inset*2, inset*2, 0, 0, 1,
      hex.xCornerOffset(i as MapDirection, inset, 1, inset),
      hex.yCornerOffset(i as MapDirection, inset, 1, inset)
    ])
  }
  return path.join(" ")
}
  
// Used for both terrain and elevations; terrain has a deeper inset on open
// sides to make it easier to pick out
function generatePaths(hex: Hex, edges: boolean[], edgeOffset: number): string {
  let path: SVGPathArray = []
  for (let j = 0; j < 6; j++) {
    if (!edges[j]) {
      continue
    }
    if (hex.checkSide(edges, j-1)) {
      path = ["M", hex.xCorner(normalDir(j)), hex.yCorner(normalDir(j))]
    } else {
      path = [
        "M", hex.xCornerOffset(normalDir(j), edgeOffset, 1),
        hex.yCornerOffset(normalDir(j), edgeOffset, 1)
      ]
    }
    for (let i = j; i < j + 6; i++) {
      if (hex.checkSide(edges, i)) {
        if (hex.checkSide(edges, i+1)) {
          path = path.concat([
            "L", hex.xCorner(normalDir(i+1)), hex.yCorner(normalDir(i+1))
          ])
        } else {
          path = path.concat([
            "L", hex.xCornerOffset(normalDir(i+1), edgeOffset, -1),
            hex.yCornerOffset(normalDir(i+1), edgeOffset, -1)
          ])
        }
      } else {
        if (hex.checkSide(edges, i-1)) {
          path = path.concat(
            [
              "A", hex.radius*2, hex.radius*2, 0, 0, 0,
              hex.xEdge(normalDir(i+1), edgeOffset*2),
              hex.yEdge(normalDir(i+1), edgeOffset*2)
            ]
          )
        } else {
          path = path.concat(
            [
              "A", hex.radius - edgeOffset*4, hex.radius - edgeOffset*4, 0, 0, 1,
              hex.xEdge(normalDir(i+1), edgeOffset*2),
              hex.yEdge(normalDir(i+1), edgeOffset*2)
            ]
          )
        }
        if (hex.checkSide(edges, i+1)) {
          path = path.concat(
            [
              "A", hex.radius*2, hex.radius*2, 0, 0, 0,
              hex.xCornerOffset(normalDir(i+1), edgeOffset, 1),
              hex.yCornerOffset(normalDir(i+1), edgeOffset, 1)
            ]
          )
        } else {
          path = path.concat(
            [
              "A", hex.radius - edgeOffset*4, hex.radius - edgeOffset*4, 0, 0, 1,
              hex.xCorner(normalDir(i+1), edgeOffset*4),
              hex.yCorner(normalDir(i+1), edgeOffset*4)
            ]
          )
        }
      }
    }
    break
  }
  return path.join(" ")
}

function path(hex: Hex, directions?: MapDirection[]): string {
  if (!directions) { return "" }
  if (directions.length === 2) {
    const d1 = directions[0]
    const d2 = directions[1]
    const x1 = hex.xEdge(d1)
    const y1 = hex.yEdge(d1)
    const x2 = hex.xEdge(d2)
    const y2 = hex.yEdge(d2)
    let xCenter = hex.xOffset
    const c1x = (xCenter + x1)/2
    const c1y = (hex.yOffset + y1)/2
    const c2x = (xCenter + x2)/2
    const c2y = (hex.yOffset + y2)/2
    let path = ["M", x1, y1]
    path = path.concat(["C", `${c1x},${c1y}`, `${c2x},${c2y}`, `${x2},${y2}`])
    return path.join(" ")
  } else {
    let centerOff = 0
    const x1 = hex.xOffset + centerOff
    const y1 = hex.yOffset
    let path: SVGPathArray = []
    for (let i = 0; i < directions.length - 1; i++) {
      const d1 = directions[i]
      const d2 = directions[i+1]
      const x2 = hex.xEdge(d1)
      const y2 = hex.yEdge(d1)
      const x3 = hex.xEdge(d2)
      const y3 = hex.yEdge(d2)
      path = path.concat([
        "M", x2, y2, "L", x1, y1, "L", x3, y3
      ])
    }
    return path.join(" ")
  }
}

// export function mapActionButtons(map: Map, x: number, y: number, loc: Coordinate): ActionButtonLayout[] {
//   if (!map.game) { return [] }
//   if (map.countersAt(loc).length > 0) { return [] }
//   const rc: { x: number, color: string, text: string, tColor: string, action: string }[] = []
//   const size = 24
//   const boxHeight = 30
//   const boxWidth = 35
//   const yes = iconSymbols("yes")
//   const no = iconSymbols("no")
//   const undo = iconSymbols("undo")
//   let offset = 0
//   // if (map.game.phase === gamePhaseType.Main) {
//   //   if (map.game.gameState?.type === stateType.Move) {
//   //     if (map.game.moveState.rotateOpen) { return [] }
//   //     rc.push({ x, color: actionGreen(), text: yes, tColor: "#FFF", action: "move_finish" })
//   //     rc.push({ x: x + boxWidth, color: markerYellow(), text: undo, tColor: "#000", action: "move_undo" })
//   //     rc.push({ x: x + boxWidth*2, color: counterRed(), text: no, tColor: "#FFF", action: "cancel_action" })
//   //     offset = boxWidth * 1.5
//   //   } else if (map.game.gameState?.type === stateType.Assault) {
//   //     if (map.game.assaultState.rotateOpen) { return [] }
//   //     rc.push({ x, color: actionGreen(), text: yes, tColor: "#FFF", action: "assault_move_finish" })
//   //     rc.push({ x: x + boxWidth, color: counterRed(), text: no, tColor: "#FFF", action: "cancel_action" })
//   //     offset = boxWidth
//   //   }
//   // }
//   return rc.map(t => {
//     return {
//       path: roundedRectangle(t.x - offset, y, boxWidth, boxHeight, 0), color: t.color, text: t.text,
//       tColor: t.tColor, size, tX: t.x + boxWidth/2 - offset, tY: y + boxHeight/2 + 6, action: t.action,
//     }
//   })
// }
