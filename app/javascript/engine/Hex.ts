import {
  BorderType, BridgeType, Coordinate, Elevation, ExtendedDirection, MapDirection, NameAnchor, NameColor, NameSize, Player,
  RoadType, TerrainType, UrbanType
} from "../utilities/commonTypes"
import Map from "./Map"
import { baseHexCoords } from "../utilities/graphics";
import { coordinateToLabel, normalDir } from "../utilities/utilities";
import Terrain from "./Terrain";

export type HexData = {
  t: TerrainType,          // terrain
  // d?: ExtendedDirection;    //   direction (if terrain is directional)
  h?: Elevation,            // elevation
  r?: {                     // road
    t?: RoadType,           //   type
    d: MapDirection[],      //   direction/endpoints
  },
  sr?: {                    // secondary road
    t?: RoadType,           //   type
    d: MapDirection[],      //   direction/endpoints
  },
  br?: { t: BridgeType, d: MapDirection }[],
  rr?: {                    // railroad
    d: MapDirection[],      //   directions/endpoints
  },
  b?: {                     // border
    t?: BorderType,         //   type
    e?: MapDirection[],     //   edges
  },
  u?: {                     // urban areas/towns
    t?: UrbanType,          //   type
    e?: MapDirection[],     //   edges
  },
  vp?: [ Player, number ],  // victory hexes initial value
  n?: {                     // name
    t: string,              //   text of name
    s: NameSize             //   size
    c: NameColor,           //   color
    d: ExtendedDirection,   //   direction
    x: number,              //   distance (1.0 = one side)
    a: NameAnchor           //   SVG text anchor
  } 
  offmap?: boolean,         // true if used for offmap displays
}

export type Bridge = {
  type: BridgeType, dir: MapDirection,
}
export default class Hex {
  _map: Map;
  _mapCoord: Coordinate;
  _baseTerrain: TerrainType;
  _terrain: Terrain;
  _elevation: Elevation;

  _road?: RoadType;
  _roadDirections?: MapDirection[];
  _secondRoad?: RoadType;
  _secondRoadDirections?: MapDirection[];
  _bridge: Bridge[];

  _railroad: boolean;
  _railroadDirections?: MapDirection[];

  _border?: BorderType;
  _borderEdges?: MapDirection[];

  _urban?: UrbanType;
  _urbanEdges?: MapDirection[];

  _victoryPoint?: Player;
  _victoryPointValue?: number;

  _name?: string;
  _nameSize?: NameSize;
  _nameColor?: NameColor;
  _nameDirection?: ExtendedDirection;
  _nameDistance?: number;
  _nameAnchor?: NameAnchor;

  _offmap: boolean;

  constructor(coord: Coordinate, data: HexData, map: Map) {
    this._map = map
    this._mapCoord = coord
    this._baseTerrain = data.t
    this._terrain = new Terrain(this)
    this._elevation = data.h ?? 0
    if (!!data.r) {
      this._road = data.r.t
      this._roadDirections = data.r?.d
    }
    if (!!data.sr) {
      this._secondRoad = data.sr.t
      this._secondRoadDirections = data.sr?.d
    }
    this._bridge = []
    if (!!data.br) {
      this._bridge = data.br.map(br => { return { type: br.t, dir: br.d } })
    }
    this._railroad = !!data.rr
    if (this._railroad) {
      this._railroadDirections = data.rr?.d
    }
    if (!!data.b) {
      this._border = data.b?.t
      this._borderEdges = data.b.e
    }
    if (!!data.u) {
      this._urban = data.u.t
      this._urbanEdges = data.u.e
    }
    if (!!data.vp) {
      this._victoryPoint = data.vp[0]
      this._victoryPointValue = data.vp[1]
    }
    if (!!data.n) {
      this._name = data.n.t
      this._nameSize = data.n.s
      this._nameColor = data.n.c
      this._nameDirection = data.n.d
      this._nameDistance = data.n.x
      this._nameAnchor = data.n.a
    }

    this._offmap = data.offmap ?? false
  }

  get map(): Map { return this._map }

  get terrain(): Terrain { return this._terrain }

  get elevation(): Elevation { return this._elevation }

  get road(): RoadType | undefined { return this._road }
  get roadDirs(): MapDirection[] { return this._roadDirections ?? [] }
  get secondRoad(): RoadType | undefined { return this._secondRoad }
  get secondRoadDirs(): MapDirection[] { return this._secondRoadDirections ?? [] }
  get bridge(): Bridge[] { return this._bridge }

  get railroad(): boolean { return this._railroad }
  get railroadDirs(): MapDirection[] { return this._railroadDirections ?? [] }

  get border(): BorderType | undefined { return this._border }
  get borderEdges(): MapDirection[] { return this._borderEdges ?? [] }

  get urban(): UrbanType | undefined { return this._urban }
  get urbanEdges(): MapDirection[] { return this._urbanEdges ?? [] }

  get vp(): Player | false { return this._victoryPoint ?? false }
  get vpValue(): number { return this._victoryPointValue ?? 0 }

  get name(): string { return this._name ?? "" }
  get nameSize(): NameSize { return this._nameSize ?? "Small" }
  get nameColor(): NameColor { return this._nameColor ?? "Black" }
  get nameDirection(): ExtendedDirection { return this._nameDirection ?? 1 }
  get nameDistance(): number { return this._nameDistance ?? 0 }
  get nameAnchor(): NameAnchor { return this._nameAnchor ?? "start" }

  get mapCoord(): Coordinate { return this._mapCoord }

  // Base hex side, measuring flat side, and other common measurements
  get narrow(): number { return this._map.narrow }
  get radius(): number { return this._map.radius }
  get xOffset(): number { return this._map.xOffset(this._mapCoord) }
  get yOffset(): number { return this._map.yOffset(this._mapCoord.y) }
  get offset(): Coordinate { return new Coordinate(this.xOffset, this.yOffset) }

  // Corners and edges on demand (with offsets) for doing continous curves
  xCorner(i: ExtendedDirection, inset: number = 0): number {
    return this.xOffset - (this.radius - inset) * Math.cos((i-0.5)/3 * Math.PI)
  }
  yCorner(i: ExtendedDirection, inset: number = 0): number {
    return this.yOffset - (this.radius - inset) * Math.sin((i-0.5)/3 * Math.PI)
  }
  xEdge(i: MapDirection, inset: number = 0): number {
    return this.xOffset - (this.narrow/2 - inset) * Math.cos((i-1)/3 * Math.PI)
  }
  yEdge(i: MapDirection, inset: number = 0): number {
    return this.yOffset - (this.narrow/2 - inset) * Math.sin((i-1)/3 * Math.PI)
  }

  // When matching up hexes with continuous edges, use this to calculate how
  // far the open terrain crosses from the corner of the hex
  xCornerOffset(i: ExtendedDirection, offset: number, dir: -1 | 1, inset: number = 0): number {
    const x = this.xCorner(i, inset)
    return x - offset * Math.cos((i - 0.5 + 2*dir)/3 * Math.PI)
  }
  yCornerOffset(i: ExtendedDirection, offset: number, dir: -1 | 1, inset: number = 0): number {
    const y = this.yCorner(i, inset)
    return y - offset * Math.sin((i - 0.5 + 2*dir)/3 * Math.PI)
  }

  get hexCoords(): string { return baseHexCoords(this._map, this.offset) }

  directionSelectionCoords(vertex: MapDirection): [string, [number, number]] {
    const x1 = (this.xCorner(vertex) + this.xCorner(normalDir(vertex - 1)))/2
    const y1 = (this.yCorner(vertex) + this.yCorner(normalDir(vertex - 1)))/2
    const x2 = (this.xCorner(vertex) + this.xOffset)/2
    const y2 = (this.yCorner(vertex) + this.yOffset)/2
    const x3 = (this.xCorner(normalDir(vertex - 1)) + this.xOffset)/2
    const y3 = (this.yCorner(normalDir(vertex - 1)) + this.yOffset)/2
    const xC = (x1 + x2 + x3)/3
    const yC = (y1 + y2 + y3)/3
    return [`M ${x1} ${y1} L ${x2} ${y2} L ${x3}, ${y3} Z`, [xC, yC]]
  }
  // When calculating connected vs. open hexes, offboard counts as any elevation or terrain
  get elevationEdges(): "all" | "none" | boolean[] {
    let all = true
    let none = true
    const edges = this.map.hexNeighbors(this._mapCoord).map((h, i) => {
      if (!h) { return true } // doesn't affect all or none -- but include edges if partial
      const check = (this.border !== undefined &&
                     this._borderEdges?.includes(i+1 as MapDirection)) ||
                    (h.elevation >= this._elevation && h.elevation > 0) ||
                    (h.elevation <= this._elevation && h.elevation < 0)
      if (check) { none = false } else { all = false }
      return check
    })
    if (all) { return "all" }
    if (none) { return "none" }
    return edges
  }

  get terrainEdges(): "all" | "none" | boolean[] {
    let all = true
    let none = true
    const bordering: TerrainType[] = ["Marsh", "Sand", "Ocean", "Polder", "Lake"]
    const borders: BorderType[] = ["River", "Major River", "Impassible", "Shore"]
    const forest: TerrainType[] = ["Forest", "Light Woods", "Dense Forest"]
    const wet: TerrainType[] = ["Ocean", "Lake", "Marsh", "Polder"]
    const frozen: TerrainType[] = ["Tundra", "Glacier"]
    const offmap: TerrainType[] = ["Offmap", "Offmap 1", "Offmap 2"]
    if (offmap.includes(this.terrain.type)) { return "all" }
    const edges = this._map.hexNeighbors(this._mapCoord).map(h => {
      let check = !h || h.terrain.type === this.terrain.type
      if ((!h || forest.includes(h.terrain.type)) && forest.includes(this.terrain.type)) {
        check = true
      }
      if ((!h || wet.includes(h.terrain.type)) && wet.includes(this.terrain.type)) {
        check = true
      }
      if ((!h || frozen.includes(h.terrain.type)) && frozen.includes(this.terrain.type)) {
        check = true
      }
      if (bordering.includes(this.terrain.type)) {
        const dir = h ? this._map.relativeDirection(h.mapCoord, this.mapCoord) : undefined
        if (h && dir && this.border && this.borderEdges.includes(normalDir(dir + 3)) &&
            borders.includes(this.border)) {
          check = true
        }
        if (h && dir && h.border && h.borderEdges.includes(normalDir(dir)) &&
            borders.includes(h.border)) {
          check = true
        }
      }
      if (!h || offmap.includes(h.terrain.type)) {
        check = true
      }
      if (check) { none = false } else { all = false }
      return check
    })
    if (all) { return "all" }
    if (none) { return "none" }
    return edges
  }

  // "Solid" terrain (i.e., surrounded), no need for curves
  get backgroundTerrain(): boolean { return this.terrainEdges === "all" }

  get labelX(): number {
    return this._map.rotated ? this.xOffset + this.radius - 25 : this.xOffset
  }

  get labelY(): number {
    return this._map.rotated ? this.yOffset - this.radius + 50 : this.yOffset - this.radius + 21
  }

  get label(): string {
    if (!this._map.showCoords) { return "" }
    return coordinateToLabel(this._mapCoord)
  }

  // When generating the continuous paths, we want to be able to start anywhere
  // with a flush edge, and commonly check next/last sides, so a generic check
  // to keep things in bounds
  checkSide(hexSides: boolean[], i: number): boolean { return hexSides[(i+6)%6] }
}
