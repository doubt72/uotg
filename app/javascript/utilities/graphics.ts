import Map from "../engine/Map"
import { Coordinate } from "./commonTypes"

export function colorblind(): boolean {
  if (typeof localStorage === "undefined") { return false }
  return localStorage.getItem("colorblind") === "true"
}

export function colorBaseLookup(key: string): string {
  return {
    primary: "#40476D", secondary: "#D5C7BC", alert: "#BA3B46", highlight: "#1EA896",

    counterRed: "#E00",

    failRed: "#A00", passBlue: "#00A", passGreen: "#070",
  }[key] ?? "#777"
}

export function colorLookup(key: string): string {
  const rc = {
    counterRed: "#A0A",

    failRed: "#E00", passBlue: "#00A", passGreen: "#A0A",
  }[key]
  return (!colorblind() || !rc) ? colorBaseLookup(key) : rc
}

export function primaryColor(): string { return colorLookup("primary") }
export function secondaryColor(): string { return colorLookup("secondary") }
export function alertColor(): string { return colorLookup("alert") }
export function highlightColor(): string { return colorLookup("highlight") }

export function counterRed(): string { return colorLookup("counterRed") }

export function failRed(): string { return colorLookup("failRed") }
export function passBlue(): string { return colorLookup("passBlue") }
export function passGreen(): string { return colorLookup("passGreen") }

export const clearColor = "rgba(0,0,0,0)"

export function deHTML(text: string): string {
  return text.replace(/(<([^>]+)>)/ig,"")
}

export function xCorner(map: Map, x: number, i: number): number {
  return x - map.radius * Math.cos((i-0.5)/3 * Math.PI)
}

export function yCorner(map: Map, y: number, i: number): number {
  return y - map.radius * Math.sin((i-0.5)/3 * Math.PI)
}

export function baseHexCoords(map: Map, loc: Coordinate): string {
  return [0, 1, 2, 3, 4, 5, 6].map(i => {
    return `${xCorner(map, loc.x, i)},${yCorner(map, loc.y, i)}`
  }).join(" ")
}

export const yMapOffset = 160