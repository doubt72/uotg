# frozen_string_literal: true

module Scenarios
  class Scenario000 < Base
    ID = "000"
    NAME = "Tutorial"
    STATUS = "p"
    VERSION = "0.1"
    PLAYER_ONE = "blue"
    PLAYER_TWO = "red"

    DATE = [1900, 1, 1].freeze
    LAYOUT = [19, 14].freeze

    class << self
      def generate
        {
          author: "nobody",
          description:,
          date:,
          location: "nowhere",
          turns: 5,
          first_action: 1,
          transport: [
            { pool: 0, range: 12 },
            { pool: 0, range: 12 },
          ],
          player_one_formations: [
            {
              name: "Blue Force",
              color: "#66D",
              stroke: "#FFF",
              children: [
                {
                  name: "Blue Division",
                  iconColor: "#00B",
                  iconStroke: "#FFF",
                  children: [
                    {
                      name: "1 Brigade",
                      children: [],
                    },
                    {
                      name: "2 Brigade",
                      children: [],
                    },
                    {
                      name: "3 Brigade",
                      children: [],
                    },
                  ],
                },
              ],
            },
          ],
          player_two_formations: [
            {
              name: "Red Force",
              color: "#D55",
              stroke: "#FFF",
              children: [
                {
                  name: "Red Division",
                  iconColor: "#B00",
                  iconStroke: "#FFF",
                  children: [
                    {
                      name: "1 Brigade",
                      children: [],
                    },
                    {
                      name: "2 Brigade",
                      children: [],
                    },
                    {
                      name: "3 Brigade",
                      children: [],
                    },
                  ],
                },
              ],
            },
          ],
          map_data:,
        }
      end

      def description
        [
          "no description yet",
        ].freeze
      end

      def map_data
        {
          layout:,
          hexes:,
          units:,
          base_terrain: "Grass",
        }
      end

      def units
        [
          {
            turn: 0, x: 14, y: 5,
            unit: {
              id: "unit-14-5-0", n: "3 Battery", i: "Mobile Artillery",
              s: "Battalion", f: "blue", x: "1 Brigade", q: "1",
              fp: "1", mv: "1", mvt: "1", r: "5", rfp: "2", mvo: "1",
            },
          },
          {
            turn: 0, x: 15, y: 5,
            unit: {
              id: "unit-15-5-0", n: "3 Engineer", i: "Engineer",
              s: "Company", f: "blue", x: "1 Brigade", q: "1",
              fp: "1", mv: "4", mvt: "1", eng: "1", mvo: "1", sn: "2",
            },
          },
          {
            turn: 0, x: 15, y: 6,
            unit: {
              id: "unit-15-6-0", n: "3 Mobile", i: "Headquarters",
              s: "Brigade", f: "blue", x: "1 Brigade", q: "1",
              fp: "1", mv: "1", mvt: "1", mvo: "1", r: "5", hq: "4",
            },
          },
          {
            turn: 0, x: 14, y: 6,
            unit: {
              id: "unit-14-6-0", n: "3 Recon", i: "Recon",
              s: "Company", f: "blue", x: "1 Brigade", q: "1",
              fp: "1", mv: "7", mvv: "1", rec: "1",
            },
          },
          {
            turn: 0, x: 13, y: 3,
            unit: {
              id: "unit-13-3-0", n: "3-1 Btn", i: "Mobile",
              s: "Battalion", f: "blue", x: "1 Brigade", q: "6",
              fp: "8", mv: "4", mvt: "1", mvo: "1",
            },
          },
          {
            turn: 0, x: 13, y: 4,
            unit: {
              id: "unit-13-4-0", n: "3-2 Btn", i: "Mobile",
              s: "Battalion", f: "blue", x: "1 Brigade", q: "6",
              fp: "8", mv: "4", mvt: "1", mvo: "1",
            },
          },
          {
            turn: 0, x: 12, y: 5,
            unit: {
              id: "unit-12-5-0", n: "3-3 Btn", i: "Mobile",
              s: "Battalion", f: "blue", x: "1 Brigade", q: "6",
              fp: "8", mv: "4", mvt: "1", mvo: "1",
            },
          },
          {
            turn: 0, x: 13, y: 7,
            unit: {
              id: "unit-13-7-0", n: "3-4 Btn", i: "Mobile",
              s: "Battalion", f: "blue", x: "1 Brigade", q: "6",
              fp: "8", mv: "4", mvt: "1", mvo: "1",
            },
          },
          {
            turn: 0, x: 14, y: 12,
            unit: {
              id: "unit-14-12-0", n: "4 Armored", i: "Headquarters",
              s: "Brigade", f: "blue", x: "2 Brigade", q: "1",
              fp: "1", mv: "1", mvt: "1", mvo: "1", r: "5", hq: "4", sn: "2",
            },
          },
          {
            turn: 0, x: 13, y: 10,
            unit: {
              id: "unit-13-10-0", n: "4 Battery", i: "Armored Artillery",
              s: "Battalion", f: "blue", x: "2 Brigade", q: "1",
              h: "1", fp: "1", mv: "5", mvv: "1", r: "5", rfp: "2",
            },
          },
          {
            turn: 0, x: 13, y: 11,
            unit: {
              id: "unit-13-11-0", n: "4 Engineer", i: "Armored Engineer",
              s: "Company", f: "blue", x: "2 Brigade", q: "1",
              h: "1", fp: "1", mv: "5", mvv: "1", eng: "1", sn: "2",
            },
          },
          {
            turn: 0, x: 13, y: 12,
            unit: {
              id: "unit-13-12-0", n: "4 Recon", i: "Armored Recon",
              s: "Company", f: "blue", x: "2 Brigade", q: "1",
              h: "1", fp: "1", mv: "7", mvv: "1", rec: "1",
            },
          },
          {
            turn: 0, x: 11, y: 12,
            unit: {
              id: "unit-11-12-0", n: "4-1 Btn", i: "Armored",
              s: "Battalion", f: "blue", x: "2 Brigade", q: "6",
              h: "1", fp: "7", sh: "6", mv: "6", mvv: "1",
            },
          },
          {
            turn: 0, x: 12, y: 12,
            unit: {
              id: "unit-12-12-0", n: "4-2 Btn", i: "Armored",
              s: "Battalion", f: "blue", x: "2 Brigade", q: "6",
              h: "1", fp: "7", sh: "6", mv: "6", mvv: "1",
            },
          },
          {
            turn: 0, x: 11, y: 10,
            unit: {
              id: "unit-11-10-0", n: "4-3 Btn", i: "Mechanized",
              s: "Battalion", f: "blue", x: "2 Brigade", q: "6",
              h: "1", fp: "8", sh: "3", mv: "6", mvv: "1",
            },
          },
          {
            turn: 0, x: 11, y: 9,
            unit: {
              id: "unit-11-9-0", n: "4-4 Btn", i: "Mechanized",
              s: "Battalion", f: "blue", x: "2 Brigade", q: "6",
              h: "1", fp: "8", sh: "3", mv: "6", mvv: "1",
            },
          },
          {
            turn: 0, x: 18, y: 5,
            unit: {
              id: "unit-18-5-0", n: "1 Sqdn", i: "Fighter",
              s: "Battalion", f: "blue", x: "3 Brigade", q: "0",
              ac: "1", fp: "0", mv: "0", r: "99", rfp: "4",
            },
          },
          {
            turn: 0, x: 15, y: 4,
            unit: {
              id: "unit-15-4-0", n: "2 Sqdn", i: "Att Helicopter",
              s: "Battalion", f: "blue", x: "3 Brigade", q: "0",
              ac: "1", fp: "0", mv: "12", r: "12", rfp: "2",
            },
          },
          {
            turn: 0, x: 18, y: 7,
            unit: {
              id: "unit-18-7-0", n: "Supply", i: "Supply",
              s: "Battalion", f: "blue", x: "3 Brigade", q: "0",
              fp: "0", mv: "0", r: "12", sup: "1",
            },
          },
          {
            turn: 0, x: 8, y: 9,
            unit: {
              id: "unit-8-9-0", n: "1 AT Batt", i: "Antitank",
              s: "Company", f: "red", x: "1 Brigade", q: "1",
              fp: "1", mv: "1", mvt: "1", at: "1",
            },
          },
          {
            turn: 0, x: 8, y: 8,
            unit: {
              id: "unit-8-8-0", n: "1 Battery", i: "Artillery",
              s: "Battalion", f: "red", x: "1 Brigade", q: "1",
              fp: "1", mv: "1", mvt: "1", r: "5", rfp: "2",
            },
          },
          {
            turn: 0, x: 7, y: 7,
            unit: {
              id: "unit-7-7-0", n: "1 Engineer", i: "Engineer",
              s: "Company", f: "red", x: "1 Brigade", q: "1",
              fp: "1", mv: "4", mvt: "1", eng: "1", mvo: "1", sn: "1",
            },
          },
          {
            turn: 0, x: 8, y: 7,
            unit: {
              id: "unit-8-7-0", n: "1 Infantry", i: "Headquarters",
              s: "Brigade", f: "red", x: "1 Brigade", q: "1",
              fp: "1", mv: "1", mvt: "1", mvo: "1", r: "5", hq: "3",
            },
          },
          {
            turn: 0, x: 9, y: 7,
            unit: {
              id: "unit-9-7-0", n: "1-1 Btn", i: "Infantry",
              s: "Battalion", f: "red", x: "1 Brigade", q: "5",
              fp: "9", mv: "4", mvt: "1",
            },
          },
          {
            turn: 0, x: 9, y: 9,
            unit: {
              id: "unit-9-9-0", n: "1-2 Btn", i: "Infantry",
              s: "Battalion", f: "red", x: "1 Brigade", q: "5",
              fp: "9", mv: "4", mvt: "1",
            },
          },
          {
            turn: 0, x: 9, y: 11,
            unit: {
              id: "unit-9-11-0", n: "1-3 Btn", i: "Infantry",
              s: "Battalion", f: "red", x: "1 Brigade", q: "5",
              fp: "9", mv: "4", mvt: "1",
            },
          },
          {
            turn: 0, x: 6, y: 6,
            unit: {
              id: "unit-6-6-0", n: "2 AA Batt", i: "Antiair",
              s: "Battalion", f: "red", x: "2 Brigade", q: "1",
              fp: "1", mv: "1", mvt: "1", aa: "12", r: "4",
            },
          },
          {
            turn: 0, x: 6, y: 4,
            unit: {
              id: "unit-6-4-0", n: "2 Battery", i: "Artillery",
              s: "Battalion", f: "red", x: "2 Brigade", q: "1",
              fp: "1", mv: "1", mvt: "1", r: "5", rfp: "2",
            },
          },
          {
            turn: 0, x: 5, y: 5,
            unit: {
              id: "unit-5-5-0", n: "2 Infantry", i: "Headquarters",
              s: "Brigade", f: "red", x: "2 Brigade", q: "1",
              fp: "1", mv: "1", mvt: "1", mvo: "1", r: "5", hq: "3",
            },
          },
          {
            turn: 0, x: 8, y: 2,
            unit: {
              id: "unit-8-2-0", n: "2-1 Btn", i: "Infantry",
              s: "Battalion", f: "red", x: "2 Brigade", q: "5",
              fp: "9", mv: "4", mvt: "1",
            },
          },
          {
            turn: 0, x: 8, y: 4,
            unit: {
              id: "unit-8-4-0", n: "2-2 Btn", i: "Infantry",
              s: "Battalion", f: "red", x: "2 Brigade", q: "5",
              fp: "9", mv: "4", mvt: "1",
            },
          },
          {
            turn: 0, x: 5, y: 3,
            unit: {
              id: "unit-5-3-0", n: "2-3 Btn", i: "Infantry",
              s: "Battalion", f: "red", x: "2 Brigade", q: "5",
              fp: "9", mv: "4", mvt: "1",
            },
          },
          {
            turn: 0, x: 0, y: 10,
            unit: {
              id: "unit-0-10-0", n: "Supply", i: "Supply",
              s: "Battalion", f: "red", x: "3 Brigade", q: "0",
              fp: "0", mv: "0", r: "12", sup: "1",
            },
          },
        ]
      end

      def hexes
        [
          [
            { t: "Open", h: 1 },
            {
              t: "Open", h: 1,
              r: { t: "Secondary", d: [2, 5] },
            },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Forest", r: { t: "Secondary", d: [2, 6] } },
            { t: "Open" },
            { t: "Lake" },
            { t: "Lake" },
            { t: "Lake" },
            { t: "Open" },
            { t: "Open", r: { t: "Secondary", d: [3, 5] } },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
          ],
          [
            { t: "Forest", h: 1 },
            {
              t: "Open", h: 1,
              r: { t: "Secondary", d: [2, 5] },
            },
            { t: "Forest" },
            { t: "Open" },
            { t: "Forest", r: { t: "Secondary", d: [3, 6] } },
            { t: "Forest" },
            { t: "Open" },
            { t: "Open" },
            { t: "Lake" },
            { t: "Forest" },
            { t: "Open" },
            { t: "Open", r: { t: "Secondary", d: [2, 5] } },
            { t: "Open" },
            { t: "Open" },
            { t: "Forest" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
          ],
          [
            { t: "Forest" },
            { t: "Forest", h: 1 },
            {
              t: "Open", h: 1,
              r: { t: "Secondary", d: [2, 4] },
            },
            { t: "Open", r: { t: "Secondary", d: [1, 4] } },
            {
              t: "Open", vp: [2, 1],
              r: { t: "Secondary", d: [1, 3, 4, 5] },
              u: { t: "Town", e: [] },
              n: { t: "Westerton", s: "Small", c: "Black", x: -0.05, y: -0.2, a: "end" },
            },
            { t: "Open", r: { t: "Secondary", d: [1, 4] } },
            { t: "Forest", r: { t: "Secondary", d: [1, 4] } },
            { t: "Open", r: { t: "Secondary", d: [1, 4] } },
            { t: "Open", r: { t: "Secondary", d: [1, 4] } },
            {
              t: "Open",
              r: { t: "Secondary", d: [1, 4] },
              br: [{ t: "Bridge", d: 1 }],
              b: { t: "Major River", e: [1] },
            },
            { t: "Forest", r: { t: "Secondary", d: [1, 4] } },
            { t: "Open", r: { t: "Secondary", d: [1, 4] } },
            {
              t: "Open", vp: [2, 1],
              r: { t: "Secondary", d: [1, 2, 4, 6] },
              u: { t: "Town", e: [] },
              n: { t: "Northtown", s: "Small", c: "Black", x: 0.05, y: -0.2, a: "start" },
            },
            { t: "Open", r: { t: "Secondary", d: [1, 5] } },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
          ],
          [
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            {
              t: "Open",
              r: { t: "Secondary", d: [2, 5] },
              sr: { t: "Secondary", d: [2, 5] },
            },
            { t: "Forest" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open", b: { t: "Major River", e: [1, 2] } },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Open", r: { t: "Secondary", d: [3, 6] } },
            { t: "Open" },
            {
              t: "Forest",
              r: { t: "Secondary", d: [2, 5] },
              sr: { t: "Secondary", d: [2, 5] },
            },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
          ],
          [
            { t: "Open" },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Forest" },
            {
              t: "Open",
              r: { t: "Secondary", d: [2, 5] },
              sr: { t: "Secondary", d: [2, 5] },
            },
            { t: "Open", rr: { d: [4, 6] } },
            { t: "Open", rr: { d: [1, 4] } },
            {
              t: "Open",
              rr: { d: [1, 4] },
              b: { t: "Major River", e: [3, 5] },
            },
            {
              t: "Open",
              br: [{ t: "Bridge", d: 1 }],
              rr: { d: [1, 4] },
              b: { t: "Major River", e: [1] },
            },
            { t: "Open", rr: { d: [1, 5] } },
            { t: "Open", r: { t: "Secondary", d: [3, 6] } },
            { t: "Open" },
            { t: "Open" },
            {
              t: "Open",
              r: { t: "Secondary", d: [2, 5] },
              sr: { t: "Secondary", d: [2, 5] },
            },
            { t: "Open", u: { t: "Airfield", e: [] } },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
          ],
          [
            { t: "Open" },
            { t: "Open" },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Open", u: { t: "Airfield", e: [6] } },
            {
              t: "Open", vp: [2, 1],
              r: { t: "Primary", d: [2, 5] },
              rr: { d: [3, 6] },
              u: { t: "Major City", e: [5, 6] },
            },
            { t: "Open" },
            { t: "Open", b: { t: "Major River", e: [4] } },
            { t: "Open", b: { t: "River", e: [3] } },
            { t: "Open", b: { t: "River", e: [1] } },
            {
              t: "Open",
              r: { t: "Secondary", d: [3, 6] },
              rr: { d: [2, 5] },
            },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            {
              t: "Open",
              r: { t: "Secondary", d: [2, 5] },
              sr: { t: "Secondary", d: [2, 5] },
            },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Offmap 1" },
          ],
          [
            { t: "Forest" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open", r: { t: "Primary", d: [4, 6] } },
            {
              t: "Open", vp: [2, 1],
              r: { t: "Primary", d: [1, 4] },
              br: [{ t: "Bridge", d: 4 }],
              rr: { d: [3, 6] },
              u: { t: "Major City", e: [3, 4] },
              n: { t: "Central City", s: "Large", c: "Black", x: -0.5, y: 0.05, a: "end" },
            },
            {
              t: "Open", vp: [2, 3],
              r: { t: "Primary", d: [1, 2, 5] },
              br: [{ t: "Bridge", d: 1 }, { t: "Bridge", d: 2 }],
              b: { t: "Major River", e: [1, 2, 3] },
              u: { t: "Major City", e: [1, 2] },
            },
            { t: "Open", b: { t: "Major River", e: [1] } },
            { t: "Open", b: { t: "Major River", e: [1, 2] } },
            { t: "Open", b: { t: "River", e: [3] } },
            {
              t: "Open",
              r: { t: "Secondary", d: [3, 6] },
              b: { t: "River", e: [1] },
            },
            { t: "Open", rr: { d: [2, 5] } },
            { t: "Open" },
            { t: "Open" },
            { t: "Open", r: { t: "Primary", d: [4, 6] } },
            {
              t: "Open", vp: [1, 3],
              r: { t: "Primary", d: [1, 4] },
              sr: { t: "Secondary", d: [2, 5] },
              u: { t: "City", e: [] },
              n: { t: "East City", s: "Medium", c: "Black", x: 0.1, y: -0.45, a: "start" },
            },
            { t: "Open", r: { t: "Primary", d: [1, 4] } },
            { t: "Open", r: { t: "Primary", d: [1, 4] } },
            { t: "Open", r: { t: "Primary", d: [1, 4] } },
          ],
          [
            { t: "Forest" },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Open", r: { t: "Primary", d: [3, 6] } },
            { t: "Open", rr: { d: [3, 6] } },
            { t: "Open", b: { t: "Major River", e: [1, 2] } },
            {
              t: "Open",
              r: { t: "Primary", d: [2, 4] },
              b: { t: "Major River", e: [3] },
            },
            {
              t: "Open",
              r: { t: "Primary", d: [1, 4] },
              b: { t: "Major River", e: [2] },
            },
            { t: "Open", r: { t: "Primary", d: [1, 4] } },
            {
              t: "Open", vp: [2, 1],
              r: { t: "Primary", d: [1, 4] },
              sr: { t: "Secondary", d: [3, 6] },
              br: [{ t: "Bridge", d: 3 }],
              b: { t: "River", e: [3] },
              u: { t: "Town", e: [] },
              n: { t: "Centerville", s: "Small", c: "Black", x: -0.05, y: -0.2, a: "end" },
            },
            {
              t: "Open",
              r: { t: "Primary", d: [1, 4] },
              b: { t: "River", e: [2, 3] },
            },
            {
              t: "Open",
              r: { t: "Primary", d: [1, 4] },
              br: [{ t: "Bridge", d: 1 }],
              rr: { d: [2, 5] },
              b: { t: "River", e: [1] },
            },
            { t: "Open", r: { t: "Primary", d: [1, 4] } },
            { t: "Open", r: { t: "Primary", d: [1, 3] } },
            { t: "Open" },
            { t: "Open", r: { t: "Secondary", d: [2, 5] } },
            { t: "Open", rr: { d: [4, 6] } },
            { t: "Open", rr: { d: [1, 4] } },
            { t: "Offmap 1", rr: { d: [1, 4] } },
          ],
          [
            { t: "Open" },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Open", r: { t: "Primary", d: [3, 6] } },
            { t: "Open", rr: { d: [3, 6] } },
            { t: "Open", b: { t: "Major River", e: [3] } },
            { t: "Open", b: { t: "River", e: [1] } },
            { t: "Forest" },
            { t: "Open" },
            { t: "Open", r: { t: "Secondary", d: [3, 6] } },
            { t: "Open" },
            { t: "Open", b: { t: "River", e: [1, 2] } },
            { t: "Open", rr: { d: [2, 4] } },
            { t: "Open", rr: { d: [1, 4] } },
            { t: "Open", rr: { d: [1, 4] } },
            { t: "Open", rr: { d: [1, 4] } },
            {
              t: "Open",
              r: { t: "Secondary", d: [2, 5] },
              rr: { d: [1, 3] },
            },
            { t: "Open" },
            { t: "Open" },
          ],
          [
            { t: "Open", r: { t: "Primary", d: [1, 4] } },
            { t: "Open", r: { t: "Primary", d: [1, 4] } },
            {
              t: "Open", vp: [2, 1],
              r: { t: "Primary", d: [1, 3] },
              sr: { t: "Secondary", d: [5] },
              u: { t: "Town", e: [] },
              n: { t: "Crossfield", s: "Small", c: "Black", x: -0.2, y: 0.35, a: "end" },
            },
            { t: "Open", rr: { d: [3, 6] } },
            { t: "Forest" },
            { t: "Open", b: { t: "River", e: [3] } },
            { t: "Forest", b: { t: "River", e: [1] } },
            { t: "Forest" },
            { t: "Open", r: { t: "Secondary", d: [3, 5, 6] } },
            { t: "Forest" },
            { t: "Open", b: { t: "River", e: [3] } },
            { t: "Open", b: { t: "River", e: [1] } },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open", r: { t: "Secondary", d: [2, 4, 6] } },
            { t: "Open", r: { t: "Secondary", d: [1, 5] } },
            { t: "Open" },
          ],
          [
            { t: "Offmap 2", rr: { d: [1, 4] } },
            { t: "Open", rr: { d: [1, 4] } },
            { t: "Open", rr: { d: [1, 4] } },
            {
              t: "Open",
              r: { t: "Secondary", d: [2, 5] },
              rr: { d: [1, 3] },
            },
            { t: "Forest" },
            { t: "Open" },
            { t: "Forest", b: { t: "River", e: [1, 2] } },
            { t: "Forest" },
            { t: "Open", r: { t: "Secondary", d: [3, 6] } },
            { t: "Open", sr: { t: "Secondary", d: [2, 5] } },
            { t: "Open" },
            { t: "Open", b: { t: "River", e: [1, 2] } },
            { t: "Open" },
            { t: "Open" },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Open", r: { t: "Secondary", d: [3, 6] } },
            { t: "Open" },
            { t: "Open", r: { t: "Secondary", d: [2, 5] } },
          ],
          [
            {
              t: "Open", h: 1,
              b: { t: "Steep", e: [2, 3] },
            },
            {
              t: "Open", h: 1,
              b: { t: "Steep", e: [2, 3] },
            },
            {
              t: "Open", h: 1,
              b: { t: "Steep", e: [2, 3, 4] },
            },
            { t: "Open", r: { t: "Secondary", d: [2, 5] } },
            { t: "Open" },
            { t: "Open", b: { t: "River", e: [1, 2] } },
            { t: "Forest" },
            { t: "Open", r: { t: "Secondary", d: [3, 6] } },
            {
              t: "Open", h: 1,
              b: { t: "Steep", e: [1, 2, 3] },
            },
            {
              t: "Open", h: 1,
              r: { t: "Secondary", d: [2, 6] },
              b: { t: "Steep", e: [2, 3, 4] },
            },
            { t: "Open", b: { t: "River", e: [3] } },
            { t: "Open", b: { t: "River", e: [2, 3] } },
            { t: "Open", b: { t: "River", e: [1] } },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Forest", r: { t: "Secondary", d: [3, 6] } },
            { t: "Open" },
            { t: "Open" },
            { t: "Open", r: { t: "Secondary", d: [2, 4] } },
          ],
          [
            { t: "Open", h: 1 },
            { t: "Forest", h: 1 },
            { t: "Forest", h: 1 },
            {
              t: "Open", h: 1,
              r: { t: "Secondary", d: [4, 6] },
              b: { t: "Steep", e: [3, 4, 5] },
            },
            { t: "Open", r: { t: "Secondary", d: [1, 2, 4] } },
            {
              t: "Open",
              r: { t: "Secondary", d: [1, 4] },
              b: { t: "River", e: [3] },
            },
            {
              t: "Open",
              r: { t: "Secondary", d: [1, 4] },
              br: [{ t: "Bridge", d: 1 }],
              b: { t: "River", e: [1] },
            },
            { t: "Open", r: { t: "Secondary", d: [1, 3] } },
            {
              t: "Open", h: 1,
              b: { t: "Escarpment", e: [1, 2] },
            },
            {
              t: "Open", h: 1, vp: [2, 1],
              r: { t: "Secondary", d: [3, 4, 6] },
              u: { t: "Town", e: [] },
              n: { t: "Hilltop", s: "Small", c: "Black", x: -0.05, y: -0.2, a: "end" },
            },
            {
              t: "Open", h: 1,
              r: { t: "Secondary", d: [1, 4] },
              b: { t: "Steep", e: [3, 4, 5] },
            },
            { t: "Open", r: { t: "Secondary", d: [1, 4] } },
            {
              t: "Open",
              r: { t: "Secondary", d: [1, 4] },
              b: { t: "River", e: [3] },
            },
            {
              t: "Open",
              r: { t: "Secondary", d: [1, 4] },
              br: [{ t: "Bridge", d: 1 }],
              b: { t: "River", e: [1] },
            },
            { t: "Open", r: { t: "Secondary", d: [1, 4, 6] } },
            { t: "Forest", r: { t: "Secondary", d: [1, 3] } },
            { t: "Forest" },
            { t: "Open" },
            { t: "Open" },
          ],
          [
            { t: "Forest", h: 1 },
            { t: "Forest", h: 1 },
            {
              t: "Open", h: 1,
              r: { t: "Secondary", d: [3, 6] },
              b: { t: "Steep", e: [4] },
            },
            { t: "Open" },
            { t: "Open" },
            { t: "Open", b: { t: "River", e: [1, 2] } },
            { t: "Open" },
            {
              t: "Open", h: 1,
              b: { t: "Escarpment", e: [1, 2] },
            },
            {
              t: "Open", h: 1,
              r: { t: "Secondary", d: [3, 6] },
            },
            {
              t: "Open", h: 1,
              b: { t: "Steep", e: [4] },
            },
            { t: "Open" },
            { t: "Open" },
            { t: "Open", b: { t: "River", e: [1, 2] } },
            { t: "Open", r: { t: "Secondary", d: [3, 6] } },
            { t: "Forest" },
            { t: "Forest" },
            { t: "Open" },
            { t: "Open" },
            { t: "Open" },
          ],
        ]
      end
    end
  end
end
