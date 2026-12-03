import Map from "../engine/Map"
import { Coordinate } from "./commonTypes"

export type SVGPathArray = (string | number)[]
export type SVGStyle = {
  fill?: string;
  stroke?: string;
  strokeWidth?: number;
  strokeLinecap?: string;
  strokeLinejoin?: string;
  strokeDasharray?: number[];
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


export function factionColorLookup(key: string): string {
  if (colorblind()) return {
    ussr: "#BBF",
    ger: "#E0D044",
    // usa: "#BBF", uk: "#BBF", fra: "#BBF", frf: "#BBF", chi: "#BBF", alm: "#BBF",
    // ita: "#E0D044", jap: "#E0D044", fin: "#E0D044", axm: "#E0D044", vcf: "#BBF",
    // none: "white", fort: "white",
    // sa: "#BBF", can: "#BBF", aus: "#BBF", nz: "#BBF", ind: "#BBF", bra: "#BBF",
    // pol: "#BBF", bel: "#BBF", dut: "#BBF", nor: "#BBF", yug: "#BBF", gre: "#BBF",
    // bul: "#E0D044", hun: "#E0D044", rom: "#E0D044", slv: "#E0D044", cro: "#E0D044",
    // rsp: "#BBF", eth: "#BBF", bol: "#BBF", kuo: "#BBF",
    // nsp: "#E0D044", chc: "#E0D044",  pva: "#E0D044", chb: "#E0D044", chg: "#E0D044", par: "#E0D044",
    // sk: "#BBF", un: "#BBF", doi: "#BBF", isr: "#BBF",
    // com: "#E0D044", nk: "#E0D044", pak: "#E0D044", vie: "#E0D044",
    // arl: "#E0D044", syr: "#E0D044", egy: "#E0D044", jor: "#E0D044",
    // cze: "#BBF",
    red: "#E0D044", blue: "#BBF",
  }[key] ?? "#777"
  return {
    ussr: "#DA7",
    ger: "#BBB",
    // usa: "#BC7", uk: "#DC9", fra: "#BBF", frf: "#BBF", chi: "#ECF", alm: "#FA9",
    // ita: "#9DC", jap: "#E0D044", fin: "#DDD", axm: "#8CD", vcf: "#BBF",
    // none: "white", fort: "white",
    // sa: "#DC9", can: "#DC9", aus: "#DC9", nz: "#DC9", ind: "#DC9", bra: "#BC7",
    // pol: "#FA9", bel: "#FA9", dut: "#FA9", nor: "#FA9", yug: "#FA9", gre: "#FA9",
    // bul: "#8CD", hun: "#8CD", rom: "#8CD", slv: "#8CD", cro: "#8CD",
    // rsp: "#DAD", eth: "#FA9", bol: "#FA9", kuo: "#ECF",
    // nsp: "#FC5", chc: "#F9A", pva: "#F9A", chb: "#8CD", chg: "#8CD", par: "#8CD",
    // sk: "#ACF", un: "#ACF", doi: "#FC9", isr: "#CCE",
    // com: "#F9A", nk: "#F9A", pak: "#9DB", vie: "#F9A",
    // arl: "#9DB", syr: "#9DB", jor: "#9DB", egy: "#9DB",

    // cze: "#FA9",
    red: "#F9A", blue: "#ACF",
  }[key] ?? "#777"
}

export function factionControlLookup(key: string): string {
  if (colorblind()) return {
    ussr: "#BBF",
    ger: "#E0D044",
    // usa: "#BBF", uk: "#BBF", fra: "#BBF", frf: "#BBF", chi: "#BBF", alm: "#BBF",
    // ita: "#E0D044", jap: "#E0D044", fin: "#E0D044", axm: "#E0D044", vcf: "#BBF",
    // none: "white", fort: "white",
    // sa: "#BBF", can: "#BBF", aus: "#BBF", nz: "#BBF", ind: "#BBF", bra: "#BBF",
    // pol: "#BBF", bel: "#BBF", dut: "#BBF", nor: "#BBF", yug: "#BBF", gre: "#BBF",
    // bul: "#E0D044", hun: "#E0D044", rom: "#E0D044", slv: "#E0D044", cro: "#E0D044",
    // rsp: "#BBF", eth: "#BBF", bol: "#BBF", kuo: "#BBF",
    // nsp: "#E0D044", chc: "#E0D044", pva: "#E0D044", chb: "#E0D044", chg: "#E0D044", par: "#E0D044",
    // sk: "#BBF", un: "#BBF", doi: "#BBF", isr: "#BBF",
    // com: "#E0D044", nk: "#E0D044", pak: "#E0D044", vie: "#E0D044",
    // arl: "#E0D044", syr: "#E0D044", egy: "#E0D044", jor: "#E0D044",

    // cze: "#BBF",
    red: "#E0D044", blue: "#BBF",
  }[key] ?? "#777"
  return {
    ussr: "#DA7",
    ger: "#BBB",
    // usa: "#570", uk: "#DC9", fra: "#EEE", frf: "#FFF", chi: "#EEE", alm: "#FA9",
    // ita: "#9DC", jap: "#FFF", fin: "#BBB", axm: "#8CD", vcf: "#FFF",
    // none: "white", fort: "white",
    // sa: "#DC9", can: "#DC9", aus: "#DC9", nz: "#DC9", ind: "#DC9", bra: "#570",
    // pol: "#CCC", bel: "#EEE", dut: "#EEE", nor: "#EEE", yug: "#CCC", gre: "#EEE",
    // bul: "#BBB", hun: "#BBB", rom: "#BBB", slv: "#BBB", cro: "#BBB",
    // rsp: "#5D0080", eth: "#EEE", bol: "#EEE", kuo: "#EEE",
    // nsp: "#FFC400", chc: "#B00", pva: "#B00", chb: "#EEE", chg: "#D00", par: "#EEE",
    // sk: "#EEE", un: "#07B", doi: "#EEE", isr: "#FFF",
    // com: "#EEE", nk: "#D00", pak: "#EEE", vie: "#EEE",
    // arl: "#EEE", syr: "#EEE", jor: "#EEE", egy: "#EEE",

    // cze: "#EEE",
    red: "#BBB", blue: "#BBB",
  }[key] ?? "#777"
}

export function colorblind(): boolean {
  if (typeof localStorage === "undefined") { return false }
  return localStorage.getItem("colorblind") === "true"
}

export function colorBaseLookup(key: string): string {
  return {
    primary: "#40476D", secondary: "#D5C7BC", alert: "#BA3B46", highlight: "#1EA896",

    counterRed: "#E00",

    selectColor: "#E00", selectTargetColor: "#E70", selectSupportColor: "#0A0", selectLastColor: "#55E",

    failRed: "#A00", passBlue: "#00A", passGreen: "#070",
  }[key] ?? "#777"
}

export function colorLookup(key: string): string {
  const rc = {
    counterRed: "#A0A",

    selectColor: "#E00", selectTargetColor: "#E0E", selectSupportColor: "#55E", selectLastColor: "#55E",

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

export function selectColor(): string { return colorLookup("selectColor") }
export function selectTargetColor(): string { return colorLookup("selectTargetColor") }
export function selectSupportColor(): string { return colorLookup("selectSupportColor") }
export function selectLastColor(): string { return colorLookup("selectLastColor") }

export const shadedHexColor = "rgba(0,0,0,0.3)"
export const greenHexColor = "rgba(0,255,0,0.15)"
export const yellowHexColor = "rgba(255,255,0,0.15)"
export const redHexColor = "rgba(255,0,0,0.15)"

export const clearColor = "rgba(0,0,0,0)"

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
  return roundedRectangle(x, y, 80, 80, 4)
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