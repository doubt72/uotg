import { Coordinate, CounterSelectionTarget, HexOpenType, Player } from "../../../utilities/commonTypes";
import Counter from "../../Counter";
import Game from "../../Game";
import GameAction from "../../GameAction";
import Map from "../../Map";
import Unit from "../../Unit";

export type StateType = "Move" | "Attack" | "Weather" | "Supply"

export type StateSelection = {
  loc: Coordinate, id: string, name: string, counter: Counter,
}

export default class BaseState {
  _game: Game;
  _type: StateType;
  _player: Player;
  _selection: StateSelection[];
  
  constructor (game: Game, type: StateType, player: Player) {
    this._game = game

    this._type = type
    this._player = player
    this._selection = []
  }

  get game(): Game { return this._game }

  get map(): Map { return this._game.scenario.map }

  get type(): StateType { return this._type }

  get player(): Player { return this._player }

  get selection(): StateSelection[] { return this._selection }

  get showOverlays(): boolean { return true }

  get actionInProgress(): boolean { return true }

  // eslint-disable-next-line @typescript-eslint/no-unused-vars
  openHex(loc: Coordinate): HexOpenType { return false }

  // eslint-disable-next-line @typescript-eslint/no-unused-vars
  select(selection: CounterSelectionTarget, callback: (refresh?: boolean) => void) { }

  // eslint-disable-next-line @typescript-eslint/no-unused-vars
  selectable(selection: CounterSelectionTarget): boolean { return false }

  get activeCounters(): Counter[] { return [] }

  finish() { throw new Error("needs local implementation") }

  samePlayer(target: Unit) { return target.faction === this.game.currentPlayerFaction }

  execute(action: GameAction) {
    this.game.clearGameState()
    this.game.scenario.map.clearAllSelections()
    this.game.executeAction(action, false)
  }
}
