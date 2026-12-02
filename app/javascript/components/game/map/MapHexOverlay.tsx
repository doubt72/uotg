import React from "react";
import Hex from "../../../engine/Hex";
import { Coordinate, HexOpenType } from "../../../utilities/commonTypes";
import {
  circlePath, clearColor, greenHexColor, redHexColor, shadedHexColor, yellowHexColor,
} from "../../../utilities/graphics";

interface MapHexOverlayProps {
  hex: Hex;
  selectCallback: (loc: Coordinate) => void,
  hexOpen: HexOpenType;
  firingSmoke?: boolean;
}

export default function MapHexOverlay({
  hex, selectCallback, hexOpen: hexOpen, firingSmoke,
}: MapHexOverlayProps) {
  const shadedStyle = { fill: shadedHexColor }
  const greenStyle = { fill: greenHexColor }
  const yellowStyle = { fill: yellowHexColor }
  const redStyle = { fill: redHexColor }
  const unshadedStyle = { fill: clearColor }

  const overlay = () => {
    let style = hexOpen === false ? shadedStyle : unshadedStyle
    if (hexOpen === "Green") {style = greenStyle }
    if (hexOpen === "Yellow") { style = yellowStyle }
    if (hexOpen === "Red") { style = redStyle }
    if (hexOpen === "Enemy") { style = shadedStyle }
    const x = hex.xOffset
    const y = hex.yOffset
    const xoffset = Math.max(hex.map.countersAt(hex.mapCoord).length * 5 - 5, 0)
    let yoffset = Math.max(hex.map.countersAt(hex.mapCoord).length * 5 - 5, 0)
    if (hex.map.rotated) { yoffset = -Math.max(hex.map.countersAt(hex.mapCoord).length * 5 - 5, 0) }
    const open = hexOpen === false || hexOpen === "Enemy"
    let circle: React.JSX.Element | string = ""
    if (typeof hexOpen === "number" || hexOpen === "All" || hexOpen === "Enemy") {
      let decoration = hexOpen === "All" ? "A" : hexOpen
      if (hexOpen === "Enemy") { decoration = "X" }
      if (decoration === 0.5) { decoration = "½" }
      circle = (
        <g className={"tracking-mho-c"} transform={ hex.map.rotated ? `rotate(90 ${x + xoffset} ${y - yoffset})` : "" } >
          <path d={circlePath(new Coordinate(x + xoffset, y - yoffset), 30)}
                style={{ fill: "rgba(0,0,0,0.3)" }} />
          <text x={x + xoffset} y={y - yoffset + 15} fontSize={56} textAnchor="middle"
                fontFamily="'Courier Prime', monospace" style={{ fill: "rgba(255,255,255,0.6)"}}>
            {decoration}
          </text>
        </g>
      )
    }
    return (
      <g className={firingSmoke ? "tracking-mho-sc smoke-cursor" : "tracking-mho-sc"} >
        { circle }
        <polygon points={hex.hexCoords} style={style}
                 onClick={() => open ? selectCallback(hex.mapCoord) : {}}
                 onContextMenu={e => {
                   e.preventDefault()
                   open ? selectCallback(hex.mapCoord) : {}
                 }} />
      </g>
    )
  }

  return (
    <g className={"tracking-mho-cp"}>
      {overlay()}
    </g>
  )
}
