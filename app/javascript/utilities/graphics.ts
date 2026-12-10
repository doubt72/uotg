import Map from "../engine/Map"
import Marker from "../engine/Marker";
import { Coordinate } from "./commonTypes"

export type SVGPathArray = (string | number)[]
export type SVGStyle = {
  fill?: string;
  stroke?: string;
  strokeWidth?: number;
  strokeLinecap?: string;
  strokeLinejoin?: string;
  strokeDasharray?: number[];
  fontFamily?: string;
}

export type PathLayout = {
  path: string;
  style: SVGStyle;
}

export type CircleLayout = {
  x: number;
  y: number;
  r: number;
  style: SVGStyle;
}

export type TextLayout = {
  value: number | string, size: number, x: number, y: number, style: SVGStyle,
  anchor?: "start" | "middle" | "end",
}

export type HelpLayout = {
  path: string, style: SVGStyle, size: number, opacity: number;
  texts: { x: number, y: number, value: string }[]; tStyle: SVGStyle;
  x0?: number; y0?: number;
}

export type ActionButtonLayout = {
  path: string, color: string, text: string, tColor: string,
  size: number, tX: number, tY: number, action: string,
}

export type CounterLayout = {
  name?: string, value?: number | string, x: number, y: number, size: number,
  style?: SVGStyle, tStyle?: SVGStyle, path?: string, icon?: string,
}

export type MarkerLayout = {
  path?: string, style?: SVGStyle, text: TextLayout,
}

export function factionColorLookup(key: string): string {
  if (colorblind()) {
    return {
      ussr: "#BBF", usa: "#BBF", uk: "#BBF", fra: "#BBF", pol: "#BBF", chi: "#BBF",
      ger: "#DD4", ita: "#DD4", jap: "#DD4", fin: "#DD4",
      un: "#BBF", nato: "#BBF",
      nk: "#DD4", chc: "#DD4", wp: "#DD4",
      red: "#DD4", blue: "#BBF",
    }[key] ?? "#777"
  }
  return {
    ussr: "#DA7", usa: "#BC7", uk: "#DC9", fra: "#BBF", pol: "#F99", chi: "#BBF",
    ger: "#BBB", ita: "#9DC", jap: "#DD4", fin: "#BBF",
    un: "#009EDB", nato: "#004990",
    nk: "#ED1C27", chc: "#D00", wp: "#B00",
    red: "#B00", blue: "#00B",
    // frf: "#BBF",, alm: "#FA9",
    // axm: "#8CD", vcf: "#BBF",
    // none: "white", fort: "white",
    // sa: "#DC9", can: "#DC9", aus: "#DC9", nz: "#DC9", ind: "#DC9", bra: "#BC7",
    // bel: "#FA9", dut: "#FA9", nor: "#FA9", yug: "#FA9", gre: "#FA9",
    // bul: "#8CD", hun: "#8CD", rom: "#8CD", slv: "#8CD", cro: "#8CD",
    // rsp: "#DAD", eth: "#FA9", bol: "#FA9", kuo: "#ECF",
    // nsp: "#FC5", chc: "#F9A", chb: "#8CD", chg: "#8CD", par: "#8CD",
    // doi: "#FC9", isr: "#CCE",
    // com: "#F9A", pak: "#9DB", vie: "#F9A",
    // arl: "#9DB", syr: "#9DB", jor: "#9DB", egy: "#9DB",

    // cze: "#FA9",
  }[key] ?? "#777"
}

export function factionTextLookup(key: string): string {
  if (colorblind()) { return "#000" }
  return {
    un: "#FFF", nato: "#FFF",
    nk: "#FFF", chc: "#FFF", wp: "#FFF",
    red: "#FFF", blue: "#FFF",
  }[key] ?? "#000"
}

export function factionControlLookup(key: string): string {
  if (colorblind()) {
    return {
      ussr: "#BBF", usa: "#BBF", uk: "#BBF", fra: "#BBF", pol: "#BBF", chi: "#BBF",
      ger: "#DD4", ita: "#DD4", jap: "#DD4", fin: "#DD4",
      un: "#BBF", nato: "#BBF",
      nk: "#DD4", chc: "#DD4", wp: "#DD4",
      red: "#DD4", blue: "#BBF",
    }[key] ?? "#777"
  }
  return {
    ussr: "#DA7", usa: "#570", uk: "#DC9", fra: "#EEE", pol: "#BBB", chi: "#F00",
    ger: "#BBB", ita: "#9DC", jap: "#FFF", fin: "#77D",
    un: "#009EDB", nato: "#004990",
    nk: "#D00", chc: "#B00", wp: "#B00",
    red: "#B00", blue: "#00B",
    // frf: "#FFF", alm: "#FA9",
    // axm: "#8CD", vcf: "#FFF",
    // none: "white", fort: "white",
    // sa: "#DC9", can: "#DC9", aus: "#DC9", nz: "#DC9", ind: "#DC9", bra: "#570",
    // bel: "#EEE", dut: "#EEE", nor: "#EEE", yug: "#CCC", gre: "#EEE",
    // bul: "#BBB", hun: "#BBB", rom: "#BBB", slv: "#BBB", cro: "#BBB",
    // rsp: "#5D0080", eth: "#EEE", bol: "#EEE", kuo: "#EEE",
    // nsp: "#FFC400", chc: "#B00", chb: "#EEE", chg: "#D00", par: "#EEE",
    // doi: "#EEE", isr: "#FFF",
    // com: "#EEE", pak: "#EEE", vie: "#EEE",
    // arl: "#EEE", syr: "#EEE", jor: "#EEE", egy: "#EEE",

    // cze: "#EEE",
  }[key] ?? "#777"
}

export function colorblind(): boolean {
  if (typeof localStorage === "undefined") { return false }
  return localStorage.getItem("colorblind") === "true"
}

export function colorBaseLookup(key: string): string {
  return {
    primary: "#40476D", secondary: "#D5C7BC", alert: "#BA3B46", highlight: "#1EA896",

    counterRed: "#E00", counterRedText: "#B00", counterYellow: "#FF7", counterGreen: "#090",
  
    grass: "#D0EED0", arid: "#E7E7CF", desert: "#EEB", snow: "#EEE", mud: "#DFD7C7",

    selectColor: "#E00", selectTargetColor: "#E70", selectSupportColor: "#0A0", selectLastColor: "#55E",

    failRed: "#A00", passBlue: "#00A", passGreen: "#070",
  }[key] ?? "#777"
}

export function colorLookup(key: string): string {
  const rc = {
    counterRed: "#A0A", counterRedText: "#909", counterYellow: "#EE0", counterGreen: "#00A",

    selectColor: "#E00", selectTargetColor: "#E0E", selectSupportColor: "#55E", selectLastColor: "#55E",

    failRed: "#E00", passBlue: "#00A", passGreen: "#A0A",
  }[key]
  return (!colorblind() || !rc) ? colorBaseLookup(key) : rc
}

export function primaryColor(): string { return colorLookup("primary") }
export function secondaryColor(): string { return colorLookup("secondary") }
export function alertColor(): string { return colorLookup("alert") }
export function highlightColor(): string { return colorLookup("highlight") }

export function grassColor(): string { return colorLookup("grass") }
export function aridColor(): string { return colorLookup("arid") }
export function desertColor(): string { return colorLookup("desert") }
export function mudColor(): string { return colorLookup("mud") }
export function snowColor(): string { return colorLookup("snow") }

export function counterRed(): string { return colorLookup("counterRed") }
export function counterRedText(): string { return colorLookup("counterRed") }
export function counterGreen(): string { return colorLookup("counterGreen") }
export function counterYellow(): string { return colorLookup("counterYellow") }

export function failRed(): string { return colorLookup("failRed") }
export function passBlue(): string { return colorLookup("passBlue") }
export function passGreen(): string { return colorLookup("passGreen") }

export function selectColor(): string { return colorLookup("selectColor") }
export function selectTargetColor(): string { return colorLookup("selectTargetColor") }
export function selectSupportColor(): string { return colorLookup("selectSupportColor") }
export function selectLastColor(): string { return colorLookup("selectLastColor") }

export const shadedHexColor = "rgba(0,0,0,0.3)"
export const greenHexColor = "rgba(0,255,0,0.15)"
export const yellowHexColor = "rgba(255,255,0,0.15)"
export const redHexColor = "rgba(255,0,0,0.15)"

export const clearColor = "rgba(0,0,0,0)"

export function weatherBackgrounds(marker: Marker, map?: Map): {
  sky: string, skyText: string, ground: string, groundText: string
} {
  const skyColor: { [index: string]: string } = {
    Clear: "#CCF", Rain: "#00B", Snow: "#DDD",
  }
  const skyTextColor: { [index: string]: string } = {
    Clear: "#000", Rain: "#FFF", Snow: "#000",
  }
  let ground: string = marker.value2 as string
  if (marker.value2 === "Dry") {
    ground = map?.baseTerrain ?? "Grass"
  }
  const groundColor: { [index: string]: string } = {
    Grass: "#8A8", Arid: "#CB9", Desert: "#CC8", Snow: "#DDD", Mud: "#975",
  }
  const groundTextColor: { [index: string]: string } = {
    Grass: "#FFF", Arid: "#FFF", Desert: "#000", Snow: "#000",  Mud: "#FFF",
  }
  return {
    sky: skyColor[marker.value as string], skyText: skyTextColor[marker.value as string],
    ground: groundColor[ground], groundText: groundTextColor[ground]
  }
}

export function iconSymbols(key: string): string {
  return {
    yes: "✓", no: "×", undo: "-", fire: "F", move: "M", assault: "A", rout: "R", check: "?",
    smoke: "S", entrench: "E", clear: "C",
  }[key] ?? "?"
}

export function deHTML(text: string): string {
  return text.replace(/(<([^>]+)>)/ig,"")
}

export function xCorner(map: Map, x: number, i: number): number {
  return x - map.radius * Math.cos((i-0.5)/3 * Math.PI)
}

export function yCorner(map: Map, y: number, i: number): number {
  return y - map.radius * Math.sin((i-0.5)/3 * Math.PI)
}

export function baseCounterPath(x: number, y: number): string {
  return roundedRectangle(x, y, 80, 80, 7)
}

export function baseHexCoords(map: Map, loc: Coordinate): string {
  return [0, 1, 2, 3, 4, 5, 6].map(i => {
    return `${xCorner(map, loc.x, i)},${yCorner(map, loc.y, i)}`
  }).join(" ")
}

export function roundedRectangle(
  x: number, y: number, width: number, height: number, corner: number = 10
): string {
  return [
    "M", x+corner, y,
    "L", x+width-corner, y, "A", corner, corner, 0, 0, 1, x+width, y+corner,
    "L", x+width, y+height-corner, "A", corner, corner, 0, 0, 1, x+width-corner, y+height,
    "L", x+corner, y+height, "A", corner, corner, 0, 0, 1, x, y+height-corner,
    "L", x, y+corner, "A", corner, corner, 0, 0, 1, x+corner, y, "z"
  ].join(" ")
}

export function circlePath(loc: Coordinate, r: number): string {
  return [
    "M", loc.x, loc.y-r, "A", r, r, 0, 0, 1, loc.x, loc.y+r,
    "A", r, r, 0, 0, 1, loc.x, loc.y-r, "z"].join(" ")
}

export function squarePath(loc: Coordinate, r: number = 10): string {
  return [
    "M", loc.x-r, loc.y-r, "L", loc.x+r, loc.y-r, "L", loc.x+r, loc.y+r,
    "L", loc.x-r, loc.y+r, "z"].join(" ")
}

export function hexPath(loc: Coordinate, r: number, rotated: boolean): string {
  let a = (rotated ? -0.5 : -1)/3 * Math.PI
  let path = ["M", loc.x + r * Math.cos(a), loc.y + r * Math.sin(a)]
  for (let i = 0; i < 5; i++) {
    a = (i + (rotated ? 0.5 : 0))/3 * Math.PI
    path = path.concat(["L", loc.x + r * Math.cos(a), loc.y + r * Math.sin(a)])
  }
  path.push("z")
  return path.join(" ")
}

export const yMapOffset = 160