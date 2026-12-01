import { otherPlayer } from "../../utilities/utilities"
import Game from "../Game"
import GameAction, { GameActionData, GameActionPhaseChange } from "../GameAction"

export type GamePhase = "Main" | "Supply" | "Weather"

export function checkPhase(game: Game, backendSync: boolean) {
  if (backendSync) { return }
  const oldPhase = game.phase
  const oldTurn = game.turn
  const phaseData: GameActionPhaseChange = {
    old_phase: oldPhase, new_phase: oldPhase, messages: [],
    old_turn: oldTurn, new_turn: oldTurn, new_player: game.currentPlayer,
    done: false,
  }
  const data: GameActionData = {
    player: game.currentPlayer, user: game.currentUser,
    data: { action: "phase", phase_data: phaseData, old_initiative: game.initiative }
  }
  if (oldPhase === "Main") {
    main(game, data)
  } else if (oldPhase === "Supply") {
    supply(game, data)
  } else if (oldPhase === "Weather") {
    weather(game, data)
  }
  if (oldPhase !== phaseData.new_phase || oldTurn !== phaseData.new_turn ||
      data.player !== phaseData.new_player) {
    game.executeAction(new GameAction(data, game), backendSync)
    if (phaseData.done) {
      let winner = game.initiativePlayer
      if (game.playerOneScore !== game.playerTwoScore) {
        winner = game.playerOneScore > game.playerTwoScore ? 1 : 2
      }
      game.clearGameState()
      game.setStatus("complete")
      game.executeAction(new GameAction({
        player: winner, user: game.currentUser, data: {
          action: "finish", old_initiative: game.initiative,
        }
      }, game), backendSync)
    }
  }
}

function main(game: Game, data: GameActionData): void {
//   const phaseData: GameActionPhaseChange = data.data.phase_data as GameActionPhaseChange
//   let index = game.lastActionIndex - 1
//   let previousAction = game.actions[index--]
//   while (previousAction && (previousAction.undone || previousAction.type === "squad_split" ||
//            previousAction.type === "squad_join")) {
//     previousAction = game.actions[index--]
//   }
//   if (game.lastAction?.type === "pass" && previousAction?.type === "pass") {
//     phaseData.messages.push("both players have passed, main phase complete")
//     phaseData.new_player = game.currentInitiativePlayer
//     phaseData.new_phase = gamePhaseType.CleanupCloseCombat
//     phaseData.messages.push("starting close combat")
//     game.setCloseCombatChecks()
//     if (!game.anyCloseCombatLeft) {
//       phaseData.messages.push("no units in contact, skipping")
//     }
//     cleanupCloseCombat(game, data)
//   }
}

function supply(game: Game, data: GameActionData): void {
//   const phaseData: GameActionPhaseChange = data.data.phase_data as GameActionPhaseChange
//   if (game.lastAction?.type !== "status_update") { return }
//   phaseData.messages.push("status update complete")
//   phaseData.new_player = game.currentInitiativePlayer
//   phaseData.new_phase = gamePhaseType.CleanupSmoke
//   phaseData.messages.push("starting smoke dispersion check")
//   game.addSmokeCheckState()
//   if (game.smokeCheckNeeded.length < 1) {
//     phaseData.messages.push("no smoke counters, skipping")
//   }
//   cleanupSmoke(game, data)
}

function weather(game: Game, data: GameActionData): void {
//   const phaseData: GameActionPhaseChange = data.data.phase_data as GameActionPhaseChange
//   const oldTurn = phaseData.old_turn
//   game.addVariableWindState()
//   if (game.checkWindDirection || game.checkWindSpeed) { return }
//   phaseData.messages.push("variable wind check complete")
//   phaseData.new_phase = gamePhaseType.Deploy
//   phaseData.new_player = game.currentInitiativePlayer
//   phaseData.new_turn = oldTurn + 1
//   phaseData.messages.push(`starting ${formatNation(game, phaseData.new_player)} deployment`)
//   deploy(game, data)
}
