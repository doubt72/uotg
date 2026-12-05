import React from "react";
import { clearColor, factionControlLookup } from "../../../utilities/graphics";
import Map from "../../../engine/Map";
import CamoPatternGrass from "./patterns/CamoPatternGrass";
import CamoPatternUrban from "./patterns/CamoPatternUrban";
import CamoPatternDesert from "./patterns/CamoPatternDesert";
import CamoPatternMud from "./patterns/CamoPatternMud";
import CamoPatternSnow from "./patterns/CamoPatternSnow";
import CamoPatternArid from "./patterns/CamoPatternArid";

interface MapHexPatternProps {
  map?: Map;
  rotated?: boolean;
}

export default function MapHexPatterns({ map, rotated }: MapHexPatternProps) {
  const darkStyle = { fill: "rgba(0,0,0,0.16)" }
  const darkerStyle = { fill: "rgba(0,0,0,0.33)" }
  const forestStyle = { fill: "#070" }
  const jungleStyle = { fill: clearColor, stroke: "#282", strokeWidth: 0.16 }
  const marshStyle = { fill: clearColor, stroke: "#282", strokeWidth: 0.33 }

  const triangle = (cx: number, cy: number) => {
    let path: (number | string)[] = []
    let letter = "M"
    const size = 3
    for (let i = 0; i < 4; i++) {
      path = path.concat([
        letter, cx + size * Math.sin(2*i/3 * Math.PI), cy - size * Math.cos(2*i/3 * Math.PI)
      ])
      letter = "L"
    }
    return path.join(" ")
  }

  const nationalControlPattern = (nation: string) => {
    const key = `faction-${nation}`
    return (
      <pattern key={key} id={key} x="0" y="0" patternUnits="objectBoundingBox"
               width={1} height={1} viewBox="0 0 100 100">
        <rect x="0" y="0" width="100" height="100" style={{ fill: factionControlLookup(nation) }}/>
        <image x="0" y="0" height="100" width="100" xlinkHref={`/assets/units/${nation}.svg`}/>
      </pattern>
    )
  }

  const nations = [
    "ussr", "usa", "uk", "fra", "pol", "chi",
    "ger", "ita", "jap", "fin",
    "un", "nato",
    "nk", "chc", "wp",
    "blue", "red",
  ]

  return (
    <defs>
      { map?.baseTerrain === "Grass" ? <CamoPatternGrass /> : "" }
      { map?.baseTerrain === "Arid" ? <CamoPatternArid /> : "" }
      { map?.baseTerrain === "Desert" ? <CamoPatternDesert /> : "" }
      { map?.baseTerrain === "Mud" ? <CamoPatternMud /> : "" }
      { map?.baseTerrain === "Snow" ? <CamoPatternSnow /> : "" }
      <pattern id="forest-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               width="9" height="15.6" viewBox="0 0 2 3.46">
        <circle cx="0" cy="-0.866" r="0.8" style={forestStyle} />
        <circle cx="2" cy="-0.866" r="0.8" style={forestStyle} />
        <circle cx="1" cy="0.866" r="0.8" style={forestStyle} />
        <circle cx="0" cy="2.598" r="0.8" style={forestStyle} />
        <circle cx="2" cy="2.598" r="0.8" style={forestStyle} />
        <circle cx="1" cy="4.330" r="0.8" style={forestStyle} />
      </pattern>
      <pattern id="light-forest-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               width="9" height="15.6" viewBox="0 0 2 3.46">
        <circle cx="0" cy="-0.866" r="0.4" style={forestStyle} />
        <circle cx="2" cy="-0.866" r="0.4" style={forestStyle} />
        <circle cx="1" cy="0.866" r="0.4" style={forestStyle} />
        <circle cx="0" cy="2.598" r="0.4" style={forestStyle} />
        <circle cx="2" cy="2.598" r="0.4" style={forestStyle} />
        <circle cx="1" cy="4.330" r="0.4" style={forestStyle} />
      </pattern>
      <pattern id="dense-forest-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               width="9" height="15.6" viewBox="0 0 2 3.46">
        <rect width="2" height="3.46" opacity="0.333" style={forestStyle}/>
        <circle cx="0" cy="-0.866" r="0.8" style={forestStyle} />
        <circle cx="2" cy="-0.866" r="0.8" style={forestStyle} />
        <circle cx="1" cy="0.866" r="0.8" style={forestStyle} />
        <circle cx="0" cy="2.598" r="0.8" style={forestStyle} />
        <circle cx="2" cy="2.598" r="0.8" style={forestStyle} />
        <circle cx="1" cy="4.330" r="0.8" style={forestStyle} />
      </pattern>
      <pattern id="jungle-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               width="10" height="17.5" viewBox="0 0 2 3.46">
        <rect width="2" height="3.46" opacity="0.333" style={{ fill: "#3B3" }}/>
        <circle cx="0" cy="-0.866" r="0.75" style={jungleStyle} />
        <circle cx="2" cy="-0.866" r="0.75" style={jungleStyle} />
        <circle cx="1" cy="0.866" r="0.75" style={jungleStyle} />
        <circle cx="0" cy="2.598" r="0.75" style={jungleStyle} />
        <circle cx="2" cy="2.598" r="0.75" style={jungleStyle} />
        <circle cx="1" cy="4.330" r="0.75" style={jungleStyle} />
        <circle cx="0" cy="0.3" r="1" style={jungleStyle} />
        <circle cx="2" cy="0.3" r="1" style={jungleStyle} />
        <circle cx="1" cy="2.032" r="1" style={jungleStyle} />
        <circle cx="0" cy="3.764" r="1" style={jungleStyle} />
        <circle cx="2" cy="3.764" r="1" style={jungleStyle} />
      </pattern>
      <pattern id="sand-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               patternTransform={ rotated ? "rotate(90)" : "" }
               width="20" height="20" viewBox="0 0 16 16">
        <rect width="16" height="16" opacity="0.7" style={{ fill: "#DD8" }}/>
        <circle cx="1" cy="1" r="0.8" style={darkStyle} />
        <circle cx="4" cy="1" r="0.8" style={darkStyle} />
        <circle cx="7" cy="1" r="0.8" style={darkStyle} />
        <circle cx="9" cy="9" r="0.8" style={darkStyle} />
        <circle cx="12" cy="9" r="0.8" style={darkStyle} />
        <circle cx="15" cy="9" r="0.8" style={darkStyle} />
      </pattern>
      <pattern id="rough-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               patternTransform={ rotated ? "rotate(90)" : "" }
               width="20" height="20" viewBox="0 0 16 16">
        <path d={triangle(3, 3)} style={darkerStyle} />
        <path d={triangle(8, 3)} style={darkerStyle} />
        <path d={triangle(0, 11)} style={darkerStyle} />
        <path d={triangle(11, 11)} style={darkerStyle} />
        <path d={triangle(16, 11)} style={darkerStyle} />
      </pattern>
      <pattern id="marsh-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               patternTransform={ rotated ? "rotate(90)" : "" }
               width="24" height="24" viewBox="0 0 10 10">
        <rect width="10" height="10" opacity="0.5" style={{ fill: "#DFF" }}/>
        <path d="M 1 9 L 5 9 M 3 9 L 1.5 7.5 M 3 9 L 4.5 7.5 M 3 9 L 3 7" style={marshStyle} />
        <path d="M 5 4 L 9 4 M 7 4 L 5.5 2.5 M 7 4 L 8.5 2.5 M 7 4 L 7 2" style={marshStyle} />
      </pattern>
      <pattern id="polder-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               patternTransform={ rotated ? "rotate(90)" : "" }
               width="30" height="30" viewBox="0 0 16 16">
        <rect width="16" height="16" opacity="0.5" style={{ fill: "#DFF" }}/>
        <rect x="-4" y="-4" width="8" height="8" opacity="0.1"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#00E" }}/>
        <rect x="1" y="1" width="8" height="8" opacity="0.1"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#00E" }}/>
        <rect x="6" y="6" width="8" height="8" opacity="0.1"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#00E" }}/>
        <rect x="11" y="11" width="8" height="8" opacity="0.1"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#00E" }}/>
        <rect x="-4" y="11" width="8" height="8" opacity="0.1"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#00E" }}/>
        <rect x="11" y="-4" width="8" height="8" opacity="0.1"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#00E" }}/>
      </pattern>
      <pattern id="bocage-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               patternTransform={ rotated ? "rotate(90)" : "" }
               width="30" height="30" viewBox="0 0 16 16">
        <rect x="-4" y="-4" width="8" height="8" opacity="0.33"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#070" }}/>
        <rect x="1" y="1" width="8" height="8" opacity="0.33"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#070" }}/>
        <rect x="6" y="6" width="8" height="8" opacity="0.33"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#070" }}/>
        <rect x="11" y="11" width="8" height="8" opacity="0.33"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#070" }}/>
        <rect x="-4" y="11" width="8" height="8" opacity="0.33"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#070" }}/>
        <rect x="11" y="-4" width="8" height="8" opacity="0.33"
              style={{ fill: "rgba(0,0,0,0)", strokeWidth: 0.5, stroke: "#070" }}/>
      </pattern>
      <pattern id="tundra-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               patternTransform={ rotated ? "rotate(90)" : "" }
               width="20" height="20" viewBox="0 0 16 16">
        <rect width="16" height="16" opacity="0.2" style={{ fill: "#FFF" }}/>
        <circle cx="1" cy="1" r="1" style={darkStyle} />
        <circle cx="4" cy="1" r="1" style={darkStyle} />
        <circle cx="9" cy="9" r="1" style={darkStyle} />
        <circle cx="12" cy="9" r="1" style={darkStyle} />
      </pattern>
      <pattern id="city-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               patternTransform={ rotated ? "rotate(90)" : "" }
               width="25" height="25" viewBox="0 0 16 16">
        <rect width="16" height="16" opacity="0.5" style={{ fill: "#CCC" }}/>
        <path d="M 0 1 L 16 1" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 0 5 L 16 5" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 0 9 L 16 9" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 0 13 L 16 13" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 1 0 L 1 16" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 5 0 L 5 16" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 9 0 L 9 16" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 13 0 L 13 16" opacity={0.25} style={{ stroke: "#000"}} />
      </pattern>
      <pattern id="major-city-pattern" x="0" y="0" patternUnits="userSpaceOnUse"
               patternTransform={ rotated ? "rotate(90)" : "" }
               width="25" height="25" viewBox="0 0 16 16">
        <rect width="16" height="16" opacity="0.5" style={{ fill: "#777" }}/>
        <path d="M 0 1 L 16 1" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 0 5 L 16 5" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 0 9 L 16 9" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 0 13 L 16 13" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 1 0 L 1 16" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 5 0 L 5 16" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 9 0 L 9 16" opacity={0.25} style={{ stroke: "#000"}} />
        <path d="M 13 0 L 13 16" opacity={0.25} style={{ stroke: "#000"}} />
      </pattern>

      {nations.map(n => nationalControlPattern(n))}
    </defs>
  )
}
