import React from "react";
import { clearColor, SVGStyle } from "../../utilities/graphics";
import { Coordinate } from "../../utilities/commonTypes";
import Unit from "../../engine/Unit";

export type UnitIconType = "Infantry" | "Mechanized" | "Airborne" | "Armored" | "Airmobile" |
  "Mobile" | "Artillery" | "Armored Artillery" | "Att Helicopter" | "Fighter" | "Headquarters" |
  "Engineer" | "Armored Engineer" | "Antiair" | "Armored Antiair" | "Antitank" |
  "Armored Antitank" | "Supply" | "Air Supply" | "Recon" | "Armored Recon" | "Cavalry" |
  "Mobile Artillery" | "Mobile Antiair" | "Mobile Antitank"

export function iconSVG(
  unit: Unit, style: SVGStyle, loc: Coordinate, size: number
): React.JSX.Element {
  const stroke = 1.333 * 80 / size
  const outlineStyle = { ...style, strokeWidth: stroke }
  const innserStyle = { ...style, fill: clearColor, strokeWidth: stroke }
  const fillStyle = { ...style, fill: style.stroke, strokeWidth: stroke }
  return (
    <svg x={loc.x} y={loc.y} width={size} height={size} viewBox="0 0 100 100">
      { unitSize(unit, innserStyle) }
      <path d="M 2 22 h 96 v 56 h -96 z" style={outlineStyle as object}></path>
      { armored(unit, innserStyle) }
      { cavalry(unit, innserStyle) }
      { infantry(unit, innserStyle) }
      { artillery(unit, fillStyle) }
      { antiair(unit, innserStyle) }
      { antitank(unit, innserStyle) }
      { airborne(unit, innserStyle) }
      { mobile(unit, innserStyle) }
      { aircraft(unit, innserStyle) }
      { supply(unit, innserStyle) }
      { engineer(unit, innserStyle) }
      { Headquarters(unit, fillStyle) }
    </svg>
  )
}

function unitSize(unit: Unit, style: SVGStyle): React.JSX.Element {
  let path = "M 50 19 v -14"
  if (unit.size === "Division") {
    path = "M 36 19 l 12 -14 m -12 0 l 12 14 M 54 20 l 12 -14 m -12 0 l 12 14"
  } else if (unit.size === "Brigade") {
    path = "M 44 19 l 12 -14 m -12 0 l 12 14"
  } else if (unit.size === "Battalion") {
    path = "M 45 19 v -14 m 10 0 v 14"
  } else if (unit.size === "Regiment") {
    path = "M 40 19 v -14 m 10 0 v 14 m 10 0 v -14"
  }
  return <path d={path} style={style as object} />
}

function armored(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if ([
      "Mechanized", "Armored", "Armored Artillery", "Armored Antiair", "Armored Antitank",
      "Armored Recon", "Armored Engineer"
    ].includes(unit.icon)) {
    return <path d="M 34 34 h 32 A 16 16 1 0 1 66 66 h -32 A 16 16 1 0 1 34 34"
                 style={style as object} />
  }
}

function infantry(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if ([
      "Infantry", "Mechanized", "Airborne", "Airmobile", "Mobile",
    ].includes(unit.icon)) {
    return <path d="M 2 22 L 98 78 M 98 22 L 2 78" style={style as object} />
  }
}

function cavalry(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (["Cavalry", "Recon", "Armored Recon"].includes(unit.icon)) {
    return <path d="M 2 78 L 98 22" style={style as object} />
  }
}

function artillery(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (["Artillery", "Armored Artillery", "Mobile Artillery"].includes(unit.icon)) {
    return <circle cx="50" cy="50" r="6" style={style as object} />
  }
}

function antitank(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (["Antitank", "Armored Antitank", "Mobile Antitank"].includes(unit.icon)) {
    return <path d="M 2 78 L 50 22 L 98 78" style={style as object} />
  }
}

function antiair(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (["Antiair", "Armored Antiair", "Mobile Antiair"].includes(unit.icon)) {
    return <path d="M 2 78 L 50 22 L 98 78 M 26 50 L 74 50" style={style as object} />
  }
}

function airborne(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (unit.icon === "Airborne") {
    return <path d="M 25 74 A 25 66 1 0 1 50 74 A 25 66 1 0 1 75 74" style={style as object} />
  }
  if (unit.icon === "Airmobile") {
    return <path d="M 32 22 L 50 38 L 68 22" style={style as object} />
  }
}

function mobile(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (["Mobile", "Mobile Artillery", "Mobile Antiair", "Mobile Antitank", "Recon"].includes(unit.icon)) {
    return (
      <g>
        <circle cx="34" cy="70" r="6" style={style as object} />
        <circle cx="50" cy="70" r="6" style={style as object} />
        <circle cx="66" cy="70" r="6" style={style as object} />
      </g>
    )
  }
}

function aircraft(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (unit.icon === "Fighter") {
    return <path d="M 34 40 L 66 60 A 12 12 0 1 0 66 40 L 34 60 A 12 12 0 1 1 34 40 M 50 50 v 20"
                 style={style as object} />
  }
  if (unit.icon === "Att Helicopter") {
    return <path d="M 20 36 L 80 64 L 80 36 L 20 64 Z M 50 50 v 20"
                 style={style as object} />
  }
}

function supply(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (unit.icon === "Supply") {
    const radius = 17
    const ff = radius * Math.sin(Math.PI/4)
    const y = 48
    return (
      <g>
        <circle cx="50" cy={y} r={radius} style={style as object} />
        <path d={
                `M 2 66 h 96 M ${50-radius} ${y} h ${radius*2} M 50 ${y-radius} v ${radius*2}` +
                  ` M ${50 - ff} ${y - ff} L ${50 + ff} ${y + ff}` +
                  ` M ${50 - ff} ${y + ff} L ${50 + ff} ${y - ff}`
              }
              style={style as object} />
      </g>
    )
  }
  if (unit.icon === "Air Supply") {
    return <path d="M 20 32 L 80 60 L 80 32 L 20 60 Z M 2 66 h 96"
                 style={style as object} />
  }
}

function Headquarters(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (unit.icon === "Headquarters") {
    return <path d="M 2 22 h 46.5 v 26.5 h -46.5 z M 51.5 51.5 h 46.5 v 26.5 h -46.5 z"
                 style={style as object} />
  }
}

function engineer(unit: Unit, style: SVGStyle): React.JSX.Element | undefined {
  if (unit.icon === "Engineer") {
    return <path d="M 20 65 L 20 35 L 80 35 L 80 65 M 50 65 L 50 35"
                 style={style as object} />
  }
  if (unit.icon === "Armored Engineer") {
    return <path d="M 32 59 L 32 42 L 68 42 L 68 59 M 50 59 L 50 42"
                 style={style as object} />
  }
}

