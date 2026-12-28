import React from "react";
import Hex from "../../../engine/Hex";
import {
  airPath, airStyle, bridgePath, cityPath, cityStyle, noBridgePath,
  noBridgeStyle, railroadOutlineStyle, railroadPath, railroadtieStyle,
  railroadTrackStyle, roadEdgeStyle, roadOutlineStyle, roadPath, roadStyle,
  secondRoadEdgeStyle, secondRoadOutlineStyle, secondRoadPath,
  secondRoadStyle, townLayout, victoryLayout,
} from "../../../engine/support/hexLayout";
import { clearColor } from "../../../utilities/graphics";

export function urbanHexDetail(hex: Hex) {
  if (!hex.urban) { return "" }
  if (hex.urban === "Town") {
    const layout = townLayout(hex)
    return (
      <g className={"tracking-mhd-ut"} >
        <circle cx={layout.x} cy={layout.y} r={layout.r} style={layout.style as object} />
      </g>
    )
  } else if (["Airfield", "Airport"].includes(hex.urban)) {
    const path = airPath(hex)
    return (
      <g className={"tracking-mhd-city"} >
        <path d={path} style={airStyle(hex) as object} />
      </g>
    )
  } else {
    const path = cityPath(hex)
    return (
      <g className={"tracking-mhd-city"} >
        <path d={path} style={cityStyle(hex) as object} />
      </g>
    )
  }
}

interface MapHexTopDetailProps {
  hex: Hex;
}

export default function MapHexTopDetail({ hex }: MapHexTopDetailProps) {
  const road = () => {
    if (!hex.road) { return "" }
    const path = roadPath(hex)
    return (
      <g className={"tracking-mhd-rd"}>
        <path d={path} style={roadOutlineStyle(hex) as object} />
        <path d={path} style={roadEdgeStyle(hex) as object} />
        <path d={path} style={roadStyle(hex) as object} />
      </g>
    )
  }

  const secondRoad = () => {
    if (!hex.secondRoad) { return "" }
    const path = secondRoadPath(hex)
    return (
      <g className={"tracking-mhd-srd"}>
        <path d={path} style={secondRoadOutlineStyle(hex) as object} />
        <path d={path} style={secondRoadEdgeStyle(hex) as object} />
        <path d={path} style={secondRoadStyle(hex) as object} />
      </g>
    )
  }
    
  const bridge = () => {
    return hex.bridge.map((b, i) => {
      const path = bridgePath(hex, b.dir)
      const noPath = noBridgePath(hex, b.dir)
      return path ? (
        <g key={i} className={"tracking-mhd-br2"} >
          { noPath ? <path d={noPath} style={noBridgeStyle(hex, b.dir) as Object} /> : "" }
        </g>
      ) : ""
    })
  }

  const railroad = () => {
    if (!hex.railroad) { return "" }
    const path = railroadPath(hex)
    return (
      <g className={"tracking-mhd-rr2"}>
        <path d={path} style={railroadOutlineStyle(hex) as object} />
        <path d={path} style={railroadTrackStyle() as object} />
        <path d={path} style={railroadtieStyle() as object} />
      </g>
    )
  }

  const victory = () => {
    const layout = victoryLayout(hex)
    if (!layout) { return "" }
    return <circle cx={layout.x} cy={layout.y} r={layout.r} style={layout.style as object}
                   transform={ hex.map.rotated ? `rotate(90, ${layout.x} ${layout.y})` : "" } />
  }

  const outline = (
    <polygon points={hex.hexCoords}
             style={{ strokeWidth: 1, stroke: "rgba(0,0,0,0.16)", fill: clearColor }} />
  )

  return (
    <g className={"tracking-mhd-cp"}>
      {railroad()}
      {secondRoad()}
      {road()}
      {hex.urban === "Town" ? urbanHexDetail(hex) : 0}
      {bridge()}
      {outline}
      {victory()}
    </g>
  )
}
