import { UnitIconType } from "../components/utilities/icons";
import { NumberBoolean, UnitSize } from "../utilities/commonTypes";
import { factionColorLookup, factionTextLookup, SVGStyle } from "../utilities/graphics";
import { FormationInfoType } from "./Scenario";

// id: ID,
// n: name, sn: smallname, i: icon, s: unit formation size,
// f: faction/side, x: formation, xx: parent formation, xxx: top formation,
// q: quality/strength, h: hard (armored), ac: aircraft,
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
  f: string, x: string,
  q: number, h?: NumberBoolean, ac?: NumberBoolean,
  fp: number, sh?: number,
  mv: number, mvt?: NumberBoolean, mva?: number, mvo?: NumberBoolean,
  mvv?: NumberBoolean,
  r?: number,
  rfp?: number, aa?: number, sup?: NumberBoolean, supa?: number, hq?: number,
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
  _formationName: string;
  _formation?: FormationInfoType;

  _strength: number;
  _armored: boolean;
  _aircraft: boolean;

  _attack: number;
  _shock: number;

  _movement: number;
  _transportMovement: boolean;
  _airmobileMovement: number;
  _organicTransport: boolean;
  _vehicleMovement: boolean;

  _range: number;
  _rangedAttack: number;
  _airDefenseAttack: number;

  _engineerCapable: boolean;
  _antitankCapable: boolean;
  _reconCapable: boolean;
  _supplyCapable: boolean;
  _airSupply: number;
  _command: number;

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
    this._formationName = data.x

    this._strength = data.q
    this._armored = !!data.h
    this._aircraft = !!data.ac

    this._attack = data.fp
    this._shock = data.sh ?? 0

    this._movement = data.mv
    this._transportMovement = !!data.mvt
    this._airmobileMovement = data.mva ?? 0
    this._organicTransport = !!data.mvo
    this._vehicleMovement = !!data.mvv

    this._range = data.r ?? 0
    this._rangedAttack = data.rfp ?? 0
    this._airDefenseAttack = data.aa ?? 0

    this._engineerCapable = !!data.eng
    this._antitankCapable = !!data.at
    this._reconCapable = !!data.rec
    this._supplyCapable = !!data.sup
    this._airSupply = data.supa ?? 0
    this._command = data.hq ?? 0

    this._rawData = data
  }

  clone(split?: boolean): Unit { return new Unit(this._rawData) }

  get isUnit(): boolean { return true }

  get isMarker(): boolean { return false }

  get formationName(): string { return this._formationName }
  setFormation(forms: FormationInfoType[]) {
    for (const t of forms) {
      for (const p of t.children) {
        for (const f of p.children) {
          if (f.name === this._formationName) {
            this._formation = f
          }
        }
      }
    }
  }

  get strength(): number { return this._strength }
  get armored(): boolean { return this._armored }
  get aircraft(): boolean { return this._aircraft }

  get attack(): number { return this._attack }
  get shock(): number { return this._shock }

  get movement(): number { return this._movement }
  get transportMovement(): boolean { return this._transportMovement }
  get organicTransport(): boolean { return this._organicTransport }
  get airmobileMovement(): number { return this._airmobileMovement }
  get vehicleMovement(): boolean { return this._vehicleMovement }

  get range(): number { return this._range }
  get rangedAttack(): number { return this._rangedAttack }

  get airDefenseAttack(): number { return this._airDefenseAttack }

  get supplyCapable(): boolean { return this._supplyCapable }
  get airSupply(): number { return this._airSupply }

  get command(): number { return this._command }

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

  get counterStyle(): SVGStyle {
    const fill = this._formation?.color ?? this._formation?.parent?.color ??
      this._formation?.parent?.parent?.color ?? factionColorLookup(this.faction) ?? "#000"
    const stroke = this._formation?.stroke ?? this._formation?.parent?.stroke ??
      this._formation?.parent?.parent?.stroke ?? factionTextLookup(this.faction) ?? "#FFF"
    return { fill, stroke }
  }

  get iconStyle(): SVGStyle {
    const fill = this._formation?.iconColor ?? this._formation?.parent?.iconColor ??
      this._formation?.parent?.parent?.iconColor ?? this.counterStyle.fill
    const stroke = this._formation?.iconStroke ?? this._formation?.parent?.iconStroke ??
      this._formation?.parent?.parent?.iconStroke ?? this.counterStyle.stroke
    return { fill, stroke }
  }
}
