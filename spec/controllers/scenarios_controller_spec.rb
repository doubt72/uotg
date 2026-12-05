# frozen_string_literal: true

require "rails_helper"

RSpec.describe Api::V1::ScenariosController do
  let(:scenario_name) { "Test" }
  let(:real_scenario_name) { "Tutorial" }

  before :all do
    unless defined?(Scenarios::Scenario0TT)
      class Scenarios::Scenario0TT < Scenarios::Base # rubocop:disable Style/ClassAndModuleChildren
        ID = "0TT"
        NAME = "Test"
        PLAYER_ONE = %w[ussr].freeze
        PLAYER_TWO = %w[ger].freeze
        STATUS = "p"
        DATE = [1941, 6, 15].freeze
        LAYOUT = [15, 23].freeze
        PLAYER_ONE_UNITS = {}.freeze
        PLAYER_TWO_UNITS = {}.freeze

        class << self
          def generate
            {
              player_one_units: { "0" => [] },
              player_two_units: { "0" => [] },
              map_data: { layout: [15, 11] },
            }
          end
        end
      end
    end
  end

  describe "index" do
    it "gets first page of scenarios with no filters and default sorting" do
      get :index, params: { status: "p*" }

      expect(response.status).to be == 200
      expect(JSON.parse(response.body)["data"].length).to be == 2
    end

    # TODO: fix when there are actual scenarios
    it "gets correct winner data" do
      game1 = create(:game, scenario: "001", player_two: create(:user))
      game1.winner = game1.player_one
      game1.save!

      game2 = create(:game, scenario: "001", player_two: create(:user))
      game2.winner = game2.player_two
      game2.save!

      get :index, params: { status: "p*", sort: "n", sort_dir: "asc" }

      expect(response.status).to be == 200
      expect(JSON.parse(response.body)["data"].length).to be == 2
      # expect(JSON.parse(response.body)["data"][0]["id"]).to be == "001"
      # expect(JSON.parse(response.body)["data"][0]["wins"]["one"]).to be == 2
      # expect(JSON.parse(response.body)["data"][0]["wins"]["two"]).to be == 2
      # expect(JSON.parse(response.body)["data"][1]["id"]).to be == "002"
      # expect(JSON.parse(response.body)["data"][1]["wins"]["one"]).to be == 1
      # expect(JSON.parse(response.body)["data"][1]["wins"]["two"]).to be == 1
    end

    # TODO: fix when there are actual scenarios
    it "gets correct rating data" do
      create(:rating, scenario: "001", rating: 1)
      create(:rating, scenario: "002", rating: 5)

      get :index, params: { status: "p*", sort: "n", sort_dir: "asc" }

      expect(response.status).to be == 200
      expect(JSON.parse(response.body)["data"].length).to be == 2
      # expect(JSON.parse(response.body)["data"][0]["id"]).to be == "001"
      # expect(JSON.parse(response.body)["data"][0]["rating"]["count"]).to be == 2
      # expect(JSON.parse(response.body)["data"][0]["rating"]["average"]).to be_within(0.01).of(2.5)
      # expect(JSON.parse(response.body)["data"][1]["id"]).to be == "002"
      # expect(JSON.parse(response.body)["data"][1]["rating"]["count"]).to be == 2
      # expect(JSON.parse(response.body)["data"][1]["rating"]["average"]).to be_within(0.01).of(4.5)
      # expect(JSON.parse(response.body)["data"][2]["id"]).to be == "003"
      # expect(JSON.parse(response.body)["data"][2]["rating"]["count"]).to be == 1
      # expect(JSON.parse(response.body)["data"][2]["rating"]["average"]).to be == 4
    end
  end

  describe "sorting" do
    it "gets data in correct order with default sorting" do
      get :index, params: { status: "p*", sort: "n", sort_dir: "asc" }

      expect(response.status).to be == 200
      data = JSON.parse(response.body)["data"]

      last = ""
      data.each do |d|
        next if d["id"] == "000"

        expect(d["id"]).to be > last
        last = d["id"]
      end
    end

    it "gets data in correct order with reverse sorting" do
      get :index, params: { status: "p*", sort: "n", sort_dir: "desc" }

      expect(response.status).to be == 200
      data = JSON.parse(response.body)["data"]

      last = "999"
      data.each do |d|
        expect(d["id"]).to be < last
        last = d["id"]
      end
    end

    # TODO: fix when there are actual scenarios
    it "gets data in correct order with date sorting" do
      get :index, params: { status: "p*", sort: "d", sort_dir: "asc" }

      expect(response.status).to be == 200
      # data = JSON.parse(response.body)["data"]

      # last = [1, 1, 1]
      # data.each do |d|
      #   scenario = Utility::Scenario.scenario_by_id(d["id"])
      #   expect(scenario[:metadata][:date] <=> last).to be >= 0
      #   last = scenario[:metadata][:date]
      # end
    end

    # TODO: fix when there are actual scenarios
    it "gets data in correct order with reverse date sorting" do
      get :index, params: { status: "p*", sort: "d", sort_dir: "desc" }

      expect(response.status).to be == 200
      # data = JSON.parse(response.body)["data"]

      # last = [9999, 1, 1]
      # data.each do |d|
      #   scenario = Utility::Scenario.scenario_by_id(d["id"])
      #   expect(scenario[:metadata][:date] <=> last).to be <= 0
      #   last = scenario[:metadata][:date]
      # end
    end

    it "gets data in correct order with map size sorting" do
      get :index, params: { status: "p*", sort: "m", sort_dir: "asc" }

      expect(response.status).to be == 200
      data = JSON.parse(response.body)["data"]

      last = 0
      data.each do |d|
        scenario = Utility::Scenario.scenario_by_id(d["id"])
        x, y = scenario[:metadata][:map_data][:layout]
        size = x + y
        expect(size <=> last).to be >= 0
        last = size
      end
    end

    it "gets data in correct order with reverse map size sorting" do
      get :index, params: { status: "p*", sort: "m", sort_dir: "desc" }

      expect(response.status).to be == 200
      data = JSON.parse(response.body)["data"]

      last = 99
      data.each do |d|
        scenario = Utility::Scenario.scenario_by_id(d["id"])
        x, y = scenario[:metadata][:map_data][:layout]
        size = x + y
        expect(last <=> size).to be >= 0
        last = size
      end
    end

    it "gets data in correct order with unit count sorting" do
      get :index, params: { status: "p*", sort: "u", sort_dir: "asc" }

      expect(response.status).to be == 200
      data = JSON.parse(response.body)["data"]

      last = 0
      data.each do |d|
        next if d["id"] == "000"

        scenario = Utility::Scenario.scenario_by_id(d["id"])
        units = scenario[:metadata][:player_one_units].map { |t| t[1] }.flatten(1) +
                scenario[:metadata][:player_two_units].map { |t| t[1] }.flatten(1)
        expect(units.count <=> last).to be >= 0
        last = units.count
      end
    end

    it "gets data in correct order with reverse unit count sorting" do
      get :index, params: { status: "p*", sort: "u", sort_dir: "desc" }

      expect(response.status).to be == 200
      data = JSON.parse(response.body)["data"]

      last = 999
      data.each do |d|
        scenario = Utility::Scenario.scenario_by_id(d["id"])
        units = scenario[:metadata][:player_one_units].map { |t| t[1] }.flatten(1) +
                scenario[:metadata][:player_two_units].map { |t| t[1] }.flatten(1)
        expect(units.count <=> last).to be <= 0
        last = units.count
      end
    end

    context "balance sorting" do
      before :each do
        game1 = create(:game, scenario: "005")
        game1.winner = game1.player_one
        game1.save!

        game2 = create(:game, scenario: "007", player_two: create(:user))
        game2.winner = game2.player_two
        game2.save!
      end

      it "gets data in correct order with default sorting" do
        get :index, params: { status: "p*", sort: "b", sort_dir: "asc" }

        expect(response.status).to be == 200
        data = JSON.parse(response.body)["data"]

        last = 0.0
        data.each do |d|
          one = d["wins"]["one"] + 1
          two = d["wins"]["two"] + 1
          pct = ((one.to_f / (one + two)) - 0.5).abs
          expect(pct).to be >= last
          last = pct
        end
      end

      it "gets data in correct order with reverse sorting" do
        get :index, params: { status: "p*", sort: "b", sort_dir: "desc" }

        expect(response.status).to be == 200
        data = JSON.parse(response.body)["data"]

        last = 0.5
        data.each do |d|
          one = d["wins"]["one"] + 1
          two = d["wins"]["two"] + 1
          pct = ((one.to_f / (one + two)) - 0.5).abs
          expect(pct).to be <= last
          last = pct
        end
      end
    end

    context "rating sorting" do
      before :each do
        create(:rating, scenario: "001", rating: 1)
        create(:rating, scenario: "002", rating: 5)
      end

      it "gets data in correct order with default sorting" do
        get :index, params: { status: "p*", sort: "r", sort_dir: "asc" }

        expect(response.status).to be == 200
        data = JSON.parse(response.body)["data"]

        expect(data[0]["id"]).to be == "0TT"

        last = 5
        data.each do |d|
          expect(d["rating"]["average"]).to be <= last
          last = d["rating"]["average"]
        end
      end

      # TODO: fix when there are actual scenarios
      it "gets data in correct order with reverse sorting" do
        get :index, params: { status: "p*", sort: "r", sort_dir: "desc" }

        expect(response.status).to be == 200
        data = JSON.parse(response.body)["data"]

        expect(data[0]["id"]).to be == "0TT"

        # last = 0
        # data.each do |d|
        #   expect(d["rating"]["average"]).to be >= last
        #   last = d["rating"]["average"]
        # end
      end
    end

    context "complexity sorting" do
      it "gets data in correct order with default sorting" do
        get :index, params: { status: "p*", sort: "c", sort_dir: "asc" }

        expect(response.status).to be == 200
        data = JSON.parse(response.body)["data"]

        expect(data[0]["id"]).to be == "0TT"

        last = 0
        data.each do |d|
          next if d["id"] == "000"

          expect(d["complexity"]).to be >= last
          last = d["complexity"]
        end
      end

      it "gets data in correct order with reverse sorting" do
        get :index, params: { status: "p*", sort: "c", sort_dir: "desc" }

        expect(response.status).to be == 200
        data = JSON.parse(response.body)["data"]

        expect(data[0]["id"]).to be == "0TT"

        last = 10
        data.each do |d|
          next if d["id"] == "000"

          expect(d["complexity"]).to be <= last
          last = d["complexity"]
        end
      end
    end
  end

  describe "test_units" do
    it "returns units" do
      get :test_units

      expect(response.status).to be == 200
      body = JSON.parse(response.body)
      expect(body["ussr_initiative"]["i"]).to be == "ussr"
      expect(body["turn_blue_red"]["v"]).to be == "blue"
      expect(body["turn_blue_red"]["v2"]).to be == "red"
    end
  end

  describe "random" do
    it "gets a random scenario" do
      get :random, params: { status: "p*" }

      expect(response.status).to be == 200
      expect(JSON.parse(response.body)["id"]).not_to be == "000"
    end
  end

  describe "filters" do
    it "gets spec scenario when filtering by string" do
      get :index, params: { string: scenario_name, status: "p*" }

      expect(response.status).to be == 200
      expect(JSON.parse(response.body)["data"].length).to be == 2
      expect(JSON.parse(response.body)["data"].first["id"]).to be == "0TT"
    end

    it "gets correct scenarios with status filter" do
      get :index, params: { status: "p" }

      expect(response.status).to be == 200
      scenarios = JSON.parse(response.body)["data"]
      scenarios.each do |s|
        next if s["id"] == "000"

        expect(s["status"]).to be == "p"
      end
    end

    it "status filter defaults to no prototype scenarios" do
      get :index

      expect(response.status).to be == 200
      scenarios = JSON.parse(response.body)["data"]
      scenarios.each do |s|
        expect(s["status"]).not_to be == "p"
      end
    end

    it "gets correct scenarios with size filter" do
      get :index, params: { status: "p*", size: "2x1" }

      expect(response.status).to be == 200
      scenarios = JSON.parse(response.body)["data"]
      expect(scenarios.length).to be > 0
    end

    it "gets correct scenarios with infantry filter" do
      get :index, params: { status: "p*", type: "inf" }

      expect(response.status).to be == 200
      scenarios = JSON.parse(response.body)["data"]
      expect(scenarios.length).to be > 0
    end

    it "gets correct scenarios with artillery filter" do
      get :index, params: { status: "p*", type: "art" }

      expect(response.status).to be == 200
      scenarios = JSON.parse(response.body)["data"]
      expect(scenarios.length).to be > 0
    end

    it "gets correct scenarios with tank filter" do
      get :index, params: { status: "p*", type: "tank" }

      expect(response.status).to be == 200
      scenarios = JSON.parse(response.body)["data"]
      expect(scenarios.length).to be > 0
    end

    it "gets correct scenarios with no_feat filter" do
      get :index, params: { status: "p*", type: "no_feat" }

      expect(response.status).to be == 200
      scenarios = JSON.parse(response.body)["data"]
      expect(scenarios.length).to be > 0
    end
  end

  describe "show" do
    it "gets correct scenario from get_scenario" do
      get :show, params: { id: "0TT" }

      expect(response.status).to be == 200
      expect(JSON.parse(response.body)["name"]).to be == scenario_name
    end

    it "gets versioned scenario" do
      get :show, params: { id: "000", version: "0.1" }

      expect(response.status).to be == 200
      json = JSON.parse(response.body)
      expect(json["name"]).to be == real_scenario_name
      expect(json["version"]).to be == "1.0"
    end

    it "gets cached scenario" do
      test_data = Utility::Scenario.scenario_by_id("000")
      test_data[:name] = "new name"
      test_data[:version] = "1.0"
      ScenarioVersion.create(
        scenario: "001", version: "0.01", data: test_data.to_json
      )

      get :show, params: { id: "001", version: "0.01" }

      expect(response.status).to be == 200
      json = JSON.parse(response.body)
      expect(json["name"]).to be == "new name"
      expect(json["version"]).to be == "1.0"
    end
  end

  describe "stats" do
    it "handles no data" do
      get :stats, params: { id: "0TT" }

      expect(response.status).to be == 200
      body = JSON.parse(response.body)
      expect(body["one"]).to be == 1
      expect(body["two"]).to be == 1
    end

    it "handles data" do
      game1 = create(:game, scenario: "001", player_two: create(:user))
      game1.winner = game1.player_one
      game1.save!

      game2 = create(:game, scenario: "001", player_two: create(:user))
      game2.winner = game2.player_two
      game2.save!

      get :stats, params: { id: "001" }

      expect(response.status).to be == 200
      body = JSON.parse(response.body)
      expect(body["one"]).to be == 2
      expect(body["two"]).to be == 2
    end
  end
end
