import { Coordinate } from "../utilities/commonTypes";
import Unit from "./Unit";
import Marker from "./Marker";
import Map from "./Map";

export default class Counter {
  _target: Unit | Marker;
  _hex?: Coordinate;
  _map?: Map;
  _onMap: boolean;
  _absolute: boolean = false;

  _stackingIndex: number = 0;
  _hideShadow: boolean = false;

  constructor(
    coord: Coordinate | undefined, target: Unit | Marker, map?: Map, absolute: boolean = false
  ) {
    this._onMap = !!map && !!coord
    if (absolute) {
      this._absolute = absolute
      this._hex = new Coordinate(0, 0)
    } else {
      this._hex = coord
    }
    this._target = target
    this._map = map
    this._stackingIndex = 0
  }

  showAllCounters = false;
  showDisabled = false;

  get hex(): Coordinate | undefined { return this._hex }

  get map(): Map | undefined { return this._map }

  get onMap(): boolean { return this._onMap }

  get hasUnit(): boolean { return this._target.isUnit }

  get hasMarker(): boolean { return this._target.isMarker }

  get unit(): Unit { return this._target as Unit }

  get marker(): Marker { return this._target as Marker }

  get target(): Unit | Marker { return this._target }

  get stackingIndex(): number { return this._stackingIndex }

  get hideShadow(): boolean { return this._hideShadow }

  setStackingIndex(index: number) { this._stackingIndex = index }

  get coordinate(): Coordinate {
    if (this._absolute) { return new Coordinate(0, 0) }
    if (this._onMap && !!this._map && !!this._hex) {
      return new Coordinate(
        this._map.xOffset(this._hex) - 40, this._map.yOffset(this._hex.y) - 40
      )
    }
    return new Coordinate(3, 1)
  }

  get stackOffset(): number { return this._onMap ? 5 : 3 }

  get x(): number { return (this.coordinate.x ?? 0) + this._stackingIndex * this.stackOffset }

  get y(): number {
    return (this.coordinate.y ?? 0) - (this._map?.rotated ?
      -this._stackingIndex : this._stackingIndex) * this.stackOffset
  }
}
