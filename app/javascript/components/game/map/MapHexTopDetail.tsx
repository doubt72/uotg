import React from "react";
import Hex from "../../../engine/Hex";
import { Coordinate } from "../../../utilities/commonTypes";
import {
  cityPath, cityStyle, railroadOutlineStyle, railroadPath, railroadtieStyle, railroadTrackStyle,
  roadEdgeStyle, roadOutlineStyle, roadPath, roadStyle, townLayout, victoryLayout
} from "../../../engine/support/hexLayout";
import { hexHelpLayout } from "../../../engine/support/help";
import { HelpOverlay } from "./HelpOverlay";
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
  maxX: number;
  maxY: number;
  selectCallback: (loc: Coordinate) => void,
  showTerrain: boolean;
  terrainCallback: (a: React.JSX.Element | undefined) => void;
  svgRef: React.MutableRefObject<HTMLElement>;
  scale: number;
}

export default function MapHexTopDetail({
  hex, maxX, maxY, selectCallback, showTerrain, terrainCallback, svgRef, scale,
}: MapHexTopDetailProps) {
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

  const updateTerrainInfo = (e: React.MouseEvent) => {
    if (showTerrain) {
      if (svgRef.current) {
        const x = (e.clientX - svgRef.current.getBoundingClientRect().x + 10) / scale
        const y = (e.clientY - svgRef.current.getBoundingClientRect().y + 10) / scale
        const layout = hexHelpLayout(hex, new Coordinate(x, y), new Coordinate(maxX, maxY), scale)
        terrainCallback(HelpOverlay(layout))
      }
    } else {
      terrainCallback(undefined)
    }
  }

  const interactionOverly = (
    <polygon points={hex.hexCoords} style={{ fill: clearColor }}
             onClick={() => selectCallback(hex.mapCoord)}
             onContextMenu={e => {
              e.preventDefault()
              selectCallback(hex.mapCoord)
             }}
             onMouseLeave={() => terrainCallback(undefined)}
             onMouseMove={e => updateTerrainInfo(e)} />
  )

  return (
    <g className={"tracking-mhd-cp"}>
      {railroad()}
      {road()}
      {hex.urban === "Town" ? urbanHexDetail(hex) : 0}
      {outline}
      {victory()}
      {interactionOverly}
    </g>
  )
}
