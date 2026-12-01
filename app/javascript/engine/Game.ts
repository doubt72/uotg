import { Coordinate, Player } from "../utilities/commonTypes";
import { deleteAPI, getAPI, postAPI, putAPI } from "../utilities/network";
import { otherPlayer, serverVersion } from "../utilities/utilities";
import Scenario, { ScenarioData } from "./Scenario";
import Unit from "./Unit";
import Counter from "./Counter";
import Hex from "./Hex";
import GameAction from "./GameAction";
import BaseAction, { significantActions } from "./actions/BaseAction";
import BaseState from "./control/state/BaseState";
import { checkPhase, GamePhase } from "./support/gamePhase";
import IllegalActionError from "./actions/IllegalActionError";

export type GameData = {
  id: number;
  name: string;
  scenario: ScenarioData;
  scenario_version: string;
  owner: string;

  status?: string;
  player_one: string;
  player_two: string;
  current_player: string;
  winner?: string;
  server_version: string;
  metadata: {
    turn: number;
  }

  suppress_network?: boolean;
}

export type ActionAnimationDetails = {
  index: number, loc: Coordinate, message: string[], textColor: string, backgroundColor: string
}

export type PlayerNotification = {
  title: string,
  message: string,
}

export default class Game {
  id: number;
  name: string;
  scenario: Scenario;
  scenarioVersion: string;
  ownerName: string;
  playerOneName: string = "";
  playerTwoName: string = "";
  winner?: string;
  _currentSequence = 1;

  refreshCallback: (g: Game, error?: [string, string, string?]) => void;

  _currentPlayer: Player;
  _initiativePlayer: Player;
  _turn: number = 0;
  _status?: string;
  _gameState?: BaseState;
  _phase: GamePhase;
  _actions: BaseAction[] = [];
  _lastActionIndex: number = -1;
  _initiative: number = 0;

  _suppressNetwork: boolean = false;
  _suppressAnimations: boolean = false;
  _testGame: boolean = false;

  _messageQueue: string[];
  _animationQueue: ActionAnimationDetails[];
  _animationIndex: number = 1;
  _updateTimer: NodeJS.Timeout | undefined;
  _resignationLevel: number;
  _deleteLevel: number;

  _playerOneNotification?: PlayerNotification;
  _playerTwoNotification?: PlayerNotification;

  _unitTesting = false;
  _replay = false;
  _replayIndex = 0;
  _replayOffboard: string[] = []
  _replay1Score?: number;
  _replay2Score?: number;

  _initialLoad: boolean = true;

  _syncActiveCheckFailed: boolean = false;

  _openOverlay?: Hex;
  _closeOverlay: boolean = false;

  serverVersion: string;

  constructor(data: GameData, refreshCallback: (g: Game, error?: [string, string, string?]) => void = () => {}) {
    this.id = data.id
    this.name = data.name
    this.scenario = new Scenario(data.scenario, this)
    this.scenarioVersion = this.scenario.version
    this.ownerName = data.owner
    this.playerOneName = data.player_one
    this.playerTwoName = data.player_two
    this._status = data.status

    this.refreshCallback = refreshCallback

    if (data.suppress_network) {
      this._suppressNetwork = data.suppress_network
      this._testGame = data.suppress_network
    }

    // Initial state, actions will modify
    this._currentPlayer = this.scenario.firstAction || 1
    this._initiativePlayer = this.scenario.firstAction || 1
    this._turn = 0
    this._phase = "Main"

    this._messageQueue = []
    this._animationQueue = []
    this._resignationLevel = 0
    this._deleteLevel = 0

    this.serverVersion = data.server_version

    this.loadAllActions()
  }

  get initiative(): number { return this._initiative }

  get phase(): GamePhase { return this._phase }

  setPhase(phase: GamePhase) { this._phase = phase }

  get status(): string | undefined { return this._status }

  setStatus(status: string) { this._status = status }

  get actions(): BaseAction[] { return this._actions }

  get playerOneNotification(): PlayerNotification | undefined {
    return this._playerOneNotification
  }

  setPlayerOneNotification(note: PlayerNotification) {
    this._playerOneNotification = note
  }

  get playerTwoNotification(): PlayerNotification | undefined {
    return this._playerTwoNotification
  }

  setPlayerTwoNotification(note: PlayerNotification) {
    this._playerTwoNotification = note
  }

  get openOverlay(): Hex | undefined { return this._openOverlay }

  setOpenOverlay(hex: Hex) { this._openOverlay = hex }

  clearOpenOverlay() { this._openOverlay = undefined }

  get closeOverlay(): boolean { return this._closeOverlay }

  setCloseOverlay(set: boolean) { this._closeOverlay = set }

  loadAllActions() {
    if (this.serverVersion !== serverVersion) { return }
    if (this._suppressNetwork) { return }

    getAPI(`/api/v1/game_actions?game_id=${this.id}`, {
      ok: response => response.json().then(json => {
        for (let i = 0; i < json.length; i++) {
          const action = new GameAction(json[i], this, i)
          this._suppressNetwork = true
          this._suppressAnimations = true
          this.executeAction(action, true)
          this._suppressAnimations = false
          this._suppressNetwork = false
        }
      })
    })
  }

  loadNewActions(actionId?: number) {
    if (this.serverVersion !== serverVersion) { return }

    const limit = actionId ? actionId - 1 : this._actions[this._lastActionIndex].id
    getAPI(`/api/v1/game_actions?game_id=${this.id}&after_id=${limit}`, {
      ok: response => response.json().then(json => {
        for (let i = 0; i < json.length; i++) {
          const action = new GameAction(json[i], this)
          this._suppressNetwork = true
          this.executeAction(action, true)
          this._suppressNetwork = false
        }
        this._initialLoad = false
        this._syncActiveCheckFailed = false
      })
    })
  }

  sortActions() {
    this._actions = this.sortedActions()
    for (let i = 0; i < this._actions.length; i++) { this._actions[i].index = i }
  }

  sortedActions(): BaseAction[] {
    return this._actions.sort((a, b) => {
      if (a.sequence !== undefined && b.sequence !== undefined) { return a.sequence - b.sequence }
      if (a.id !== undefined && b.id !== undefined) { return a.id - b.id }
      return a.index - b.index // fallback to current order
    })
  }

  get fullySynced(): boolean {
    const actions = this.sortedActions()
    let lastSequence = 0
    for (let i = 0; i < actions.length; i++) {
      if (lastSequence !== (actions[i].sequence ?? 0) - 1) {
        if (!this._unitTesting) { console.log("not in sync") }
        return false
      }
      lastSequence = actions[i].sequence as number
    }
    return true
  }

  get needsRectify(): boolean {
    if (!this.fullySynced) { return false }
    const actions = this.sortedActions()
    for (let i = 0; i < actions.length; i++) {
      if (!actions[i].executed) {
        if (!this._unitTesting) { console.log("needs rectify") }
        return true
      }
    }
    return false
  }

  canExecute(sequence: number): boolean {
    const actions = this.sortedActions()
    if (actions.length < 1) { return true }
    if ((this.findActionBySequence(sequence) as BaseAction).executed) { return false }
    for (let i = 0; i < actions.length; i++) {
      if (actions[i].executed && actions[i].sequence === sequence - 1) { return true }
    }
    return false
  }

  canExecuteUndo(sequence: number): boolean {
    const actions = this.sortedActions()
    if (actions[actions.length - 1].sequence === sequence) { return true }
    for (let i = actions.length - 1; i >= 0; i--) {
      if (actions[i].undone && actions[i].executedUndo && actions[i].sequence === sequence + 1) {
        return true
      }
    }
    return false
  }

  rectifyActions(backendSync: boolean) {
    if (!this.fullySynced) { return }
    this.sortActions()
    for (let i = 0; i < this._actions.length; i++) {
      const action = this._actions[i]
      if (!action.executed && this.canExecute(action.sequence ?? 0)) {
        this.executeAction(new GameAction(action, this), backendSync, false)
      }
    }
    this.refreshCallback(this)
  }

  increaseResignation() {
    this._resignationLevel += 1
    if (this._resignationLevel > 2) {
      const user = localStorage.getItem("username") as string
      let winner: Player = user === this.playerOneName ? 2 : 1
      if (this.playerOneName === this.playerTwoName) {
        winner = otherPlayer(this.currentPlayer)
      }
      this.executeAction(new GameAction({
        player: winner, user, data: {
          action: "resign", old_initiative: this._initiative,
        }
      }, this), false)
      this.refreshCallback(this)
    } 
  }

  clearResignation() { this._resignationLevel = 0 }

  increaseDelete() {
    this._deleteLevel += 1
    if (this._deleteLevel > 1) {
      deleteAPI(`/api/v1/games/${this.id}`, { ok: () => {} })
    }
  }

  clearDelete() { this._deleteLevel = 0 }

  addMessage(message: string) { this._messageQueue.push(message) }

  getMessage() { return this._messageQueue.pop() }

  addActionAnimations(data: {loc: Coordinate, type: string}[]) {
    if (this._suppressAnimations) { return }
    const animations = data.map(d => {
      if (d.type === "a") {
        return { loc: d.loc, message: ["hit"], textColor: "#FFF", backgroundColor: "#E00" }
      } else if (d.type === "b") {
        return { loc: d.loc, message: ["decoy", "removed"], textColor: "#FFF", backgroundColor: "#00E" }
      }
      console.log(`unexpected anim type ${d.type}`)
      return { loc: d.loc, message: ["???"], textColor: "#EE0", backgroundColor: "#000" }
    })
    // Stagger adding independent animations
    for (let i = 0; i < animations.length; i++) {
      const a = animations[i]
      const index = this._animationIndex++
      setTimeout(() => {
        this._animationQueue.push({
          index, loc: a.loc, message: a.message, textColor: a.textColor,
          backgroundColor: a.backgroundColor,
        })
        this.refreshCallback(this)
      }, i * 1000)
    }
  }

  getActionAnimations(): ActionAnimationDetails[] {
    const rc = this._animationQueue
    this._animationQueue = []
    return rc
  }

  get currentPlayer(): Player { return this._currentPlayer }

  get opponentPlayer(): Player { return otherPlayer(this._currentPlayer) }

  get initiativePlayer(): Player { return this._initiativePlayer }

  resetCurrentPlayer(): void {
    if (this.currentPlayer !== this._initiativePlayer) {
      this.togglePlayer()
    }
  }

  setCurrentPlayer(player: Player) {
    if (player !== this._currentPlayer) {
      this._currentPlayer = player
      if (this._suppressNetwork) { return }
      if (this._updateTimer) { clearTimeout(this._updateTimer) }
      // Avoid doing a bunch of updates at the same time when (say) cycling
      // through skipped phases, this makes sure that only the last change goes
      // to the DB (i.e., that irregular network delays don't cause the updates
      // to happen out of order and have the wrong user change being the last
      // change stored).  This isn't needed for turns, those changes happen
      // infrequently.
      this._updateTimer = setTimeout(() => {
        this._updateTimer = undefined
        putAPI(`/api/v1/games/${this.id}`, { game: { current_player: this.currentUser } }, {
          ok: () => {}
        })
      }, 1000)
    }
  }

  setCurrentInitiativePlayer(player: Player) {
    if (player !== this._initiativePlayer) { this._initiativePlayer = player }
  }

  togglePlayer() {
    this.setCurrentPlayer(otherPlayer(this.currentPlayer))
  }

  toggleInitiative() {
    this.setCurrentInitiativePlayer(otherPlayer(this._initiativePlayer))
    this.setCurrentPlayer(otherPlayer(this._currentPlayer))
  }

  get turn(): number { return this._turn }

  setTurn(turn: number) {
    if (turn !== this._turn) {
      this._turn = turn
      if (this._suppressNetwork) { return }
      putAPI(`/api/v1/games/${this.id}`, { game: { metadata: JSON.stringify({ turn: turn }) } }, {
        ok: () => {}
      })
    }
  }

  get currentUser(): string {
    return this.currentPlayer === 1 ? this.playerOneName : this.playerTwoName
  }

  get opponentUser(): string {
    return this.currentPlayer === 1 ? this.playerTwoName : this.playerOneName
  }

  get playerOneFaction(): string {
    if (!this.scenario.playerOne) { return "" }
    return this.scenario.playerOne[0]
  }

  get playerTwoFaction(): string {
    if (!this.scenario.playerTwo) { return "" }
    return this.scenario.playerTwo[0]
  }

  get currentPlayerFaction(): string {
    return this.currentPlayer === 1 ? this.playerOneFaction : this.playerTwoFaction
  }

  get opponentPlayerFaction(): string {
    return this.currentPlayer !== 1 ? this.playerOneFaction : this.playerTwoFaction
  }

  get initiativePlayerFaction(): string {
    return this._initiativePlayer === 1 ? this.playerOneFaction : this.playerTwoFaction
  }

  factionForPlayer(player: Player): string {
    return player === 1 ? this.playerOneFaction : this.playerTwoFaction
  }

  get gameState(): BaseState | undefined { return this._gameState }

  setGameState(state: BaseState): void {
    if (!this._unitTesting) { console.log(`setting game state: ${state.type}`) }
    this._gameState = state
  }

  clearGameState(): void {
    if (!this._unitTesting) { console.log("clearing game state") }
    this._gameState = undefined
  }

  // get moveState(): MoveState {
  //   return this._gameState as MoveState
  // }

  get finished(): boolean {
    let p1units = false
    let p2units = false
    for (const c of this.scenario.map.allCounters) {
      if (c.hasMarker) { continue }
      const u = c.unit
      if (u.faction === this.playerOneFaction) { p1units = true }
      if (u.faction === this.playerTwoFaction) { p2units = true }
      if (p1units && p2units) { return false }
    }
    return true
  }

  get playerOneScore(): number {
    if (this._replay1Score) { return this._replay1Score }
    let points = 0
    return points
  }

  get playerTwoScore(): number {
    if (this._replay2Score) { return this._replay2Score }
    let points = 0
    return points
  }

  findActionBySequence(sequence: number): BaseAction | false {
    for (const a of this._actions) {
      if (a.sequence === sequence) { return a }
    }
    return false
  }

  get lastAction(): BaseAction | undefined {
    if (this._lastActionIndex < 0) { return undefined }
    return this._actions[this._lastActionIndex]
  }

  get lastSignificantAction(): BaseAction | undefined {
    const start = this._replay ? this._replayIndex : this._actions.length - 1
    for (let i = start; i >= 0; i--) {
      const a = this._actions[i]
      if (a.undone) { continue }
      if (significantActions.includes(a.type)) {
        if (!this._replay) { this.scenario.map.setLastSelection(a) }
        return a
      }
    }
    this.scenario.map.clearAllLastSelections()
    return undefined
  }

  findUnitById(id: string): Unit | undefined {
    const counter = this.findCounterById(id)
    return counter ? counter.unit : undefined
  }

  findCounterById(id: string): Counter | undefined {
    const counter = this.scenario.map.findUnitById(id)
    if (counter) { return counter }
    return undefined
  }

  previousActionUndoPossible(index: number): boolean {
    let check = index - 1
    while(check >= 0 && this._actions[check].undone) {
      check--
    }
    if (check < 0) { return false }
    return this._actions[check].undoPossible
  }

  executeAction(action: GameAction, backendSync: boolean, checkRectify: boolean = true) {
    const m = action.actionClass
    if (m.sequence) {
      const em = this.findActionBySequence(m.sequence)
      if (em) {
        if (!em.id) {
          em.id = m.id
          this.refreshCallback(this)
        }
        if (m.undone && !em.undone) {
          if (this.canExecuteUndo(m.sequence)) {
            this.executeUndo(backendSync, m.sequence)
          } else { em.undone = true }
        }
        if (checkRectify && this.needsRectify) { this.rectifyActions(backendSync) }
        if (!m.undone && this.canExecute(m.sequence ?? this._currentSequence + 1)) {
          this._playerOneNotification = undefined
          this._playerTwoNotification = undefined
          em.mutateGame()
          if (!this._unitTesting) { console.log(`executing[bounce] ${m.sequence} : ${m.type}`) }
          em.executed = true
          this.refreshCallback(this)
        }
        return
      }
      if (m.sequence > this._currentSequence) { this._currentSequence = m.sequence }
    }
    try {
      if (!m.undone) {
        if (this.canExecute(m.sequence ?? this._currentSequence + 1)) {
          this._playerOneNotification = undefined
          this._playerTwoNotification = undefined
          m.mutateGame()
          if (!this._unitTesting) {
            console.log(`executing[new] ${m.sequence ?? this._currentSequence + 1} : ${m.type}`)
          }
          m.executed = true
          this._lastActionIndex = action.index
        }
      }
      this._actions.push(m)
      if (!m.sequence) {
        this._currentSequence++
        m.sequence = this._currentSequence
      }
      if (checkRectify && this.needsRectify) { this.rectifyActions(backendSync) }
      if (!this._suppressNetwork && m.id === undefined) {
        postAPI(`/api/v1/game_actions`, {
          game_action: {
            sequence: m.sequence, game_id: this.id, player: m.player, undone: false,
            data: JSON.stringify(m.data),
          }
        }, {
          ok: () => {},
        })
      }
      if (m.type !== "State" && !backendSync) { checkPhase(this, backendSync) }
      this.refreshCallback(this)
    } catch(err) {
      if (err instanceof IllegalActionError) {
        this.refreshCallback(this, ["illegal", err.message])
        throw err
      } else if (err instanceof Error) {
        this.refreshCallback(this, ["unknown", err.message])
        throw err
      }
      if (!backendSync) {
        throw err
      }
    }
  }

  get undoPossible() {
    if (!this.lastAction) { return false }
    return this.lastAction.undoPossible
  }

  executeUndo(backendSync: boolean, seq?: number) {
    this.scenario.map.clearAllSelections()
    if (!this.lastAction) { return }
    const sequence = seq === undefined ? this.lastAction.sequence as number : seq
    const action = this.findActionBySequence(sequence)
    if (!action) { return }
    if (!this._unitTesting) { console.log(`undoing ${sequence} : ${action.type}`) }
    action.undo()
    action.undone = true
    action.executedUndo = true
    if (this._lastActionIndex >= action.index) {
      for (let i = this._lastActionIndex; i >= 0; i--) {
        if (this._actions[i].undone) { continue }
        this._lastActionIndex = i
        break
      }
    }

    if (action.lastUndoCascade) {
      this.executeUndo(backendSync, sequence - 1)
    } else {
      if (!this._suppressNetwork && !backendSync) {
        postAPI(`/api/v1/game_actions/${action.id}/undo`, {}, { ok: () => {} })
      }
    }
    this.clearGameState()
    this.refreshCallback(this)
  }

  cancelAction() {
    this._closeOverlay = true
    this.clearGameState()
  }

  get passAmount(): number {
    if (this.currentPlayer === 1) {
      if (this._initiative < 0) { return 0 }
    } else {
      if (this._initiative > 0) { return 0 }
    }
    return -1
  }

  passInitiative() { this.updateInitiative(this.passAmount) }

  updateInitiative(amount: number) {
    if (this.currentPlayer === 1) {
      this._initiative += amount
    } else {
      this._initiative -= amount
    }
    if (this._initiative > 7) { this._initiative = 7 }
    if (this._initiative < -7) { this._initiative = -7 }
  }

  endTurnInitiative() {
    if (this._initiative > 4) { this._initiative = 4 }
    if (this._initiative < -4) { this._initiative = -4 }
  }
}
