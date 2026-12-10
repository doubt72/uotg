import React from "react";
import Hex from "../../../engine/Hex";
import {
  hexElevationContinuous, hexElevation, hexBackground, hexTerrainPattern, hexTerrain,
  hexTerrainContinuous,
} from "../../../engine/support/hexLayout";
import { offmapTerrainTypes } from "../../../engine/Terrain";

interface MapHexProps {
  hex: Hex;
}

export default function MapHex({ hex }: MapHexProps) {
  const background = (
    <polygon points={hex.hexCoords} style={hexBackground(hex) as object} />
  )

  const elevation = () => {
    const path = hexElevation(hex)
    if (path) {
      return <path d={path.path} style={path.style as object} />
    }
    const path2 = hexElevationContinuous(hex)
    if (path2) {
      return <path d={path2.path} style={path2.style as object} />
    }
  }

  const terrainPattern = () => {
    const terrainStyle = hexTerrainPattern(hex)
    if (terrainStyle) {
      if (hex.backgroundTerrain) {
        return <polygon points={hex.hexCoords} style={terrainStyle as object} />
      }
      const circle = hexTerrain(hex)
      if (circle) {
        return <path d={circle.path} style={terrainStyle as object} />
      }
      const path = hexTerrainContinuous(hex)
      if (path) {
        return <path d={path.path} style={terrainStyle as object} />
      }
    }
  }

  const offmapOverlay = () => {
    const terrainStyle = hexTerrainPattern(hex)
    if (terrainStyle) {
      if (hex.backgroundTerrain && offmapTerrainTypes.includes(hex.terrain.type)) {
        return <polygon opacity={0.6} points={hex.hexCoords} style={{ fill: hex.map.baseTerrainColor }} />
      }
    }
  }

  const label = (
    <text x={hex.labelX} y={hex.labelY} style={{
          fill: "rgba(0,0,0,0.33)", textAnchor: "middle", fontFamily: "'Courier Prime', monospace", fontSize: "15px" }}
          transform={ hex.map.rotated ? `rotate(90 ${hex.labelX} ${hex.labelY})` : "" }>
      {hex.label}
    </text>
  )

  return (
    <g className={"tracking-mh-cp"}>
      {background}
      {elevation()}
      {terrainPattern()}{offmapOverlay()}
      {label}
    </g>
  )
}
