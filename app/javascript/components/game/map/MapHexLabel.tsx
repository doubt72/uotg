import React from "react";
import Hex from "../../../engine/Hex";
import { Coordinate } from "../../../utilities/commonTypes";
import { nameLayout, nameOutlineStyle } from "../../../engine/support/hexLayout";
import { hexHelpLayout } from "../../../engine/support/help";
import { HelpOverlay } from "./HelpOverlay";
import { clearColor } from "../../../utilities/graphics";

interface MapHexLabelProps {
  hex: Hex;
  maxX: number;
  maxY: number;
  selectCallback: (loc: Coordinate) => void,
  showTerrain: boolean;
  terrainCallback: (a: React.JSX.Element | undefined) => void;
  svgRef: React.MutableRefObject<HTMLElement>;
  scale: number;
}

export default function MapHexLabel({
  hex, maxX, maxY, selectCallback, showTerrain, terrainCallback, svgRef, scale,
}: MapHexLabelProps) {

  const name = () => {
    console.log(`name ${hex.name}`)
    const layout = nameLayout(hex)
    if (!layout) { return "" }
    return (
      <g>
        <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor={layout.anchor}
              style={nameOutlineStyle(hex) as object}>
          {layout.value}
        </text>
        <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor={layout.anchor}
              style={layout.style as object}>
          {layout.value}
        </text>
      </g>
    )
  }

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
      {name()}
      {interactionOverly}
    </g>
  )
}
