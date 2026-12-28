import { BorderType, BridgeType, MapDirection, TerrainType } from "../../utilities/commonTypes"
import {
  CircleLayout, clearColor, factionColorLookup, PathLayout, SVGPathArray, SVGStyle,
  TextLayout
} from "../../utilities/graphics"
import { normalDir } from "../../utilities/utilities"
import Hex from "../Hex"

const water = "#47B"
const lightWater = water
const glacier = "#FFF"
const offmap = "#777"
  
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

export function hexTerrain(hex: Hex): PathLayout | false {
  if (hex.terrainEdges !== "none" || hex.terrain.type === "Open") { return false }
  return {
    path: hexRoundCoordsInset(hex, 5),
    style: patternStyles(hex)[hex.terrain.type] || { fill: "rgba(0,0,0,0)" }
  }
}

export function hexTerrainContinuous(hex: Hex): PathLayout | false {
  const edges = hex.terrainEdges
  if (edges == "none" || edges === "all") { return false }
  return {
    path: generatePaths(hex, edges, 2),
    style: patternStyles(hex)[hex.terrain.type] || { fill: "rgba(0,0,0,0)" }
  }
}

export function hexTerrainPattern(hex: Hex): SVGStyle | false {
  if (!patternStyles(hex)[hex.terrain.type]) { return false }
  return patternStyles(hex)[hex.terrain.type]
}

function patternStyles(hex: Hex): { [index: string]: SVGStyle } {
  return {
    "Forest": { fill: "url(#forest-pattern)" },
    "Light Woods": { fill: "url(#light-forest-pattern)" },
    "Dense Forest": { fill: "url(#dense-forest-pattern)" },
    "Marsh": { fill: "url(#marsh-pattern)" },
    "Sand": { fill: "url(#sand-pattern)" },
    "Jungle": { fill: "url(#jungle-pattern)" },
    "Bocage": { fill: "url(#bocage-pattern)" },
    "Rough": { fill: "url(#rough-pattern)" },
    "Tundra": { fill: "url(#tundra-pattern)" },
    "Polder": { fill: "url(#polder-pattern)" },
    "Ocean": { fill: water },
    "Lake": { fill: lightWater },
    "Glacier": { fill: glacier },
    "Offmap": { fill: offmap },
    "Offmap 1": { fill: factionColorLookup(hex.map.scenario.playerOne) },
    "Offmap 2": { fill: factionColorLookup(hex.map.scenario.playerTwo) },
  }
}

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

function sameBorder(first: Hex, second: Hex): boolean {
  if (!first.border || !second.border) { return false }
  const river: BorderType[] = ["River", "Major River"]
  if (river.includes(first.border) && river.includes(second.border)) {
    return true
  }
  return first.border === second.border
}

export function hexEdgePath(hex: Hex): string | false {
  if (!hex.border || hex.borderEdges.length < 1) { return false }
  const sharp: BorderType[] = ["Impassible"]
  const tight: BorderType[] = ["River"]
  const river: BorderType[] = ["River", "Major River"]
  const water: TerrainType[] = ["Ocean", "Lake"]
  if (sharp.includes(hex.border)) {
    return hex.borderEdges.map(d => {
      return [
        "M", hex.xCorner(normalDir(d-1)), hex.yCorner(normalDir(d-1)),
        "L", hex.xCorner(d), hex.yCorner(d),
      ].join(" ")
    }).join(" ")
  } else {
    return hex.borderEdges.map(d => {
      let rc: (number | string)[] = []
      const x1 = hex.xCorner(normalDir(d-1))
      const y1 = hex.yCorner(normalDir(d-1))
      const x2 = hex.xCorner(d)
      const y2 = hex.yCorner(d)
      const nDir = normalDir(d + 1)
      const nHex = hex.map.neighborAt(hex.mapCoord, nDir)
      const lDir = normalDir(d - 1)
      const lHex = hex.map.neighborAt(hex.mapCoord, lDir)
      const factor = tight.includes(hex.border as BorderType) ? 5 : 3
      const xDist = (x1 - x2) / 2
      const yDist = (y1 - y2) / 2
      if (nHex && water.includes(nHex.terrain.type) && river.includes(hex.border as BorderType)) {
        rc = rc.concat([
          "M", x1*(factor-1)/factor + x2/factor, y1*(factor-1)/factor + y2/factor,
          "L", x2 - xDist, y2 - yDist,
        ])
      }
      if (lHex && water.includes(lHex.terrain.type) && river.includes(hex.border as BorderType)) {
        rc = rc.concat([
          "M", x1 + xDist, y1 + yDist,
          "L", x2*(factor-1)/factor + x1/factor, y2*(factor-1)/factor + y1/factor,
        ])
      }
      rc = rc.concat([
        "M", lHex ? x1*(factor-1)/factor + x2/factor : x1,
        lHex ? y1*(factor-1)/factor + y2/factor : y1,
        "L", nHex ? x2*(factor-1)/factor + x1/factor : x2,
        nHex ? y2*(factor-1)/factor + y1/factor : y2,
      ])
      if (hex.borderEdges.includes(nDir) ||
          (nHex && sameBorder(nHex, hex) && nHex.borderEdges.includes(normalDir(nDir + 3)))) {
        const x3 = hex.xCorner(nDir)
        const y3 = hex.yCorner(nDir)
        const radius = hex.map.narrow / factor
        rc = rc.concat([
          "A", radius, radius, d * 60, 0, 1,
          (x3/factor + x2*(factor-1)/factor), (y3/factor + y2*(factor-1)/factor),
        ])
      }
      const dHex = hex.map.neighborAt(hex.mapCoord, d)
      const l2Dir = normalDir(d - 2)
      if (dHex && sameBorder(dHex, hex) && dHex.borderEdges.includes(l2Dir)) {
        const x3 = dHex.xCorner(l2Dir)
        const y3 = dHex.yCorner(l2Dir)
        const radius = hex.map.narrow / factor
        rc = rc.concat([
          "M", x1*(factor-1)/factor + x2/factor, y1*(factor-1)/factor + y2/factor,
          "A", radius, radius, d * 60, 0, 1,
          x3/factor + x1*(factor-1)/factor, y3/factor + y1*(factor-1)/factor,
        ])
      } else if (lHex && sameBorder(lHex, hex) && lHex.borderEdges.includes(nDir)) {
        const x3 = lHex.xCorner(d)
        const y3 = lHex.yCorner(d)
        const radius = hex.map.narrow / factor
        rc = rc.concat([
          "M", x1*(factor-1)/factor + x2/factor, y1*(factor-1)/factor + y2/factor,
          "A", radius, radius, d * 60, 0, 1,
          x3/factor + x1*(factor-1)/factor, y3/factor + y1*(factor-1)/factor,
        ])
      }
      return rc.join(" ")
    }).join(" ")
  }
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
  "River": { stroke: lightWater, strokeWidth: 4, strokeLinecap: "round", fill: clearColor },
  "Major River": { stroke: water, strokeWidth: 8, strokeLinecap: "round", fill: clearColor },
  "Shore": { stroke: "#DDA", strokeWidth: 8, strokeLinecap: "round", fill: clearColor },
  "Steep": { stroke: "#320", strokeWidth: 6, strokeDasharray: [2, 6], fill: clearColor },
  "Escarpment": { stroke: "#320", strokeWidth: 4, strokeLinecap: "round", fill: clearColor },
  "Impassible": { stroke: "#F00", strokeWidth: 4, strokeLinecap: "miter", fill: clearColor },
}

const borderDecorationStyles: { [index: string]: SVGStyle } = {
  "River": { stroke: clearColor, fill: clearColor },
  "Major River": { stroke: clearColor, fill: clearColor },
  "Shore": { stroke: "#975", strokeWidth: 4, strokeDasharray: [1, 4], fill: clearColor },
  "Steep": { stroke: clearColor, fill: clearColor },
  "Escarpment": { stroke: "#320", strokeWidth: 6, strokeDasharray: [3, 3], fill: clearColor },
  "Impassible": { stroke: clearColor, fill: clearColor },
}

export function roadPath(hex: Hex): string {
  return path(hex, hex.roadDirs)
}

export function roadStyle(hex: Hex): SVGStyle | false {
  if (!hex.road) { return false }
  return roadStyles[hex.road]
}

export function roadEdgeStyle(hex: Hex): SVGStyle | false {
  if (!hex.road) { return false }
  return roadEdgeStyles[hex.road]
}

export function roadOutlineStyle(hex: Hex): SVGStyle {
  let width = hex.road === "Track" ? 10 : 12
  if (hex.urban && hex.urban !== "Town") { width = 10 }
  return {
    fill: clearColor, strokeWidth: width, strokeLinejoin: "round",
    stroke: elevationStyles(hex)[hex.elevation || 0]["fill"],
  }
}

export function secondRoadPath(hex: Hex): string {
  return path(hex, hex.secondRoadDirs)
}

export function secondRoadStyle(hex: Hex): SVGStyle | false {
  if (!hex.secondRoad) { return false }
  return roadStyles[hex.secondRoad]
}

export function secondRoadEdgeStyle(hex: Hex): SVGStyle | false {
  if (!hex.secondRoad) { return false }
  return roadEdgeStyles[hex.secondRoad]
}

export function secondRoadOutlineStyle(hex: Hex): SVGStyle {
  let width = hex.secondRoad === "Track" ? 10 : 12
  if (hex.urban && hex.urban !== "Town") { width = 10 }
  return {
    fill: clearColor, strokeWidth: width, strokeLinejoin: "round",
    stroke: elevationStyles(hex)[hex.elevation || 0]["fill"],
  }
}

const roadStyles: { [index: string]: SVGStyle } = {
  "Primary": { stroke: "#F00", strokeWidth: 4, strokeLinecap: "butt", fill: clearColor },
  "Secondary": { stroke: "#DDD", strokeWidth: 4, strokeLinecap: "butt", fill: clearColor },
  "Tertiary": { stroke: "#DDD", strokeWidth: 4, strokeLinecap: "butt", fill: clearColor },
  "Track": {
    stroke: "rgba(0,0,0,0.33)", strokeWidth: 4, strokeLinecap: "butt",
    strokeDasharray: [2, 4], fill: clearColor
  },
}

const roadEdgeStyles: { [index: string]: SVGStyle } = {
  "Primary": { stroke: "#000", strokeWidth: 6, strokeLinecap: "butt", fill: clearColor },
  "Secondary": { stroke: "#B85", strokeWidth: 6, strokeLinecap: "butt", fill: clearColor },
  "Tertiary": {
    stroke: "#B85", strokeWidth: 6, strokeLinecap: "butt",
    strokeDasharray: [8, 3, 14, 3], fill: clearColor },
  "Track": { stroke: clearColor, fill: clearColor },
}

export function bridgePath(hex: Hex, dir: MapDirection): string | false {
  const bridge = hex.bridge.filter(b => b.dir === dir)[0]
  if (!bridge) { return false}
  let x0 = hex.xEdge(dir, 16)
  let y0 = hex.yEdge(dir, 16)
  let r0 = 1000
  let curve0 = "0 0 1"
  const x1 = hex.xEdge(dir)
  const y1 = hex.yEdge(dir)
  let x2 = hex.xEdge(dir, -16)
  let y2 = hex.yEdge(dir, -16)
  let r2 = 1000
  let curve2 = "0 0 1"
  const dir0 = hex.roadDirs.concat(hex.secondRoadDirs).filter(d => d !== dir)
  if (dir0.length === 1) {
    if (dir0[0] === normalDir(dir + 1)) {
      x0 = hex.xCornerOffset(dir, 13, -1, 16)
      y0 = hex.yCornerOffset(dir, 13, -1, 16)
      r0 = 25
    } else if (dir0[0] === normalDir(dir + 2)) {
      x0 = hex.xCornerOffset(dir, 14, -1, 16)
      y0 = hex.yCornerOffset(dir, 14, -1, 16)
      r0 = 50
    } else if (dir0[0] === normalDir(dir - 1)) {
      x0 = hex.xCornerOffset(normalDir(dir - 1), 13, 1, 16)
      y0 = hex.yCornerOffset(normalDir(dir - 1), 13, 1, 16)
      r0 = 25
      curve0 = "0 0 0"
    } else if (dir0[0] === normalDir(dir - 2)) {
      x0 = hex.xCornerOffset(normalDir(dir - 1), 14, 1, 16)
      y0 = hex.yCornerOffset(normalDir(dir - 1), 14, 1, 16)
      r0 = 50
      curve0 = "0 0 0"
    }
  }
  const nHex = hex.map.neighborAt(hex.mapCoord, dir)
  if (nHex) {
    const odir = normalDir(dir + 3)
    const dir2 = nHex.roadDirs.concat(nHex.secondRoadDirs).filter(d => d !== odir)
    if (dir2.length === 1) {
      if (dir2[0] === normalDir(odir + 1)) {
        x2 = nHex.xCornerOffset(odir, 13, -1, 16)
        y2 = nHex.yCornerOffset(odir, 13, -1, 16)
        r2 = 25
        curve2 = "0 0 0"
      } else if (dir2[0] === normalDir(odir + 2)) {
        x2 = nHex.xCornerOffset(odir, 14, -1, 16)
        y2 = nHex.yCornerOffset(odir, 14, -1, 16)
        r2 = 50
        curve2 = "0 0 0"
      } else if (dir2[0] === normalDir(odir - 1)) {
        x2 = nHex.xCornerOffset(normalDir(odir - 1), 13, 1, 16)
        y2 = nHex.yCornerOffset(normalDir(odir - 1), 13, 1, 16)
        r2 = 25
      } else if (dir2[0] === normalDir(odir - 2)) {
        x2 = nHex.xCornerOffset(normalDir(odir - 1), 14, 1, 16)
        y2 = nHex.yCornerOffset(normalDir(odir - 1), 14, 1, 16)
        r2 = 50
      }
    }
  }
  return [
    "M", x0, y0,
    "A", r0, r0, curve0, x1, y1,
    "A", r2, r2, curve2, x2, y2,
  ].join(" ")
}

export function bridgeStyle(hex: Hex, dir: MapDirection): SVGStyle {
  const bridge = hex.bridge.filter(b => b.dir === dir)[0]
  return bridgeStyles[bridge.type]
}

export function bridgeCenterStyle(hex: Hex, dir: MapDirection): SVGStyle {
  const bridge = hex.bridge.filter(b => b.dir === dir)[0]
  return {
    stroke: elevationStyles(hex)[hex.elevation || 0]["fill"], strokeWidth: 12,
    strokeLinecap: "butt", fill: clearColor
  }
}

export function noBridgePath(hex: Hex, dir: MapDirection): string | false {
  const bridge = hex.bridge.filter(b => b.dir === dir)[0]
  const bridges: BridgeType[] = ["Bridge", "Pontoon"]
  if (!bridge || bridges.includes(bridge.type)) { return false}
  return [
    "M", hex.xCornerOffset(dir, hex.map.narrow * 0.166, -1, 0),
    hex.yCornerOffset(dir, hex.map.narrow * 0.166, -1, 0),
    "L", hex.xCornerOffset(normalDir(dir - 1), hex.map.narrow * 0.166, 1, 0),
    hex.yCornerOffset(normalDir(dir - 1), hex.map.narrow * 0.166, 1, 0),
  ].join(" ")
}

export function noBridgeStyle(hex: Hex, dir: MapDirection): SVGStyle {
  return { fill: clearColor, strokeWidth: hex.border === "River" ? 4 : 8, stroke: water }
}

export function bridgeOutlineStyle(hex: Hex) {
  return {
    fill: clearColor, strokeWidth: 20, strokeLinejoin: "round",
    stroke: elevationStyles(hex)[hex.elevation || 0]["fill"],
  }
}

const bridgeStyles: { [index: string]: SVGStyle } = {
  "Bridge": { stroke: "#000", strokeWidth: 18, strokeLinecap: "butt", fill: clearColor },
  "Blown": {
    stroke: "#F00", strokeWidth: 18, strokeDasharray: [3, 3], strokeLinecap: "butt", fill: clearColor
  },
  "Pontoon": { stroke: "#975", strokeWidth: 18, strokeLinecap: "butt", fill: clearColor },
  "Repair 1": {
    stroke: "#000", strokeWidth: 18, strokeDasharray: [3, 3], strokeLinecap: "butt", fill: clearColor
  },
  "Repair 2": {
    stroke: "#000", strokeWidth: 18, strokeDasharray: [3, 3], strokeLinecap: "butt", fill: clearColor
  },
  "Repair 3": {
    stroke: "#000", strokeWidth: 18, strokeDasharray: [3, 3], strokeLinecap: "butt", fill: clearColor
  },
  "Build 1": {
    stroke: "#975", strokeWidth: 18, strokeDasharray: [3, 3], strokeLinecap: "butt", fill: clearColor
  },
  "Build 2": {
    stroke: "#975", strokeWidth: 18, strokeDasharray: [3, 3], strokeLinecap: "butt", fill: clearColor
  },
  "Build 3": {
    stroke: "#975", strokeWidth: 18, strokeDasharray: [3, 3], strokeLinecap: "butt", fill: clearColor
  },
}

export function railroadPath(hex: Hex): string {
  if (!hex.railroad) { return "" }
  return path(hex, hex.railroadDirs)
}

export function railroadtieStyle(): SVGStyle {
  return {
    fill: clearColor,
    strokeWidth: 8,
    stroke: "#444",
    strokeDasharray: [2, 10.1],
    strokeLinejoin: "round",
  }
}

export function railroadTrackStyle(): SVGStyle {
  return {
    fill: clearColor,
    strokeWidth: 3,
    stroke: "#444",
    strokeLinejoin: "round",
  }
}

export function railroadOutlineStyle(hex: Hex): SVGStyle {
  const width = hex.urban && hex.urban !== "Town" ? 10 : 12
  return {
    fill: clearColor, strokeWidth: width, strokeLinejoin: "round",
    stroke: elevationStyles(hex)[hex.elevation || 0]["fill"],
  }
}

export function townLayout(hex: Hex): CircleLayout {
  return {
    x: hex.xOffset, y: hex.yOffset, r: hex.map.narrow / 8,
    style: {
      fill: "#DDD", stroke: "#000", strokeWidth: 2,
    }
  }
}

export function cityPath(hex: Hex): string {
  let rc: (string | number)[] = ["M"]
  const inset = hex.map.narrow * (hex.urban === "City" ? 0.35 : 0.24)
  const inset2 = hex.map.narrow * (hex.urban === "City" ? 0.15 : 0.075)
  const offset = hex.map.narrow * (hex.urban === "City" ? 0.1 : 0.08)
  if (hex.urban === "City") {
    rc.push(hex.xCorner(6, inset))
    rc.push(hex.yCorner(6, inset))
    for (let d = 1; d <= 6; d++) {
      const edge = hex.urbanEdges.includes(d as MapDirection)
      const offset2 = hex.map.narrow * 0.175
      rc = rc.concat([
        "L", hex.xCornerOffset(normalDir(d - 1), edge ? offset2 : offset, 1, edge ? 0 : inset2),
        hex.yCornerOffset(normalDir(d - 1), edge ? offset2 : offset, 1, edge ? 0 : inset2),
        "L", hex.xCornerOffset(d as MapDirection, edge ? offset2 : offset, -1, edge ? 0 : inset2),
        hex.yCornerOffset(d as MapDirection, edge ? offset2 : offset, -1, edge ? 0 : inset2),
        "L", hex.xCorner(d as MapDirection, inset),
        hex.yCorner(d as MapDirection, inset),
      ])
    }
  } else {
    const first = hex.urbanEdges.includes(6) || hex.urbanEdges.includes(1)
    rc.push(hex.xCorner(6, first ? 0 : inset))
    rc.push(hex.yCorner(6, first ? 0 : inset))
    for (let d = 1; d <= 6; d++) {
      if (hex.urbanEdges.includes(d as MapDirection)) {
        rc = rc.concat([
          "L", hex.xCorner(d as MapDirection, 0), hex.yCorner(d as MapDirection, 0),
        ])
      } else {
        rc = rc.concat([
          "L", hex.xCornerOffset(normalDir(d - 1), offset, 1, inset2),
          hex.yCornerOffset(normalDir(d - 1), offset, 1, inset2),
          "L", hex.xCornerOffset(d as MapDirection, offset, -1, inset2),
          hex.yCornerOffset(d as MapDirection, offset, -1, inset2),
          "L", hex.xCorner(d as MapDirection, hex.urbanEdges.includes(normalDir(d+1)) ? 0 : inset),
          hex.yCorner(d as MapDirection, hex.urbanEdges.includes(normalDir(d+1)) ? 0 : inset),
        ])
      }
    }
  }
  return rc.join(" ")
}

export function airPath(hex: Hex): string {
  let rc: (string | number)[] = ["M"]
  const dir: MapDirection = hex.urbanEdges[0] ?? 1
  const inset = 0.1 * hex.map.narrow
  const inset2 = 0.3 * hex.map.narrow
  const inset3 = 0.2 * hex.map.narrow
  const offset = 0.17 * hex.map.narrow
  if (hex.urban === "Airfield") {
    rc.push(hex.xEdge(dir, inset))
    rc.push(hex.yEdge(dir, inset))
    rc.push("L")
    rc.push(hex.xEdge(normalDir(dir + 3), inset))
    rc.push(hex.yEdge(normalDir(dir + 3), inset))
    rc.push("M")
    rc.push(hex.xEdge(normalDir(dir + 1), inset))
    rc.push(hex.yEdge(normalDir(dir + 1), inset))
    rc.push("L")
    rc.push(hex.xEdge(normalDir(dir + 4), inset2))
    rc.push(hex.yEdge(normalDir(dir + 4), inset2))
  } else {
    rc.push(hex.xCornerOffset(normalDir(dir - 1), offset, 1, inset))
    rc.push(hex.yCornerOffset(normalDir(dir - 1), offset, 1, inset))
    rc.push("L")
    rc.push(hex.xCornerOffset(normalDir(dir + 3), offset, -1, inset))
    rc.push(hex.yCornerOffset(normalDir(dir + 3), offset, -1, inset))
    rc.push("M")
    rc.push(hex.xCornerOffset(dir, offset, -1, inset))
    rc.push(hex.yCornerOffset(dir, offset, -1, inset))
    rc.push("L")
    rc.push(hex.xCornerOffset(normalDir(dir + 2), offset, 1, inset))
    rc.push(hex.yCornerOffset(normalDir(dir + 2), offset, 1, inset))
    rc.push("M")
    rc.push(hex.xCornerOffset(dir, inset, 1, inset))
    rc.push(hex.yCornerOffset(dir, inset, 1, inset))
    rc.push("L")
    rc.push(hex.xEdge(normalDir(dir + 4), inset3))
    rc.push(hex.yEdge(normalDir(dir + 4), inset3))
  }
  return rc.join(" ")
}

export function airStyle(hex: Hex): SVGStyle {
  return { stroke: "#777", strokeWidth: 5, fill: clearColor }
}

export function cityStyle(hex: Hex): SVGStyle {
  return {
    stroke: "#000", strokeWidth: 2,
    fill: `url(#${ hex.urban === "City" ? "city" : "major-city" }-pattern)`,
  }
}

export function victoryLayout(hex: Hex): CircleLayout | false {
  if (!hex.vp) { return false }
  const x = hex.map.rotated ? hex.xCorner(6, 17.5) : hex.xCorner(5, 17.5)
  const y = hex.map.rotated ? hex.yCorner(6, 17.5) : hex.yCorner(5, 17.5)
  return {
    x: x, y: y, r: 12, style: {
      fill: `url(#faction-${
        hex.vp === 1 ? hex.map.scenario.playerOne : hex.map.scenario.playerTwo
      })`, strokeWidth: 1, stroke: "#000"
    },
  }
}

export function nameLayout(hex: Hex): TextLayout | false {
  if (hex.name === "") { return false }
  const x = hex.xOffset + hex.map.narrow * hex.nameXOffset
  const y = hex.yOffset + hex.map.narrow * hex.nameYOffset
  return {
    value: hex.name, size: nameSize[hex.nameSize], style: {
      fill: nameColor[hex.nameColor], fontFamily: "\"Crimson Pro\", serif",
    }, anchor: hex.nameAnchor, x, y,
  }
}

export function nameOutlineStyle(hex: Hex): SVGStyle {
  return {
    fill: "none", stroke: elevationStyles(hex)[hex.elevation || 0]["fill"],
    strokeWidth: 4, strokeLinecap: "butt", strokeLinejoin: "miter",
    fontFamily: "\"Crimson Pro\", serif",
  }
}

const nameSize: { [index: string]: number } = {
  "Large": 48,
  "Medium": 36,
  "Small": 24,
}

const nameColor: { [index: string]: string } = {
  "Black": "#000",
  "White": "#FFF",
  "Red": "#D00",
  "Green": "#070",
  "Blue": "#00D",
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
  if (directions.length === 2 && hex.urban !== undefined) {
    return [
        "M", hex.xEdge(directions[0]), hex.yEdge(directions[0]),
        "L", hex.xOffset, hex.yOffset,
        "L", hex.xEdge(directions[1]), hex.yEdge(directions[1]),
    ].join(" ")
  } else if (directions.length === 2) {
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
    const x1 = hex.xOffset
    const y1 = hex.yOffset
    let path: SVGPathArray = []
    for (let i = 0; i < directions.length; i++) {
      const d1 = directions[i]
      const x2 = hex.xEdge(d1)
      const y2 = hex.yEdge(d1)
      path = path.concat([
        "M", x2, y2, "L", x1, y1,
      ])
    }
    return path.join(" ")
  }
}

// export function hexEdgeCoords(hex: Hex, dir: MapDirection): string {
//   return [
//     "M", hex.xCorner(normalDir(dir-1)), hex.yCorner(normalDir(dir-1)),
//     "L", hex.xCorner(dir), hex.yCorner(dir),
//   ].join(" ")
// }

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
