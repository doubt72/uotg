import { Player } from "../utilities/commonTypes";
import { getFormattedDate } from "../utilities/utilities";
import Game from "./Game"
import Map, { MapData } from "./Map";
import Unit, { UnitData } from "./Unit";

type ScenarioBaseData = {
  id: string;
  name: string;
  status: string;
  version: string;
  player_one: string;
  player_two: string;
}

export type ScenarioData = ScenarioBaseData & {
  metadata: {
    author: string;
    description: string[];
    date: [number, number, number];
    location: string;
    turns: number;
    first_action: Player;
    allied_units: { [index: number]: Unit[] };
    axis_units: { [index: number]: Unit[] };
    map_data: MapData;
  }
}

export type ScenarioListData = ScenarioBaseData & {
  complexity: number,
  wins: { one: number, two: number }
  rating: { average: number, count: number }
}

export default class Scenario {
  rawData: ScenarioData;

  code: string;
  name: string;
  author: string;
  status: string;
  version: string;
  playerOne: string;
  playerTwo: string;
  date: [number, number, number];
  location: string;
  description: string[];
  turns: number;
  firstAction: Player;
  map: Map;

  constructor(data: ScenarioData, game?: Game) {
    this.rawData = data

    this.code = data.id
    this.name = data.name
    this.author = data.metadata.author
    this.status = data.status ?? "p"
    this.version = data.version

    this.playerOne = data.player_one
    this.playerTwo = data.player_two

    this.date = data.metadata.date
    this.location = data.metadata.location
    this.description = data.metadata.description

    this.turns = data.metadata.turns
    this.firstAction = data.metadata.first_action
    if (game) {
      game._initiative = 0
    }

    this.map = new Map(data.metadata.map_data, this, game)
  }

  setUnits({ metadata }: ScenarioData, game?: Game) {
    // TODO: handle this later after we define unit data
  }

  get displayDate(): string {
    if (!this.date) { return "" }
    return getFormattedDate(this.date)
  }

  get statusName(): string | undefined {
    if (!this.status) { return undefined }
    return {
      p: "PROTOTYPE",
      a: "ALPHA",
      b: "BETA",
    }[this.status]
  }
}
