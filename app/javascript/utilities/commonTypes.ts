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
}

export type HexOpenType = number | true | false | "Red" | "Yellow" | "Green" | "All" | "Enemy"

export type UnitSize = "Division" | "Brigade" | "Regiment" | "Battalion" | "Company"

export type MarkerType = "Initiative" | "Turn" | "Weather" | "Command Bonus" | "Spare Supply" |
  "Fatigue" | "Conditions"

export type BaseTerrainType = "Grass" | "Arid" | "Desert" | "Snow" | "Mud"

export type Elevation = 0 | 1 | 2 | 3 | 4 | 5

export type TerrainType = "Open" | "Forest" | "Light Woods" | "Dense Forest" | "Marsh" | "Sand" |
  "Ocean" | "Jungle" | "Bocage" | "Rough" | "Tundra" | "Glacier" | "Polder" | "Lake" |
  "Offmap" | "Offmap 1" | "Offmap 2"

export type RoadType = "Primary" | "Secondary" | "Tertiary" | "Track"

export type BridgeType = "Bridge" | "Blown" | "Repair 1" | "Repair 2" | "Repair 3" | "Pontoon" |
  "Build 1" | "Build 2" | "Build 3"

export type BorderType = "River" | "Major River" | "Shore" | "Steep" | "Escarpment" | "Impassible"

export type UrbanType = "Town" | "City" | "Major City" | "Airfield" | "Airport"

export type NameColor = "Black" | "White" | "Red" | "Blue" | "Green"

export type NameSize = "Large" | "Medium" | "Small"

export type NameAnchor = "start" | "middle" | "end"

export type TerrainAttributes = {
  move: number,
  vehicle: number,
  supplyMove: number,
  shock: number,
  defensible: number,
}

export type BorderAttributes = {
  move: number,
  vehicle: number,
  supplyMove: number,
  shock: number,
  attack: number,
  bridge: number,
}

export type CounterSelectionTarget = {
  loc: Coordinate,
  counter: Counter,
}
