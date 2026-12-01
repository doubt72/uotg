import { Coordinate, Player } from "../utilities/commonTypes";
import Game from "./Game";
import BaseAction from "./actions/BaseAction";
import StateAction from "./actions/StateAction";
import PhaseAction from "./actions/PhaseAction";
import { DiceResult } from "../utilities/utilities";
import { GamePhase } from "./support/gamePhase";
import IllegalActionError from "./actions/IllegalActionError";

export type GameActionDiceResult = {
  result: DiceResult, description?: string
}

export type GameActionUnit = {
  loc: Coordinate, id: string, name: string,
}

export type GameActionPath = {
  loc: Coordinate,
}

export type GameActionPhaseChange = {
  old_phase: GamePhase, new_phase: GamePhase, old_turn: number, new_turn: number,
  new_player: Player, messages: string[], done: boolean,
}

export type GameActionDetails = {
  action: string,
  old_initiative: number;
  message?: string,

  origin?: GameActionUnit[],
  path?: GameActionPath[],
  target?: GameActionUnit[],

  dice_result?: GameActionDiceResult[],
  phase_data?: GameActionPhaseChange,
}

export type GameActionData = {
  id?: number,
  sequence?: number,
  user: string,
  player: Player,
  created_at?: string,

  undone?: boolean,

  data: GameActionDetails,
};

export default class GameAction {
  data: GameActionData;
  game: Game;
  index: number;

  constructor(data: GameActionData, game: Game, index?: number) {
    this.data = data
    this.game = game
    this.index = index ? index : this.game.actions.length
  }

  get actionClass(): BaseAction {
    if (this.data.data.action === "create") {
      return new StateAction(this.data, this.game, this.index, "game created");
    } else if (this.data.data.action === "start") {
      return new StateAction(this.data, this.game, this.index, "game started");
    } else if (this.data.data.action === "join") {
      return new StateAction(
        this.data, this.game, this.index,
        `joined as ${this.data.player === 1 ? this.game.playerOneFaction : this.game.playerTwoFaction } player`
      );
    } else if (this.data.data.action === "leave") {
      return new StateAction(this.data, this.game, this.index, "left game");
    } else if (this.data.data.action === "kick") {
      return new StateAction(this.data, this.game, this.index, "kicked player out of game");
    } else if (this.data.data.action === "resign") {
      return new StateAction(this.data, this.game, this.index, "resigned game");
    } else if (this.data.data.action === "finish") {
      return new StateAction(this.data, this.game, this.index, "last turn complete, game over");
    } else if (this.data.data.action === "phase") {
      return new PhaseAction(this.data, this.game, this.index)
    } else {
      throw new IllegalActionError("unhandled action type");
    }
  }
}
