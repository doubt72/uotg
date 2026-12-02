import React from "react";
import Hex from "../../../engine/Hex";
import { Coordinate } from "../../../utilities/commonTypes";
import {
  hexEdgeCoreStyle, hexEdgeDecorationStyle, hexEdgePath, railroadOutlineStyle, railroadPath,
  railroadtieStyle, railroadTrackStyle, roadEdgeStyle, roadOutlineStyle, roadPath,
  roadStyle, victoryLayout
} from "../../../engine/support/hexLayout";
import { hexHelpLayout } from "../../../engine/support/help";
import { HelpOverlay } from "./HelpOverlay";
import { clearColor } from "../../../utilities/graphics";

interface MapHexDetailProps {
  hex: Hex;
  maxX: number;
  maxY: number;
  selectCallback: (loc: Coordinate) => void,
  showTerrain: boolean;
  terrainCallback: (a: React.JSX.Element | undefined) => void;
  svgRef: React.MutableRefObject<HTMLElement>;
  scale: number;
  alliedFactions?: string[];
  axisFactions?: string[];
}

export default function MapHexDetail({
  hex, maxX, maxY, selectCallback, showTerrain, terrainCallback, svgRef, scale,
  alliedFactions, axisFactions,
}: MapHexDetailProps) {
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

  const border = () => {
    const path = hexEdgePath(hex)
    if (!path) { return "" }
    return (
      <g className={"tracking-mhd-e"}>
        <path d={path} style={hexEdgeCoreStyle(hex) as object} />
        <path d={path} style={hexEdgeDecorationStyle(hex) as object} />
      </g>
    )
  }

  const urban = () => {
    const path = hexEdgePath(hex)
    if (!path) { return "" }
    return (
      <g className={"tracking-mhd-e"}>
        <path d={path} style={hexEdgeCoreStyle(hex) as object} />
        <path d={path} style={hexEdgeDecorationStyle(hex) as object} />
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
      {urban()}
      {railroad()}
      {road()}
      {outline}
      {border()}
      {victory()}
      {interactionOverly}
    </g>
  )
}
