import React from "react";
import Hex from "../../../engine/Hex";
import {
  bridgeCenterStyle, bridgeOutlineStyle, bridgePath, bridgeStyle, hexEdgeCoreStyle,
  hexEdgeDecorationStyle, hexEdgePath,
} from "../../../engine/support/hexLayout";
import { urbanHexDetail } from "./MapHexTopDetail";

interface MapHexEdgeDetailProps {
  hex: Hex;
}

export default function MapHexEdgeDetail({ hex }: MapHexEdgeDetailProps) {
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
  
  const bridge = () => {
    return hex.bridge.map((b, i) => {
      const path = bridgePath(hex, b.dir)
      return path ? (
        <g key={i} className={"tracking-mhd-br"} >
          <path d={path} style={bridgeOutlineStyle(hex) as object} />
          <path d={path} style={bridgeStyle(hex, b.dir) as object} />
          <path d={path} style={bridgeCenterStyle(hex, b.dir) as object} />
        </g>
      ) : ""
    })
  }

  return (
    <g className={"tracking-mhd-cp"}>
      {hex.urban !== "Town" ? urbanHexDetail(hex) : 0}
      {border()}
      {bridge()}
    </g>
  )
}
