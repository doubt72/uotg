import Counter from "../engine/Counter";

export type Player = 1 | 2;
export type NumberBoolean = 0 | 1;
export type MapDirection = 1 | 2 | 3 | 4 | 5 | 6
export type ExtendedDirection = MapDirection | 1.5 | 2.5 | 3.5 | 4.5 | 5.5 | 6.5

export class Coordinate {
  x: number;
  y: number;

  constructor(x: number, y: number) {
    this.x = x
    this.y = y
  }

  // onSegment(p: Coordinate, q: Coordinate): boolean
  // { 
  //   const delta = 0.0000001 // deal with floating point precision issues
  //   if (this.x <= Math.max(p.x, q.x) + delta && this.x >= Math.min(p.x, q.x) - delta &&
  //       this.y <= Math.max(p.y, q.y) + delta && this.y >= Math.min(p.y, q.y) - delta) {
  //     return true
  //   }
  //   return false 
  // }

  // get tuple(): [number, number] {
  //   return [this.x, this.y]
  // }

  // xDelta(xv: number): Coordinate {
  //   return new Coordinate(this.x + xv, this.y)
  // }

  // yDelta(yv: number): Coordinate {
  //   return new Coordinate(this.x, this.y + yv)
  // }

  // delta(xv: number, yv: number): Coordinate {
  //   return new Coordinate(this.x + xv, this.y + yv)
  // }

  // xShift(xv: number) {
  //   this.x = this.x + xv
  // }

  // yShift(yv: number) {
  //   this.y = this.y + yv
  // }
}

export type HexOpenType = number | true | false | "Red" | "Yellow" | "Green" | "All" | "Enemy"

export type UnitSize = "Brigade" | "Division" | "Battalion" | "Company"

export type MarkerType = "Initiative" | "Turn" | "Weather" | "Command Bonus" | "Spare Supply" |
  "Fatigue" | "Conditions"

export type BaseTerrainType = "Grass" | "Arid" | "Desert" | "Snow" | "Mud"

export type Elevation = 0 | 1 | 2 | 3 | 4 | 5

export type TerrainType = "Open" | "Forest" | "Light Woods" | "Dense Forest" | "Marsh" | "Sand" |
  "Ocean" | "Jungle" | "Bocage" | "Rough" | "Tundra" | "Glacier" | "Polder" | "Lake" |
  "Offmap" | "Offmap 1" | "Offmap 2"

export type RoadType = "Primary" | "Secondary" | "Tertiary" | "Track"

export type BorderType = "River" | "Major River" | "Shore" | "Steep" | "Escarpment" | "Impassible"

export type UrbanType = "Town" | "City" | "Major City"

export type TerrainAttributes = {
  move: number,
  hardMove: number,
  shock: number,
  defensible: number,
}

export type BorderAttributes = {
  move: number,
  shock: number,
  attack: number,
  bridge: number,
}

export type CounterSelectionTarget = {
  loc: Coordinate,
  counter: Counter,
}
