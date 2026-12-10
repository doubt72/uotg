import Game from "./Game";
import { BaseTerrainType, Coordinate, MapDirection, Player } from "../utilities/commonTypes";
import Hex, { HexData } from "./Hex";
import Counter from "./Counter";
import { aridColor, desertColor, grassColor, mudColor, snowColor, yMapOffset } from "../utilities/graphics";
import { neightborCoordinate } from "../utilities/utilities";
import Unit, { UnitData } from "./Unit";
import Marker from "./Marker";
import { countersFromUnits } from "../utilities/mapUtilities";
import BaseAction from "./actions/BaseAction";
import Scenario from "./Scenario";

type MapLayout = [ number, number ];

export type MapCounterData = {
  loc: Coordinate, u: Marker | Unit, i?: number
}

export type UnitDeploy = {
  turn: number, x: number, y: number,
  unit: UnitData,
}

export type MapData = {
  layout: MapLayout;
  hexes: HexData[][];
  units: UnitDeploy[],
  base_terrain: BaseTerrainType;
  start_terrain?: BaseTerrainType;
}

// Defined here to avoid circular imports
export default class Map {
  _x: number = 0;
  _y: number = 0;

  _scenario: Scenario;
  _game?: Game;
  _hexes: Hex[][] = [];
  _units: Unit[][][];

  _baseTerrain: BaseTerrainType;
  _currentTerrain: BaseTerrainType;

  _rotated: boolean = false;
  _showCoords: boolean = true;
  _showAllCounters: boolean = false;
  _hideCounters: boolean = false;

  _preview: boolean = false;
  _debug: boolean = false;

  _selection: Counter | undefined
  _targetSelection: Counter | undefined

  constructor (data: MapData, scenario: Scenario, game?: Game) {
    this.loadConfig(data.layout)

    this._scenario = scenario
    this._game = game

    this.loadMap(data.hexes)

    this._units = []
    for (let i = 0; i < this._y; i++) {
      const array: Unit[][] = []
      for (let j = 0; j < this._x; j++) {
        array.push([])
      }
      this._units.push(array)
    }

    this._baseTerrain = data.base_terrain || "Grass"
    this._currentTerrain = data.start_terrain || this._baseTerrain

    this.loadUnits(0)
  }

  loadConfig(data: MapLayout) {
    this._x = data[0]
    this._y = data[1]
  }

  loadMap(data: HexData[][]) {
    this._hexes = data.map((row: HexData[], y: number) => {
      return row.map((hex: HexData, x: number) => new Hex(new Coordinate(x, y), hex, this))
    })
  }

  loadUnits(turn: number) {
    for (const u of this.scenario.rawData.metadata.map_data.units) {
      if (u.turn !== turn) { continue }
      const unit = new Unit(u.unit)
      const form = unit.faction === this.scenario.playerOne ? this.scenario.playerOneFormations :
        this.scenario.playerTwoFormations
      unit.setFormation(form)
      this._units[u.y][u.x].push(unit)
    }
  }

  get scenario(): Scenario { return this._scenario }

  get game(): Game | undefined { return this._game }

  get baseTerrain(): BaseTerrainType { return this._baseTerrain }

  get hexes(): Hex[][] { return this._hexes }

  get rotated(): boolean { return this._rotated }
  rotate(): void { this._rotated = !this._rotated }

  get showCoords(): boolean { return this._showCoords }
  toggleShowCoords(): void { this._showCoords = !this._showCoords }

  get showAllCounters(): boolean { return this._showAllCounters }
  toggleShowAllCounters(): void { this._showAllCounters = !this._showAllCounters }

  get hideCounters(): boolean { return this._hideCounters }
  toggHideCounters(): void { this._hideCounters = !this._hideCounters }

  get yStatusSize(): number { return this._preview ? 0 : yMapOffset }

  get xStatusSize(): number { return this._preview ? 0 : 200 }

  get narrow(): number { return 85 }

  get radius(): number { return this.narrow / 2 / Math.sin(1/3 * Math.PI) }

  xOffset(hex: Coordinate): number { return this.narrow * (hex.x + Math.abs(hex.y%2)/2 + 0.5) + 1 }

  yOffset(y: number): number { return this.radius * (y*1.5 + 1) + 1 }

  get xSize(): number { return this.narrow * (this._x + 0.5) + 2 + this.xStatusSize }

  get previewXSize(): number { return this.narrow * (this._x + 0.5) + 2 }

  get ySize(): number { return 1.5 * this.radius * (this._y + 0.3333) }

  // victoryAt(loc: Coordinate): Player | false {
    // for (const v of this.victoryHexes) {
    //   if (v.x === loc.x && v.y === loc.y) {
    //     return v.player
    //   }
    // }
    // return false
  // }

  // toggleVP(loc: Coordinate) {
    // for (const v of this.victoryHexes) {
    //   if (v.x === loc.x && v.y === loc.y) {
    //     v.player = otherPlayer(v.player)
    //   }
    // }
  // }

  hexAt(loc: Coordinate): Hex | undefined {
    if (loc.x < 0 || loc.y < 0 || loc.x >= this._x || loc.y >= this._y) {
      return undefined
    }
    return this._hexes[loc.y][loc.x]
  }

  get baseTerrainName(): string | undefined { return this._baseTerrain.toLowerCase() }

  get baseTerrainColor(): string {
    return {
      Grass: grassColor(),
      Arid: aridColor(),
      Desert: desertColor(),
      Snow: snowColor(),
      Mud: mudColor(),
    }[this._baseTerrain]
  }

  get mapBackgroundColor(): string {
    return {
      Grass: "#90AE90",
      Arid: "#AFA797",
      Desert: "#BB7",
      Snow: "#BBB",
      Mud: "#AFA797",
    }[this._baseTerrain]
  }

  hexNeighbors(loc: Coordinate): (Hex | undefined)[] {
    const offset = Math.abs(loc.y%2)
    return [
      this.hexAt(new Coordinate(loc.x - 1, loc.y)),
      this.hexAt(new Coordinate(loc.x - 1 + offset, loc.y - 1)),
      this.hexAt(new Coordinate(loc.x + offset, loc.y - 1)),
      this.hexAt(new Coordinate(loc.x + 1, loc.y)),
      this.hexAt(new Coordinate(loc.x + offset, loc.y + 1)),
      this.hexAt(new Coordinate(loc.x - 1 + offset, loc.y + 1)),
    ]
  }

  neighborAt(loc: Coordinate, dir: MapDirection): Hex | undefined {
    return this.hexAt(neightborCoordinate(loc, dir))
  }

  relativeDirection(from: Coordinate, to: Coordinate): MapDirection | undefined {
    const offset = Math.abs(from.y%2)
    if (from.x - 1 === to.x && from.y === to.y) { return 1 }
    if (from.x - 1 + offset === to.x && from.y - 1 === to.y) { return 2 }
    if (from.x + offset === to.x && from.y - 1 === to.y) { return 3 }
    if (from.x + 1 === to.x && from.y === to.y) { return 4 }
    if (from.x + offset === to.x && from.y + 1 === to.y) { return 5 }
    if (from.x - 1 + offset === to.x && from.y + 1 === to.y) { return 6 }
    return undefined
  }

  addUnit(loc: Coordinate, unit: Unit, index?: number) {
    const list = this._units[loc.y][loc.x]
    const last = list[list.length-1] as Unit
    if (index === undefined) {
      list.push(unit)
    } else { list.splice(index, 0, unit) }
  }

  // eliminateCounter(loc: Coordinate, id: string) {
  //   if (!this.game) { return }
  //   const counter = this.findCounterById(id) as Counter
  //   const newList = this.removeCounterFromList(this.units[loc.y][loc.x], id)
  //   this.units[loc.y][loc.x] = newList
  //   if (counter.hasUnit) {
  //     const unit = counter.unit
  //     if (unit.parent) {
  //       unit.parent.children = unit.parent.children.filter(c => c.id !== unit.id)
  //       unit.parent = undefined
  //     }
  //     if (unit.children.length > 0) {
  //       for (const c of unit.children) {
  //         c.parent = undefined
  //       }
  //       unit.children = []
  //     }
  //     counter.unit.unpin()
  //     counter.unit.routed = false
  //     counter.unit.resetStatus()
  //   }
  //   if (counter.hasFeature && (counter.feature.type === featureType.Fire ||
  //     counter.feature.type === featureType.Smoke)) { return }
  //   this.game.addEliminatedCounter(counter.hasFeature ? counter.feature : counter.unit)
  //   sortStacks(this.game.scenario.map)
  // }

  // removeCounterFromList(list: (Unit | Feature)[], id: string): (Unit | Feature)[] {
  //   let index = undefined
  //   for (let i = 0; i < list.length; i++) {
  //     const unit = list[i] as Unit
  //     if (!unit.isFeature && unit.children.length > 0) {
  //       unit.children = this.removeCounterFromList(unit.children, id) as Unit[]
  //     }
  //     if (list[i].id === id) { index = i}
  //   }
  //   if (index !== undefined) {
  //     const unit = list[index] as Unit
  //     list.splice(index, 1)
  //     if (!unit.isFeature && unit.children.length > 0) {
  //       return list.concat(unit.children)
  //     }
  //   }
  //   return list
  // }

  // removeCounter(loc: Coordinate, id: string) {
  //   const newList = this.removeCounterFromList(this.units[loc.y][loc.x], id)
  //   this.units[loc.y][loc.x] = newList
  // }

  // Moves unit and children from -> to
  moveUnit(from: Coordinate, to: Coordinate, id: string) {
    const list = this._units[from.y][from.x]
    let unit: Unit | undefined = undefined
    for (const u of list) {
      if (u.id === id) { unit = u as Unit }
    }
    if (!unit) { return }
    this._units[from.y][from.x] = this._units[from.y][from.x].filter(u => u.id !== id)
    this._units[to.y][to.x].unshift(unit)
  }

  counterDataAt(loc: Coordinate): MapCounterData[] {
    if (loc.x < 0 || loc.y < 0 || loc.x >= this._x || loc.y >= this._y) {
      return []
    }
    const list = this._units[loc.y][loc.x]
    return countersFromUnits(this._game, loc, list, this._showAllCounters)
  }

  countersAt(loc: Coordinate): Counter[] {
    const rc: Counter[] = []
    const lu: { [index: number]: Counter } = {}
    const data = this.counterDataAt(loc)
    for (let i = 0; i < data.length; i++) {
      const counter = new Counter(data[i].loc, data[i].u, this)
      counter.setStackingIndex(i)
      rc.push(counter)
    }
    return rc
  }

  unitAtId(loc: Coordinate, id: string): Counter | undefined {
    const counters = this.countersAt(loc)
    for (const c of counters) {
      if (c.hasUnit && c.unit.id === id) { return c }
    }
    return
  }

  findUnitById(id: string): Counter | undefined {
    const counters = this.allCounters
    for (const c of counters) {
      if (c.hasUnit && c.unit.id === id) { return c }
    }
    return
  }

  findLocationById(id: string): Coordinate | undefined {
    for (let y = 0; y < this._y; y++) {
      for (let x = this._x - 1; x >= 0; x--) {
        for (const u of this._units[y][x]) {
          if (u.id === id) { return new Coordinate(x, y) }
        }
      }
    }
    return
  }

  get allCounters(): Counter[] {
    let c: Counter[] = []
    for (let y = 0; y < this._y; y++) {
      for (let x = this._x - 1; x >= 0; x--) {
        c = c.concat(this.countersAt(new Coordinate(x, y)))
      }
    }
    return c
  }

  get allUnits(): Counter[] { return this.allCounters.filter(c => c.hasUnit) }

  get counters(): Counter[] {
    if (this._hideCounters) { return [] }
    return this.allCounters
  }

  // overlayLayout(
  //   loc: Coordinate, size: number, max: Coordinate, shift: Coordinate, mapScale: number,
  //   absolute = false
  // ): OverlayLayout {
  //   let x1 = (this.xOffset(loc) - shift.x) * mapScale - 90
  //   let y1 = (this.yOffset(loc.y) - shift.y) * mapScale - 90 + yMapOffset
  //   if (this._rotated) {
  //     x1 = (this.yOffset(loc.y) - shift.x) * mapScale - 90
  //     y1 = (this.previewXSize - this.xOffset(loc) - shift.y) * mapScale - 90 + yMapOffset
  //   }
  //   if (absolute) {
  //     x1 = loc.x - 50
  //     y1 = loc.y - 50
  //   }
  //   const outwidth = 12
  //   let x2 = x1 + size*(160 + outwidth) + outwidth
  //   let y2 = y1 + 160 + outwidth*2
  //   if (x2 > max.x) {
  //     const diff = max.x - x2
  //     x1 += diff
  //     x2 += diff
  //   }
  //   if (x1 < 0) {
  //     const diff = -x1
  //     x1 += diff
  //     x2 += diff
  //   }
  //   if (y2 > max.y) {
  //     const diff = max.y - y2
  //     y1 += diff
  //     y2 += diff
  //   }
  //   const top = 44 - shift.y
  //   if (y1 < top) {
  //     const diff = top - y1
  //     y1 += diff
  //     y2 += diff
  //   }
  //   let scale = 1
  //   if (x2 - x1 > max.x) {
  //     scale = (max.x - 184) / ((size - 1) * (160 + outwidth))
  //     x1 = 0
  //     x2 = max.x
  //   }
  //   return {
  //     path: roundedRectangle(x1, y1, x2 - x1, y2 - y1, outwidth+4), x: x1 + 5, y: y1 + 7.5, y2: y2,
  //     style: { fill: "rgba(0,0,0,0.25" }, scale,
  //   }
  // }

  // counterHelpButtonLayout(loc: Coordinate, counter: Counter): HelpButtonLayout | boolean {
  //   if (counter.hasMarker) {
  //     if (counter.marker.type !== markerType.Wind &&
  //         counter.marker.type !== markerType.Weather) {
  //       return false
  //     }
  //   }
  //   const size = 24
  //   return { path: [
  //     "M", loc.x-size/2, loc.y, "A", size/2, size/2, 0, 0, 1, loc.x+size/2, loc.y,
  //     "A", size/2, size/2, 0, 0, 1, loc.x-size/2, loc.y
  //   ].join(" "), x: loc.x, y: loc.y+5, size: size-8 }
  // }

  clearAllSelections() {
    const units = this.allCounters
    for (const u of units) {
      if (u.unit.selected) { u.unit.unselect() }
      if (u.unit.selectedTarget) { u.unit.unselectTarget() }
      if (u.unit.selectedSupport) { u.unit.unselectSupport() }
    }
    this._selection = undefined
    this._targetSelection = undefined
  }

  clearAllTargetSelections() {
    const units = this.allCounters
    for (const u of units) {
      if (u.unit.selectedTarget) { u.unit.unselectTarget() }
      if (u.unit.selectedSupport) { u.unit.unselectSupport() }
    }
    this._targetSelection = undefined
  }

  clearAllLastSelections() {
    const units = this.allCounters
    for (const u of units) {
      if (u.unit.selectedLast) { u.unit.unselectLast() }
    }
  }

  select(unit: Unit) {
    this.clearAllSelections()
    unit.select()
    this._selection = this.findUnitById(unit.id)
  }

  selectTarget(unit: Unit) {
    this.clearAllTargetSelections()
    unit.selectTarget()
    this._targetSelection = this.findUnitById(unit.id)
  }

  selectSupport(unit: Unit) { unit.selectSupport() }

  selectLast(unit: Unit) { unit.selectLast() }

  setLastSelection(action?: BaseAction) {
  //   const units = this.allCounters
  //   const ids: string[] = []
  //   if (action) {
  //     if (["rout_self", "rout_move"].includes(action.type)) {
  //       action.data.target?.forEach(o =>ids.push(o.id))
  //     } else {
  //       action.data.origin?.forEach(o =>ids.push(o.id))
  //     }
  //     action.data.add_action?.forEach(o => { if (o.id) { ids.push(o.id) } })
  //   }
  //   for (const u of units) {
  //     if (u.hasMarker) { continue }
  //     if (action) {
  //       if (ids.includes(u.targetUF.id)) {
  //         if (!u.targetUF.lastSelected) { this.lastSelect(u.targetUF) }
  //       } else {
  //         if (u.targetUF.lastSelected) { this.lastSelect(u.targetUF) }
  //       }
  //     } else {
  //       if (u.targetUF.lastSelected) { this.lastSelect(u.targetUF) }
  //     }
  //   }
  }
}
