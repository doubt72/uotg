import { MarkerType } from "../utilities/commonTypes"

export type MarkerData = {
  id: string, t: MarkerType, i?: string, v?: number | string, v2?: number | string,
}

export default class Marker {
  id: string;
  type: MarkerType;

  icon?: string;
  value?: number | string;
  value2?: number | string;

  rawData: MarkerData;

  constructor(data: MarkerData) {
    this.type = data.t
    this.icon = data.i
    this.value = data.v
    this.value = data.v2

    this.id = data.id ?? ""

    this.rawData = data
  }

  clone(): Marker { return new Marker(this.rawData) }

  get isMarker(): boolean { return true }

  get isUnit(): boolean { return false }
}
