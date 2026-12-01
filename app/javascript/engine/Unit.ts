import { Coordinate, NumberBoolean, UnitSize } from "../utilities/commonTypes";
// import Game from "./Game";
// import { fireHelpText, moraleHelpText, unitHelpText } from "./support/help";

// id: ID
// c: faction, s: size, n: name, x: formation, i: icon
// sn: smallname, snx: smallformation
// q: quality, a: armored
// fp: firepower, sh: shock
// r: range, rfp: ranged firepower
// mv: movement, mvt: transport movement
// hq: command, hqr: command range
// aa: air defense firepower, aar: air defense range
// eng: engineering bonus, at: antitank bonus, rec: recon bonus
// sup: support/supply, supr: supply range

export type UnitData = {
  id: string;
  c: string, s: UnitSize, n: string, sn?: number, x: string, snx?: number, i: string,
  q: number, h?: NumberBoolean,
  fp: number, sh?: number,
  r?: number, rfp?: number,
  mv: number, mvt?: number,
  hq?: number, hqr?: number,
  aa?: number, aar?: number,
  eng?: NumberBoolean, at?: NumberBoolean, rec?: NumberBoolean,
  sup?: NumberBoolean, supr?: NumberBoolean,
}

export default class Unit {
  id: string;

  faction: string;
  size: UnitSize;
  name: string;
  icon: string;
  _formation: string;

  smallName: number;
  _smallFormation: boolean;

  _quality: number;
  _armored: boolean;
  _firepower: number;
  _shock: number;
  _range: number;
  _rangedFirepower: number;
  _movement: number;
  _transportMovement: number;
  _command: number;
  _commandRange: number;
  _airDefenseFirepower: number;
  _airDefenseRange: number;
  _engineerCapable: boolean;
  _antitankCapable: boolean;
  _reconCapable: boolean;
  _supplyCapable: boolean;
  _supplyRange: number;

  _disrupted: boolean = false;
  _spareSupply: number = 0;
  _commandBonus: number = 0;
  _fatigue: number = 0;

  _selected: boolean = false;
  _targetSelected: boolean = false;
  _supportSelected: boolean = false;
  _lastSelected: boolean = false;

  _rawData: UnitData;

  constructor(data: UnitData) {
    this.faction = data.c
    this.size = data.s
    this.name = data.n
    this.smallName = data.sn ?? 0
    this._formation = data.x
    this._smallFormation = !!data.snx
    this.icon = data.i
    this._quality = data.q
    this._armored = !!data.h
    this._firepower = data.fp
    this._shock = data.sh ?? 0
    this._range = data.r ?? 0
    this._rangedFirepower = data.rfp ?? 0
    this._movement = data.mv
    this._transportMovement = data.mvt ?? 0
    this._command = data.hq ?? 0
    this._commandRange = data.hqr ?? 0
    this._airDefenseFirepower = data.aa ?? 0
    this._airDefenseRange = data.aar ?? 0
    this._engineerCapable = !!data.eng
    this._antitankCapable = !!data.at
    this._reconCapable = !!data.rec
    this._supplyCapable = !!data.sup
    this._supplyRange = data.supr ?? 0

    this._rawData = data

    this.id = data.id ?? ""
  }

  clone(split?: boolean): Unit { return new Unit(this._rawData) }

  get isUnit(): boolean { return true }

  get isMarker(): boolean { return false }

  get formation(): string { return this._formation }

  get smallFormation(): boolean { return this._smallFormation }

  get quality(): number { return this._quality }

  get armored(): boolean { return this._armored }

  get firepower(): number { return this._firepower }

  get shock(): number { return this._shock }

  get range(): number { return this._range }

  get rangedFirepower(): number { return this._rangedFirepower }

  get movement(): number { return this._movement }

  get transportMovement(): number { return this._transportMovement }

  get command(): number { return this._command }

  get commandRange(): number { return this._commandRange }

  get airDefenseFirepower(): number { return this._airDefenseFirepower }

  get airDefenseRange(): number { return this._airDefenseRange }

  get engineerCapable(): boolean { return this._engineerCapable }

  get antitankCapable(): boolean { return this._antitankCapable }

  get reconCapable(): boolean { return this._reconCapable }

  get supplyCapable(): boolean { return this._supplyCapable }

  get supplyRange(): number { return this._supplyRange }

  get spareSupply(): number { return this._spareSupply }

  addSpareSupply(supply: number) { this._spareSupply += supply }

  useSpareSupply() {
    if (this._fatigue > this._spareSupply) {
      this._fatigue -= this._spareSupply
      this._spareSupply = 0
    } else {
      this._spareSupply -= this._fatigue
      this._fatigue = 0
    }
  }

  get commandBonus(): number { return this._commandBonus }

  addCommandBonus(command: number) { this._commandBonus += command }

  clearCommandBonus(command: number) { this._commandBonus = 0 }

  get fatigue(): number { return this._fatigue }

  addFatigue(amount: number) {
    this._fatigue += amount
    if (this._fatigue < 0) { this._fatigue = 0 }
  }

  resetDisruption(): void { this._disrupted = false }

  disrupt(): void { this._disrupted = true }

  get isDisrupted(): boolean { return this._disrupted }

  get selected(): boolean { return this._selected }

  get selectedTarget(): boolean { return this._targetSelected }

  get selectedSupport(): boolean { return this._supportSelected }

  get selectedLast(): boolean { return this._lastSelected }

  select() { this._selected = true }

  selectTarget() { this._targetSelected = true }

  selectSupport() { this._supportSelected = true }

  selectLast() { this._lastSelected = true }

  unselect() { this._selected = false }

  unselectTarget() { this._targetSelected = false }

  unselectSupport() { this._supportSelected = false }

  unselectLast() { this._lastSelected = false }

  toggleSelect() { this._selected = !this._selected }

  toggleSelectTarget() { this._targetSelected = !this._targetSelected }

  toggleSelectSupport() { this._supportSelected = !this._supportSelected }

  toggleSelectLast() { this._lastSelected = !this._lastSelected }
}
