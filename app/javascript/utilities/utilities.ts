import { Coordinate, MapDirection, Player } from "./commonTypes"

export const titleName = "Hex by Hex"
export const subtitleName = "Light Operational Battle System"
export const serverVersion = "0.1"

export function codeToName(code: string): string {
  const lookup = [
    { name: "Soviet", code: "ussr" },
    { name: "American", code: "usa" },
    { name: "British", code: "uk" },
    { name: "French", code: "fra" },
    { name: "Chinese", code: "chi" },
    { name: "Polish", code: "pol" },
    { name: "United Nations", code: "un" },
    { name: "South Korean", code: "sk" },
    { name: "Indian", code: "doi" },
    { name: "Israeli", code: "isr" },
    { name: "NATO", code: "nato" },
    { name: "German", code: "ger" },
    { name: "Italian", code: "ita" },
    { name: "Japanese", code: "jap" },
    { name: "Finnish", code: "fin" },
    { name: "Warsaw Pact", code: "wp" },

    { name: "Blue Force", code: "blue" },
    { name: "Red Force", code: "red" },
  ]

  for (const rec of lookup) {
    if (rec.code === code) {
      return rec.name
    }
  }

  return "Unknown"
}

export function otherPlayer(p: Player) { return p === 1 ? 2 : 1 }

export function normalDir(dir: number): MapDirection {
  if (dir > 6.5) { return dir - 6 as MapDirection }
  if (dir < 1) { return dir + 6 as MapDirection }
  return dir as MapDirection
}

// This is the format we get from the backend, in UTC
export function nowUTCString(): string {
  const date = new Date()
  const year = date.getUTCFullYear()
  const mon = ("0" + date.getUTCMonth()).slice(-2)
  const day = ("0" + date.getUTCDate()).slice(-2)
  const hour = ("0" + date.getUTCHours()).slice(-2)
  const min = ("0" + date.getUTCMinutes()).slice(-2)
  const sec = ("0" + date.getUTCSeconds()).slice(-2)
  return `${year}-${mon}-${day}T${hour}:${min}:${sec}Z`
}

export function getFormattedDate(date: [number, number, number]): string {
  const [year, month, day] = date
  const months = [
    "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"    
  ]
  
  return `${months[month - 1]} ${day}, ${year}`
}

export function coordinateToLabel(loc: Coordinate): string {
  return `${("0" + loc.x).slice(-2)}${("0" + loc.y).slice(-2)}`
}

export function neightborCoordinate(hex: Coordinate, dir: MapDirection): Coordinate {
  const offset = Math.abs(hex.y%2)
  return [
    new Coordinate(hex.x - 1, hex.y),
    new Coordinate(hex.x - 1 + offset, hex.y - 1),
    new Coordinate(hex.x + offset, hex.y - 1),
    new Coordinate(hex.x + 1, hex.y),
    new Coordinate(hex.x + offset, hex.y + 1),
    new Coordinate(hex.x - 1 + offset, hex.y + 1),
  ][dir - 1]
}

export type DiceResult = {
  result: number,
  components: number[],
  type: string,
}

export function rolld10(): DiceResult {
  const roll = Math.floor(Math.random() * 10) + 1
  return { result: roll, components: [roll], type: "d10" }
}

export function roll2d10(): DiceResult {
  const one = rolld10().result
  const two = rolld10().result
  return { result: one + two, components: [one, two], type: "2d10" }
}
