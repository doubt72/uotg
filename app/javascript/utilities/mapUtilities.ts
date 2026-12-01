import Game from "../engine/Game"
import { MapCounterData } from "../engine/Map"
import Marker from "../engine/Marker"
import Unit from "../engine/Unit"
import { Coordinate, MarkerType } from "./commonTypes"

export function countersFromUnits(
  game: Game | undefined, loc: Coordinate, list: Unit[], showAllCounters: boolean
): MapCounterData[] {
  let rc: MapCounterData[] = []
  let unitIndex = 0
  for (let i = 0; i < list.length; i++) {
    const unit = list[i]
    const [subList, newIndex] = dataForUnit(game, loc, unit, unitIndex, showAllCounters)
    unitIndex = newIndex
    rc = rc.concat(subList)
  }
  return rc
}

function dataForUnit(
  game: Game | undefined, loc: Coordinate, unit: Unit, index: number,
  showAllCounters: boolean, parent?: number
): [MapCounterData[], number] {
  let rc: MapCounterData[] = []
  rc.push({ loc: loc, u: unit, i: index++ })
  if (showAllCounters) { rc = rc.concat(addMarkers(game, loc, unit, index)) }
  return [rc, index]
}

function addMarkers(
  game: Game | undefined, loc: Coordinate, unit: Unit, index: number
): MapCounterData[] {
  const rc: MapCounterData[] = []
  const markerTypes: MarkerType[] = []
  if (unit.spareSupply > 0) {
    rc.push({ loc, u: new Marker({ id: unit.id, t: "Spare Supply", v: unit.spareSupply }) })
  }
  if (unit.commandBonus > 0) {
    rc.push({ loc, u: new Marker({ id: unit.id, t: "Command Bonus", v: unit.commandBonus }) })
  }
  if (unit.fatigue > 0) {
    rc.push({ loc, u: new Marker({ id: unit.id, t: "Fatigue", v: unit.fatigue }) })
  }
  return rc
}