import React, { Dispatch, SetStateAction, useEffect, useRef, useState } from "react";
import { useLocation, useNavigate } from "react-router-dom";
import Header from "../components/Header";
import DesignerDataTab from "./DesignerDataTab";
import DesignerMapTab from "./DesignerMapTab";
import DesignerOrderOfBattleTab from "./DesignerOrderOfBattleTab";
import DesignerFileTab from "./DesignerFileTab";
import MapHex from "../components/game/map/MapHex";
import MapHexEdgeDetail from "../components/game/map/MapHexEdgeDetail";
import MapHexTopDetail from "../components/game/map/MapHexTopDetail";
import MapHexPatterns from "../components/game/map/MapHexPatterns";
import MapHexOverlay from "../components/game/map/MapHexOverlay";
import MapCounter from "../components/game/map/MapCounter";
import Scenario, { ScenarioData } from "../engine/Scenario";
import { HexData } from "../engine/Hex";
import {
  BorderType, BridgeType, Coordinate, Elevation, ExtendedDirection, MapDirection, NameAnchor, NameColor,
  NameSize, Player, RoadType, TerrainType, UrbanType
} from "../utilities/commonTypes";
import { MapData } from "../engine/Map";
import { hexPath, roundedRectangle } from "../utilities/graphics";
import MapHexLabel from "../components/game/map/MapHexLabel";
import { UnitData } from "../engine/Unit";
import DesignerUnitsTab from "./DesignerUnitsTab";

export function defaultScenario(): ScenarioData {
  const hexData: HexData[][] = [...Array(14)].map(() => [...Array(19)].map(() => { return { t: "Open" } }))
  return structuredClone({
    id: "000", name: "blank scenario", status: "p", version: "0.1",
    player_one: "ussr", player_two: "ger", metadata: {
      author: "nobody", date: [1900, 1, 1], location: "nowhere", turns: 5,
      first_action: 1, transport: [{ pool: 0, range: 12 }, { pool: 0, range: 12 }],
      player_one_formations: [], player_two_formations: [],
      description: ["no description yet"], map_data: {
        layout: [19, 14], base_terrain: "Grass", hexes: hexData, units: [],
      }
    }
  })
}

export function countDesignVP(map: MapData, player: Player): number {
  let rc = 0
  for (let y = 0; y < map.layout[1]; y++) {
    for (let x = 0; x < map.layout[0]; x++) {
      const hex = map.hexes[y][x]
      if (hex.vp && hex.vp[0] === player) {
        rc += hex.vp[1]
      }
    }
  }
  return rc
}

export function showHex(dir: ExtendedDirection, click: () => void): React.JSX.Element {
  return (
    <svg className="" width={32} height={32}
          viewBox="0 0 32 32" onClick={click}>
      <path d={ hexPath(new Coordinate(16, 16), 15, true) }
            style={{ fill: "#FFF", stroke: "#AAA", strokeWidth: 2 }}/>
      <g transform={`rotate(${(dir-1)*60} 16 16)`}>
        <path d="M 4 16 L 18 10 L 18 22 Z"
              style={{ strokeWidth: 0, fill: "#666" }} />
      </g>
    </svg>
  )
}

export function pushDesignStack(
  data: ScenarioData, setData: Dispatch<SetStateAction<DesignStack>>
): void {
  setData(s => {
    const oldData = s.data.slice(0, s.index + 1)
    if (oldData.length > 20) { oldData.shift() }
    return { data: [...oldData, data], index: oldData.length }
  })
}

export type DesignStack = {
  data: ScenarioData[],
  index: number,
}

export type MapSelectionType = {
  set: "terrain" | "elevation" | "road" | "secondary" | "bridge" | "railroad" | "border" |
    "urban" | "vp" | "label" | "grab",
  terrain: TerrainType,
  elevation: Elevation,
  road: RoadType,
  roadDirs: MapDirection[],
  secondRoad: RoadType,
  secondRoadDirs: MapDirection[],
  bridge: BridgeType,
  bridgeDirs: MapDirection[],
  railroadDirs: MapDirection[],
  border: BorderType,
  borderEdges: MapDirection[],
  urban: UrbanType | "None",
  urbanDirs: MapDirection[],
  vpValue: number,
  name: string,
  nameSize: NameSize,
  nameColor: NameColor,
  nameXOffset: number,
  nameYOffset: number,
  nameAnchor: NameAnchor,
  xSize: number,
  ySize: number,
}

export type UnitSelectionType = {
  turn: number,
  player: Player,
  data: UnitData,
  update: number,
  filter: boolean,
}

export default function DesignerMain() {
  const navigate = useNavigate();
  const location = useLocation();

  useEffect(() => {
    history.pushState(null, "", location.pathname)
    const handlePopState = () => { history.pushState(null, "", location.pathname) }
    window.addEventListener('popstate', handlePopState)
    return () => {
      window.removeEventListener("popstate", handlePopState)
    }
  }, [navigate, location])

  const [designStack, setDesignStack] = useState<DesignStack>({
    data: [defaultScenario()], index: 0
  })
  const [scenario, setScenario] = useState<Scenario>(new Scenario(defaultScenario()))
  const [hexCache, setHexCache] = useState<HexData[][]>([])

  const [mapSelection, setMapSelection] = useState<MapSelectionType>({
    set: "terrain", terrain: "Open", elevation: 0, road: "Primary", roadDirs: [],
    secondRoad: "Secondary", secondRoadDirs: [], bridge: "Bridge", bridgeDirs: [], railroadDirs: [],
    border: "River", borderEdges: [], urban: "Town", urbanDirs: [], vpValue: 1,
    name: "", nameSize: "Large", nameColor: "Black", nameXOffset: 0, nameYOffset: 0,
    nameAnchor: "middle", xSize: 19, ySize: 14,
  })
  const [unitSelection, setUnitSelection] = useState<UnitSelectionType>({
    turn: 0, player: 1, update: 1, filter: false, data: {
      id: "sample", n: "infantry", i: "Infantry", s: "Battalion", f: "ussr", x: "",
      q: 5, fp: 5, mv: 4,
    },
  })
  const [selectionHex, setSelectionHex] = useState<{ loc: Coordinate, n: number }>({
    loc: new Coordinate(0, 0), n: -1
  })

  const [tab, setTab] = useState<number>(1)

  const [hexDisplay, setHexDisplay] = useState<React.JSX.Element[]>([])
  const [hexDisplayEdgeDetail, setHexDisplayEdgeDetail] = useState<React.JSX.Element[]>([])
  const [hexDisplayTopDetail, setHexDisplayTopDetail] = useState<React.JSX.Element[]>([])
  const [hexDisplayLabel, setHexDisplayLabel] = useState<React.JSX.Element[]>([])
  const [unitDisplay, setUnitDisplay] = useState<React.JSX.Element[]>([])
  const [overlayDisplay, setOverlayDisplay] = useState<React.JSX.Element[]>([])

  const [scale, setScale] = useState<number>(0.5875)
  const [width, setWidth] = useState<number>(1)
  const [height, setHeight] = useState<number>(1)

  const svgRef = useRef<HTMLElement | SVGSVGElement>(null)

  const selectHex = (loc: Coordinate) => {
    setSelectionHex(s => {
      return { loc, n: s.n + 1}
    })
  }

  const resetCache = () => {
    setHexCache([])
  }

  const resizeMap = (loc: Coordinate) => {
    const data = designStack.data[designStack.index]
    const metadata = data.metadata
    const oldData = metadata.map_data
    const cache: HexData[][] = []
    const my = Math.max(loc.y, oldData.layout[1], hexCache.length)
    for (let y = 0; y < my; y++) {
      cache.push([])
      const hcl = hexCache.length > y ? hexCache[y].length : 0
      const mx = Math.max(loc.x, oldData.layout[0], hcl)
      for (let x = 0; x < mx; x++) {
        if (x < oldData.layout[0] && y < oldData.layout[1]) {
          cache[y][x] = oldData.hexes[y][x]
        } else if (y < hexCache.length && x < hexCache[y].length) {
          cache[y][x] = hexCache[y][x]
        } else {
          cache[y][x] = { t: "Open" }
        }
      }
    }
    const hexData: HexData[][] = []
    for (let y = 0; y < loc.y; y++) {
      hexData.push([])
      for (let x = 0; x < loc.x; x++) { hexData[y].push(cache[y][x]) }
    }
    setHexCache(cache)
    pushDesignStack(
      {
        ...data, metadata: { ...metadata, map_data:  {
          ...metadata.map_data, layout: [loc.x, loc.y], hexes: hexData,
        }}
      }, setDesignStack
    )
  }

  const shiftMap = (dir: string) => {
    const data = designStack.data[designStack.index]
    const metadata = data.metadata
    const hexes = data.metadata.map_data.hexes
    const hexData: HexData[][] = []
    for (let y = 0; y < metadata.map_data.layout[1]; y++) {
      hexData.push([])
      for (let x = 0; x < metadata.map_data.layout[0]; x++) {
        hexData[y].push(hexes[y][x])
      }
    }
    if (dir === "up") {
      hexData.pop()
      hexData.pop()
      hexData.unshift([...Array(19)].map(() => { return { t: "Open" } }))
      hexData.unshift([...Array(19)].map(() => { return { t: "Open" } }))
    } else if (dir === "down") {
      hexData.shift()
      hexData.shift()
      hexData.push([...Array(19)].map(() => { return { t: "Open" } }))
      hexData.push([...Array(19)].map(() => { return { t: "Open" } }))
    } else if (dir === "left") {
      hexData.forEach(row => {
        row.shift()
        row.push({ t: "Open" })
      })
    } else if (dir === "right") {
      hexData.forEach(row => {
        row.pop()
        row.unshift({ t: "Open" })
      })
    }
    setHexCache([])
    pushDesignStack(
      {
        ...data, metadata: { ...metadata, map_data:  {
          ...metadata.map_data, hexes: hexData,
        }}
      }, setDesignStack
    )
  }

  useEffect(() => {
    const data = designStack.data[designStack.index]
    const metadata = data.metadata
    if (selectionHex.n < 0) { return }
    if (tab === 2) {
      const hexes = structuredClone(metadata.map_data.hexes)
      const hex = hexes[selectionHex.loc.y][selectionHex.loc.x]
      if (mapSelection.set === "terrain") {
        delete hex.u
        hex.t = mapSelection.terrain
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "elevation") {
        if ((hex.h ?? 0) !== mapSelection.elevation) {
          if (mapSelection.elevation !== 0) {
            hex.h = mapSelection.elevation
          } else {
            delete hex.h
          }
        }
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "road") {
        if (mapSelection.roadDirs.length > 0) {
          hex.r = { t: mapSelection.road, d: [...mapSelection.roadDirs] }
        } else {
          delete hex.r
        }
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "secondary") {
        if (mapSelection.secondRoadDirs.length > 0) {
          hex.sr = { t: mapSelection.secondRoad, d: [...mapSelection.secondRoadDirs] }
        } else {
          delete hex.sr
        }
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "bridge") {
        if (mapSelection.bridgeDirs.length > 0) {
          if (hex.br) {
            hex.br = hex.br.filter(br => !mapSelection.bridgeDirs.includes(br.d))
          } else {
            hex.br = []
          }
          for (const d of mapSelection.bridgeDirs) {
            hex.br.push({ t: mapSelection.bridge, d })
          }
        } else {
          delete hex.br
        }
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "railroad") {
        if (mapSelection.railroadDirs.length > 0) {
          hex.rr = { d: [...mapSelection.railroadDirs] }
        } else {
          delete hex.rr
        }
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "border") {
        if (mapSelection.borderEdges.length > 0) {
          hex.b = { t: mapSelection.border, e: [...mapSelection.borderEdges] }
        } else {
          delete hex.b
        }
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "urban") {
        if (mapSelection.urban !== "None") {
          hex.t = "Open"
          hex.u = { t: mapSelection.urban, e: [...mapSelection.urbanDirs] }
        } else {
          delete hex.u
        }
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "vp") {
        if (!hex.vp) {
          hex.vp = [1, mapSelection.vpValue]
        } else if (hex.vp && hex.vp[0] === 1) {
          hex.vp = [2, mapSelection.vpValue]
        } else {
          delete hex.vp
        }
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "label") {
        if (mapSelection.name === "") {
          delete hex.n
        } else {
          hex.n = {
            t: mapSelection.name, s: mapSelection.nameSize, c: mapSelection.nameColor,
            x: mapSelection.nameXOffset / 20, y: mapSelection.nameYOffset / 20,
            a: mapSelection.nameAnchor,
          }
        }
        pushDesignStack(
          { ...data, metadata: { ...metadata, map_data: { ...metadata.map_data, hexes }}},
          setDesignStack
        )
      } else if (mapSelection.set === "grab") {
        mapSelection.terrain = hex.t
        mapSelection.elevation = hex.h ?? 0
        mapSelection.road = hex.r?.t ?? "Primary"
        mapSelection.roadDirs = hex.r?.d ?? []
        mapSelection.secondRoad = hex.sr?.t ?? "Secondary"
        mapSelection.secondRoadDirs = hex.sr?.d ?? []
        if (hex.br) {
          mapSelection.bridge = hex.br[0].t
          mapSelection.bridgeDirs = [hex.br[0].d]
        }
        mapSelection.railroadDirs = hex.rr?.d ?? []
        mapSelection.border = hex.b?.t ?? "River"
        mapSelection.borderEdges = hex.b?.e ?? []
        mapSelection.urban = hex.u?.t ?? "Town"
        mapSelection.urbanDirs = hex.u?.e ?? []
        if (hex.vp) { mapSelection.vpValue = hex.vp[1] }
        mapSelection.name = hex.n?.t ?? ""
        mapSelection.nameSize = hex.n?.s ?? "Large"
        mapSelection.nameColor = hex.n?.c ?? "Black"
        mapSelection.nameXOffset = Math.round((hex.n?.x ?? 0) * 20)
        mapSelection.nameYOffset = Math.round((hex.n?.y ?? 0) * 20)
        mapSelection.nameAnchor = hex.n?.a ?? "middle"
        setScenario(new Scenario(data))
      }
    } else if (tab === 4) {
      const data = designStack.data[designStack.index]
      const units = structuredClone(metadata.map_data.units)
      const x = selectionHex.loc.x
      const y = selectionHex.loc.y
      const len = scenario.map.countersAt(new Coordinate(x, y)).length
      units.push({
        x, y, turn: unitSelection.turn,
        unit: { ...unitSelection.data, id: `unit-${x}-${y}-${len}` },
      })
      const newUnits = units.sort((a, b) => {
        const faction = a.unit.f.localeCompare(b.unit.f)
        if (faction) { return faction }
        const form = a.unit.x.localeCompare(b.unit.x)
        if (form) { return form }
        const name = a.unit.n.localeCompare(b.unit.n)
        if (name) { return name }
        const y = a.y - b.y
        if (y) { return y }
        return a.x - b.x
      })
      pushDesignStack({
        ...data, metadata: { ...metadata, map_data: {
          ...metadata.map_data, units: newUnits,
        }}
      }, setDesignStack)
    }
  }, [selectionHex])

  useEffect(() => {
    const data = designStack.data[designStack.index]
    const s = new Scenario(data)
    setScenario(s)
    setMapSelection(s => {
      const layout = data.metadata.map_data.layout
      return { ...s, mapSize: `${layout[0]}x${layout[1]}` }
    })
    setWidth(s.map.previewXSize)
    setHeight(s.map.ySize)
  }, [designStack.index, designStack.data[0]])

  useEffect(() => {
    const formation = unitSelection.player === 1 ? scenario.playerOneFormations :
      scenario.playerTwoFormations
    if (formation.length > 0 && formation[0].children.length > 0 &&
        formation[0].children[0].children.length > 0) {
      setUnitSelection(s => {
        if (s.data.x !== "") { return s }
        const name = formation[0].children[0].children[0].name
        return { ...s, update: s.update + 1, data: { ...s.data, x: name } }
      })
    }
  }, [scenario])

  useEffect(() => {
    if (!scenario) { return }
    const hexLoader: React.JSX.Element[] = []
    const edgeDetailLoader: React.JSX.Element[] = []
    const topDetailLoader: React.JSX.Element[] = []
    const labelLoader: React.JSX.Element[] = []
    const overlayLoader: React.JSX.Element[] = []
    const map = scenario.map
    if (map.showCoords) { map.toggleShowCoords() }
    console.log("validating roads")
    map.hexes.forEach((row, y) => {
      row.forEach((hex, x) => {
        if (hex.secondRoad && !hex.road) {
          console.log(`seconary road without road in ${x},${y}`)
        }
        const dirs = hex.secondRoadDirs.filter(s => hex.roadDirs.includes(s))
        if (dirs.length > 0) {
          console.log(`primary/secondary road overlap in ${x},${y}: ${dirs[0]}`)
        }
        if (hex.road && hex.secondRoad === hex.road) {
          console.log(`primary/secondary road same type in ${x},${y}`)
        }
        hexLoader.push(<MapHex key={`${x}-${y}`} hex={hex} />)
        edgeDetailLoader.push(<MapHexEdgeDetail key={`${x}-${y}-e`} hex={hex} />)
        topDetailLoader.push(<MapHexTopDetail key={`${x}-${y}-t`} hex={hex} />)
        labelLoader.push(<MapHexLabel key={`${x}-${y}-l`} hex={hex} scale={scale}
                                                  maxX={width / scale} maxY={height / scale}
                                                  selectCallback={() => {}} showTerrain={false}
                                                  terrainCallback={() => {}}
                                                  svgRef={svgRef as React.MutableRefObject<HTMLElement>} />)
        overlayLoader.push(<MapHexOverlay key={`${x}-${y}-o`} hex={hex} selectCallback={selectHex}
                                          hexOpen={true} />)
      })
    })
    setHexDisplay(hexLoader)
    setHexDisplayEdgeDetail(edgeDetailLoader)
    setHexDisplayTopDetail(topDetailLoader)
    setHexDisplayLabel(labelLoader)
    setUnitDisplay(map.counters.map((counter, i) => {
      return <MapCounter key={i} counter={counter} ovCallback={() => {}} large={false} />
    }))
    setOverlayDisplay(overlayLoader)
  }, [scenario, scale])

  const mapDisplay = () => {
    if (!scenario) { return <></> }
    return (
      <svg ref={svgRef as React.LegacyRef<SVGSVGElement>}
           className="map-svg ml05em mr05em" width={width * scale} height={height * scale}
           viewBox={`0 0 ${width} ${height}`}>
        <path d={roundedRectangle(0, 0, width, height, 10)}
              style={{fill: "#BBB"}} />
        <MapHexPatterns map={scenario.map} />
        {hexDisplay}
        {hexDisplayEdgeDetail}
        {hexDisplayTopDetail}
        {hexDisplayLabel}
        {unitDisplay}
        {overlayDisplay}
      </svg>
    )
  }

  return (
    <div className="main-page">
      <Header />
      <div className="flex">
        <div className="design-button ml05em mt05em" onClick={() => {
               if (designStack.index > 0) {
                 setDesignStack(s => { return { data: s.data, index: s.index - 1 } } )
               }
             }} style={{ padding: "0.15em 0.5em 0.25em" }}>
          undo ({designStack.index})
        </div>
        <div className="design-button ml05em mt05em" onClick={() => {
               if (designStack.index < designStack.data.length - 1) {
                 setDesignStack(s => { return { data: s.data, index: s.index + 1 } } )
               }
             }} style={{ padding: "0.15em 0.5em 0.25em" }}>
          redo ({designStack.data.length - designStack.index - 1})
        </div>
        <div className="flex ml05em mt05em mr05em flex-fill">
          <div className="secondary-color monospace ml05em mr05em">
            {scenario.code}:
          </div>
          <div className="primary-color nowrap">
            {scenario.name}
          </div>
          <div className="flex-fill"></div>
        </div>
        <div className="design-button mr05em mt05em" onClick={() => {
               setScale(s => Math.min(s*1.305, 1))
             }} style={{ padding: "0.15em 0.5em 0.25em" }}>
          map +
        </div>
        <div className="design-button mr05em mt05em" onClick={() => {
               setScale(s => Math.max(s/1.305, 0.264))
             }} style={{ padding: "0.15em 0.5em 0.25em" }}>
          map -
        </div>
      </div>
      <div className="flex ml05em mt05em">
        <div>
          <div className="main-page-list-tabs">
            <div onClick={() => setTab(1)} className={
                   `bold main-page-list-tab ` +
                   `main-page-list-tab-${tab === 1 ? "" : "un" }selected`
                 }>
              Data
            </div>
            <div onClick={() => setTab(2)} className={
                   `bold main-page-list-tab ` +
                   `main-page-list-tab-${tab === 2 ? "" : "un" }selected`
                 }>
              Map
            </div>
            <div onClick={() => setTab(3)} className={
                   `bold main-page-list-tab ` +
                   `main-page-list-tab-${tab === 3 ? "" : "un" }selected`
                 }>
              OOB
            </div>
            <div onClick={() => setTab(4)} className={
                   `bold main-page-list-tab ` +
                   `main-page-list-tab-${tab === 4 ? "" : "un" }selected`
                 }>
              Units
            </div>
            <div onClick={() => setTab(5)} className={
                   `bold main-page-list-tab ` +
                   `main-page-list-tab-${tab === 5 ? "" : "un" }selected`
                 }>
              File
            </div>
          </div>
          <div className="designer-section" style={{ minHeight: window.innerHeight - 182 }}>
            { tab === 1 ? <DesignerDataTab designStack={designStack} setDesignStack={setDesignStack} /> : "" }
            { tab === 2 ? <DesignerMapTab designStack={designStack} resizeMapCallback={resizeMap}
                                          shiftMapCallback={shiftMap} mapSelection={mapSelection}
                                          setMapSelection={setMapSelection} /> : ""}
            { tab === 3 ? <DesignerOrderOfBattleTab designStack={designStack}
                                                    setDesignStack={setDesignStack} /> : ""}
            { tab === 4 ? <DesignerUnitsTab unitSelection={unitSelection} setUnitSelection={setUnitSelection}
                                            designStack={designStack} setDesignStack={setDesignStack}
                                            scenario={scenario} /> : ""}
            { tab === 5 ? <DesignerFileTab resetCacheCallback={resetCache} designStack={designStack}
                                           setDesignStack={setDesignStack}
                                           setScale={setScale} setTab={setTab}/> : "" }
          </div>
        </div>
        <div className="flex-vertical">
          { mapDisplay() }
        </div>
      </div>
    </div>
  )
}
