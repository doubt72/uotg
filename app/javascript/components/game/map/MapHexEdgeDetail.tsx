import React from "react";
import Hex from "../../../engine/Hex";
import { hexEdgeCoreStyle, hexEdgeDecorationStyle, hexEdgePath } from "../../../engine/support/hexLayout";
import { urbanHexDetail } from "./MapHexTopDetail";

interface MapHexEdgeDetailProps {
  hex: Hex;
}

export default function MapHexEdgeDetail({ hex }: MapHexEdgeDetailProps) {
  const border = () => {
    const path = hexEdgePath(hex)
    if (!path) { return "" }
    console.log("drawing edge")
    return (
      <g className={"tracking-mhd-e"}>
        <path d={path} style={hexEdgeCoreStyle(hex) as object} />
        <path d={path} style={hexEdgeDecorationStyle(hex) as object} />
      </g>
    )
  }

  return (
    <g className={"tracking-mhd-cp"}>
      {hex.urban !== "Town" ? urbanHexDetail(hex) : 0}
      {border()}
    </g>
  )
}
