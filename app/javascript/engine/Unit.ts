import { UnitIconType } from "../components/utilities/icons";
import { NumberBoolean, UnitSize } from "../utilities/commonTypes";
import { clearColor, factionTextLookup, SVGStyle } from "../utilities/graphics";

// id: ID,
// n: name, sn: smallname, i: icon, s: unit formation size,
// f: faction/side, x: formation, xx: parent formation, xxx: top formation,
// q: quality/strength, h: hard (armored), a: aircraft,
// fp: attack, sh: shock,
// mv: move, mvt: can be transported, mva: airmobile, mvo: transport organic,
// r: range, rfp: ranged attack,
// aa: anti-air attack, aar: anti-air range,
// sup: supply source, supr: supply range, supa: air supply,
// hq: command, hqr: command range,
// eng: engineer, at: antitank, rec: recon

export type UnitData = {
  id: string,
  n: string, sn?: number, i: UnitIconType, s: UnitSize,
  f: string, x: string, xx: string, xxx?: string,
  q: number, h?: NumberBoolean, a?: NumberBoolean,
  fp: number, sh?: number,
  mv: number, mvt?: NumberBoolean, mva?: number, mvo?: NumberBoolean
  r?: number, rfp?: number,
  aa?: number, aar?: number,
  sup?: NumberBoolean, supr?: number, supa?: number,
  hq?: number, hqr?: number,
  eng?: NumberBoolean, at?: NumberBoolean, rec?: NumberBoolean,
  mk?: 0, // debugging only
}

export default class Unit {
  id: string;

  name: string;
  smallName: number;
  icon: UnitIconType;
  size: UnitSize;

  faction: string;
  _formation: string;       // typically brigade/ no coordination cost
  _parentFormation: string; // typically division (same icon color) / no coordination cost
  _topFormation: string;    // typically corps/army (same background color) / minimum coordination cost

  _strength: number;
  _armored: boolean;
  _aircraft: boolean;

  _attack: number;
  _shock: number;

  _movement: number;
  _transportMovement: boolean;
  _airmobileMovement: number;
  _organicTransport: boolean;

  _range: number;
  _rangedAttack: number;

  _airDefenseAttack: number;
  _airDefenseRange: number;

  _supplyCapable: boolean;
  _supplyRange: number;
  _airSupply: number;

  _command: number;
  _commandRange: number;

  _engineerCapable: boolean;
  _antitankCapable: boolean;
  _reconCapable: boolean;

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
    this.id = data.id ?? ""

    this.name = data.n
    this.smallName = data.sn ?? 0
    this.icon = data.i
    this.size = data.s

    this.faction = data.f
    this._formation = data.x
    this._parentFormation = data.xx
    this._topFormation = data.xxx ?? ""

    this._strength = data.q
    this._armored = !!data.h
    this._aircraft = !!data.a

    this._attack = data.fp
    this._shock = data.sh ?? 0

    this._movement = data.mv
    this._transportMovement = !!data.mvt
    this._airmobileMovement = data.mva ?? 0
    this._organicTransport = !!data.mvo

    this._range = data.r ?? 0
    this._rangedAttack = data.rfp ?? 0

    this._airDefenseAttack = data.aa ?? 0
    this._airDefenseRange = data.aar ?? 0

    this._command = data.hq ?? 0
    this._commandRange = data.hqr ?? 0

    this._supplyCapable = !!data.sup
    this._supplyRange = data.supr ?? 0
    this._airSupply = data.supa ?? 0

    this._engineerCapable = !!data.eng
    this._antitankCapable = !!data.at
    this._reconCapable = !!data.rec

    this._rawData = data
  }

  clone(split?: boolean): Unit { return new Unit(this._rawData) }

  get isUnit(): boolean { return true }

  get isMarker(): boolean { return false }

  get formation(): string { return this._formation }
  get parentFormation(): string { return this._parentFormation }
  get topFormation(): string { return this._topFormation }

  get strength(): number { return this._strength }
  get armored(): boolean { return this._armored }
  get aircraft(): boolean { return this._aircraft }

  get attack(): number { return this._attack }
  get shock(): number { return this._shock }

  get movement(): number { return this._movement }
  get transportMovement(): boolean { return this._transportMovement }
  get organicTransport(): boolean { return this._organicTransport }
  get airmobileMovement(): number { return this._airmobileMovement }

  get range(): number { return this._range }
  get rangedAttack(): number { return this._rangedAttack }

  get airDefenseAttack(): number { return this._airDefenseAttack }
  get airDefenseRange(): number { return this._airDefenseRange }

  get supplyCapable(): boolean { return this._supplyCapable }
  get supplyRange(): number { return this._supplyRange }
  get airSupply(): number { return this._airSupply }

  get command(): number { return this._command }
  get commandRange(): number { return this._commandRange }

  get engineerCapable(): boolean { return this._engineerCapable }
  get antitankCapable(): boolean { return this._antitankCapable }
  get reconCapable(): boolean { return this._reconCapable }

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
  select() { this._selected = true }
  unselect() { this._selected = false }
  toggleSelect() { this._selected = !this._selected }

  get selectedTarget(): boolean { return this._targetSelected }
  selectTarget() { this._targetSelected = true }
  unselectTarget() { this._targetSelected = false }
  toggleSelectTarget() { this._targetSelected = !this._targetSelected }

  get selectedSupport(): boolean { return this._supportSelected }
  selectSupport() { this._supportSelected = true }
  unselectSupport() { this._supportSelected = false }
  toggleSelectSupport() { this._supportSelected = !this._supportSelected }

  get selectedLast(): boolean { return this._lastSelected }
  selectLast() { this._lastSelected = true }
  unselectLast() { this._lastSelected = false }
  toggleSelectLast() { this._lastSelected = !this._lastSelected }

  get xIcon(): number {
    return 0
  }

  get yIcon(): number {
    return 0
  }

  get iconSize(): number {
    return 80
  }

  get style(): SVGStyle {
    let fill = this.parentFormation === "25 Infantry" ? "#FF0" : clearColor
    fill = this.parentFormation === "1 Armored" ? "#AAA" : fill
    if (factionTextLookup(this.faction) === "#FFF" && fill === "#FF0") { fill = "#F44" }
    return { fill, stroke: factionTextLookup(this.faction) }
  }
}
