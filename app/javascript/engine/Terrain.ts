import { BorderAttributes, BorderType, MapDirection, TerrainAttributes, TerrainType } from "../utilities/commonTypes";
import { normalDir } from "../utilities/utilities";
import Hex from "./Hex"

export const buildingCover = 3

export default class Terrain {
  _hex: Hex;

  constructor(hex: Hex) {
    this._hex = hex
  }

  get type(): TerrainType { return this._hex._baseTerrain }

  // los = BLOCKS los
  get baseAttr(): TerrainAttributes {
    return {
      "Open": { move: 1, hardMove: 1, supplyMove: 1, shock: 1, defensible: 0 },
      "Forest": { move: 2, hardMove: 3, supplyMove: 3, shock: 0.5, defensible: 1 },
      "Light Woods": { move: 1, hardMove: 2, supplyMove: 2, shock: 0.667, defensible: 0 },
      "Dense Forest": { move: 3, hardMove: 0, supplyMove: 3, shock: 0, defensible: 2 },
      "Marsh": { move: 3, hardMove: 0, supplyMove: 3, shock: 0, defensible: 0 },
      "Sand": { move: 2, hardMove: 2, supplyMove: 2, shock: 1, defensible: 0 },
      "Ocean": { move: 0, hardMove: 0, supplyMove: 0, shock: 0, defensible: 0 },
      "Lake": { move: 0, hardMove: 0, supplyMove: 0, shock: 0, defensible: 0 },
      "Jungle": { move: 3, hardMove: 0, supplyMove: 3, shock: 0, defensible: 2 },
      "Bocage": { move: 3, hardMove: 3, supplyMove: 3, shock: 0, defensible: 2 },
      "Rough": { move: 2, hardMove: 3, supplyMove: 3, shock: 0.5, defensible: 1 },
      "Tundra": { move: 2, hardMove: 2, supplyMove: 2, shock: 1, defensible: 0 },
      "Glacier": { move: 0, hardMove: 0, supplyMove: 0, shock: 0, defensible: 0 },
      "Polder": { move: 3, hardMove: 0, supplyMove: 3, shock: 0, defensible: 0 },
      "Offmap": { move: 0, hardMove: 0, supplyMove: 0, shock: 0, defensible: 0 },
      "Offmap 1": { move: 0, hardMove: 0, supplyMove: 1, shock: 0, defensible: 0 },
      "Offmap 2": { move: 0, hardMove: 0, supplyMove: 1, shock: 0, defensible: 0 },
    }[this._hex._baseTerrain]
  }

  get borderAttr(): BorderAttributes {
    if (!this._hex.border) {
      return { move: 1, hardMove: 1, supplyMove: 1, shock: 1, attack: 1, bridge: 0 }
    }
    return {
      "River": { move: 2, hardMove: 2, supplyMove: 0, shock: 0, attack: 0.5, bridge: 1 },
      "Major River": { move: 0, hardMove: 0, supplyMove: 0, shock: 0, attack: 0, bridge: 3 },
      "Shore": { move: 0, hardMove: 0, supplyMove: 0, shock: 0, attack: 0, bridge: 0 },
      "Steep": { move: 2, hardMove: 2, supplyMove: 2, shock: 0.5, attack: 0.5, bridge: 0 },
      "Escarpment": { move: 0, hardMove: 0, supplyMove: 0, shock: 0, attack: 0, bridge: 0 },
      "Impassible": { move: 0, hardMove: 0, supplyMove: 0, shock: 0, attack: 0, bridge: 0 },
    }[this._hex.border as BorderType]
  }

  get move(): number | false {
    let rc = this.baseAttr.move
    if (rc === 0) { return false }
    if (this._hex.urban === "Town") {
      rc += 1
    } else if (this._hex.urban) {
      rc += 2
    }
    if (["Snow", "Mud"].includes(this._hex.map.baseTerrain)) {
      rc += 1
    }
    return rc
  }

  get hardMove(): number | false {
    let rc = this.baseAttr.hardMove
    if (rc === 0) { return false }
    if (this._hex.urban === "Town") {
      rc += 1
    } else if (this._hex.urban) {
      rc += 2
    }
    if (["Snow", "Mud"].includes(this._hex.map.baseTerrain)) {
      rc += 1
    }
    return rc
  }

  shock(fp: number): number | false {
    let rc = this.baseAttr.shock
    if (rc === 0) { return false }
    if (this._hex.urban === "Town") {
      rc *= 0.5
    } else if (this._hex.urban) {
      return 0
    }
    return Math.floor(rc * fp)
  }

  get defensible(): number | false {
    if (!this.baseAttr.defensible) { return false }
    let rc = this.baseAttr.defensible
    if (this._hex.urban === "Town") {
      rc += 1
    } else if (this._hex.urban === "City") {
      rc += 2
    } else if (this._hex.urban) {
      rc += 4
    }
    return rc
  }

  get borderMove(): number | false {
    if (this.borderAttr.move === 0) { return false }
    return this.borderAttr.move
  }

  // borderText(dir: MapDirection): { key: string, text: string[] } | false {
  //   if (!this.hex.border) { return false }
  //   if (dir && !this.hex.borderEdges?.includes(normalDir(dir + 3))) { return false }
  //   const text = []
  //   text.push(this.borderAttr.name)
  //   if (this.borderAttr.cover) {
  //     text.push(`- adds ${this.borderAttr.cover} cover`)
  //   }
  //   if (this.borderAttr.hindrance) {
  //     text.push(`- adds ${this.borderAttr.hindrance} hindrance`)
  //   }
  //   if (this.borderAttr.los) {
  //     text.push("- blocks line-of-sight")
  //   }
  //   if (this.borderAttr.move) {
  //     text.push(`- costs +${this.borderAttr.move} movement`)
  //     if (!this.borderAttr.gun) {
  //       text.push("- crewed weapon cannot cross")
  //     }
  //     if (!this.borderAttr.vehicle) {
  //       text.push("- vehicle cannot cross")
  //     }
  //   } else {
  //     text.push("- cannot be crossed")
  //   }
  //   return { key: this.hex.border, text: text }
  // }
}
