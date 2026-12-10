import React, { Dispatch, SetStateAction } from "react";
import { countDesignVP, DesignStack, MapSelectionType, showHex } from "./DesignerMain";
import {
  BorderType, BridgeType, Coordinate, Elevation, MapDirection, NameAnchor, NameColor, NameSize,
  RoadType, TerrainType, UrbanType,
} from "../utilities/commonTypes";
import { codeToName } from "../utilities/utilities";
import { CaretDownFill, CaretLeftFill, CaretRightFill, CaretUpFill } from "react-bootstrap-icons";

interface DesignerMapTabProps {
  designStack: DesignStack,
  resizeMapCallback: (loc: Coordinate) => void,
  shiftMapCallback: (dir: string) => void,
  mapSelection: MapSelectionType,
  setMapSelection: Dispatch<SetStateAction<MapSelectionType>>,
}

export default function DesignerMapTab({
  designStack, resizeMapCallback, shiftMapCallback, mapSelection: selectionType, setMapSelection: setSelectionType
}: DesignerMapTabProps) {
  const data = designStack.data[designStack.index]
  const metadata = data.metadata

  return (
    <form>
      <div className="flex mb05em">
        <div style={{width: "200px"}}>
          <label className="design-label">map size</label>
          <select name="size" value={`${selectionType.xSize}x${selectionType.ySize}`}
                  className="form-input"
                  onChange={({ target }) => {
                    const x = Number(target.value.substring(0, 2))
                    const y = Number(target.value.substring(3))
                    setSelectionType(s => { return {...s, xSize: x, ySize: y} })
                    resizeMapCallback(new Coordinate(x, y))
                  }} >
            <option key={"p2x1"} value={"19x14"}>19x14 (2x1 pages)</option>
            <option key={"p2x2"} value={"19x29"}>19x29 (2x2 pages)</option>
            <option key={"p2x3"} value={"19x44"}>19x44 (2x3 pages)</option>
            <option key={"p2x4"} value={"19x58"}>19x58 (2x4 pages)</option>
            <option key={"p2x5"} value={"19x73"}>19x73 (2x5 pages)</option>
            <option key={"p2x6"} value={"19x88"}>19x88 (2x6 pages)</option>
            <option key={"p3x1"} value={"28x14"}>28x14 (3x1 pages)</option>
            <option key={"p3x2"} value={"28x29"}>28x29 (3x2 pages)</option>
            <option key={"p3x3"} value={"28x44"}>28x44 (3x3 pages)</option>
            <option key={"p3x4"} value={"28x58"}>28x58 (3x4 pages)</option>
            <option key={"p3x5"} value={"28x73"}>28x73 (3x5 pages)</option>
            <option key={"p3x6"} value={"28x88"}>28x88 (3x6 pages)</option>
            <option key={"p4x1"} value={"38x14"}>38x14 (4x1 pages)</option>
            <option key={"p4x2"} value={"38x29"}>38x29 (4x2 pages)</option>
            <option key={"p4x3"} value={"38x44"}>38x44 (4x3 pages)</option>
            <option key={"p4x4"} value={"38x58"}>38x58 (4x4 pages)</option>
            <option key={"p4x5"} value={"38x73"}>38x73 (4x5 pages)</option>
            <option key={"p4x6"} value={"38x88"}>38x88 (4x6 pages)</option>
            <option key={"p5x1"} value={"48x14"}>48x14 (5x1 pages)</option>
            <option key={"p5x2"} value={"48x29"}>48x29 (5x2 pages)</option>
            <option key={"p5x3"} value={"48x44"}>48x44 (5x3 pages)</option>
            <option key={"p5x4"} value={"48x58"}>48x58 (5x4 pages)</option>
            <option key={"p5x5"} value={"48x73"}>48x73 (5x5 pages)</option>
            <option key={"p5x6"} value={"48x88"}>48x88 (5x6 pages)</option>
            <option key={"p6x1"} value={"58x14"}>58x14 (6x1 pages)</option>
            <option key={"p6x2"} value={"58x29"}>58x29 (6x2 pages)</option>
            <option key={"p6x3"} value={"58x44"}>58x44 (6x3 pages)</option>
            <option key={"p6x4"} value={"58x58"}>58x58 (6x4 pages)</option>
            <option key={"p6x5"} value={"58x73"}>58x73 (6x5 pages)</option>
            <option key={"p6x6"} value={"58x88"}>58x88 (6x6 pages)</option>
            <option key={"p7x1"} value={"68x14"}>68x14 (7x1 pages)</option>
            <option key={"p7x2"} value={"68x29"}>68x29 (7x2 pages)</option>
            <option key={"p7x3"} value={"68x44"}>68x44 (7x3 pages)</option>
            <option key={"p7x4"} value={"68x58"}>68x58 (7x4 pages)</option>
            <option key={"p7x5"} value={"68x73"}>68x73 (7x5 pages)</option>
            <option key={"p7x6"} value={"68x88"}>68x88 (7x6 pages)</option>
            <option key={"p8x1"} value={"78x14"}>78x14 (8x1 pages)</option>
            <option key={"p8x2"} value={"78x29"}>78x29 (8x2 pages)</option>
            <option key={"p8x3"} value={"78x44"}>78x44 (8x3 pages)</option>
            <option key={"p8x4"} value={"78x58"}>78x58 (8x4 pages)</option>
            <option key={"p8x5"} value={"78x73"}>78x73 (8x5 pages)</option>
            <option key={"p8x6"} value={"78x88"}>78x88 (8x6 pages)</option>
            <option key={"p9x1"} value={"87x14"}>87x14 (9x1 pages)</option>
            <option key={"p9x2"} value={"87x29"}>87x29 (9x2 pages)</option>
            <option key={"p9x3"} value={"87x44"}>87x44 (9x3 pages)</option>
            <option key={"p9x4"} value={"87x58"}>87x58 (9x4 pages)</option>
            <option key={"p9x5"} value={"87x73"}>87x73 (9x5 pages)</option>
            <option key={"p9x6"} value={"87x88"}>87x88 (9x6 pages)</option>
          </select>
        </div>
      </div>
      <div className="flex mb1em">
        <div className="mr1em mt025em">shift map:</div>
        <div className="unselectable control-medium">
          <CaretLeftFill onClick={() => shiftMapCallback("left") }/>
        </div>
        <div className="unselectable control-medium">
          <CaretUpFill onClick={() => shiftMapCallback("up") }/>
        </div>
        <div className="unselectable control-medium">
          <CaretDownFill onClick={() => shiftMapCallback("down") }/>
        </div>
        <div className="unselectable control-medium">
          <CaretRightFill onClick={() => shiftMapCallback("right") }/>
        </div>
      </div>
      <div className={`designer-radio-all${ selectionType.set === "vp" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="vp"
               checked={ selectionType.set === "vp" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "vp" }}
               )} />
        <label className="design-label flex-fill">vps</label>
        <div className="unselectable control-medium">
          <CaretLeftFill onClick={
            () => setSelectionType(s => { return { ...s, vpValue: s.vpValue > 1 ? s.vpValue - 1 : 1 }})
          }/>
        </div>
        <div className="unselectable control-medium">
          { selectionType.vpValue }
        </div>
        <div className="mr1em unselectable control-medium">
          <CaretRightFill onClick={
            () => setSelectionType(s => { return { ...s, vpValue: s.vpValue + 1 }})
          }/>
        </div>
        <div className="mr1em">
          { codeToName(data.player_one) }: { countDesignVP(metadata.map_data, 1) }
        </div>
        <div>
          { codeToName(data.player_two) }: { countDesignVP(metadata.map_data, 2) }
        </div>
      </div>
      <div className={`designer-radio${ selectionType.set === "terrain" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="terrain"
               checked={ selectionType.set === "terrain" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "terrain" }}
               )} />
        <label className="design-label flex-fill">terrain:</label>
      </div>
      <div className={`designer-details${ selectionType.set === "terrain" ? " designer-selected" : ""}`} >
        <div style={{width: "150px"}}>
          <label className="design-label">type</label>
          <select name="terrain" value={selectionType.terrain} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, terrain: target.value as TerrainType }
                    })
                  }} >
            <option key={"o"} value={"Open"}>open</option>
            <option key={"lw"} value={"Light Woods"}>light woods</option>
            <option key={"f"} value={"Forest"}>forest</option>
            <option key={"df"} value={"Dense Forest"}>dense forest</option>
            <option key={"m"} value={"Marsh"}>marsh</option>
            <option key={"s"} value={"Sand"}>sand</option>
            <option key={"j"} value={"Jungle"}>jungle</option>
            <option key={"b"} value={"Bocage"}>bocage</option>
            <option key={"r"} value={"Rough"}>rough</option>
            <option key={"t"} value={"Tundra"}>tundra</option>
            <option key={"g"} value={"Glacier"}>glacier</option>
            <option key={"p"} value={"Polder"}>polder</option>
            <option key={"w"} value={"Ocean"}>ocean</option>
            <option key={"l"} value={"Lake"}>lake</option>
            <option key={"om"} value={"Offmap"}>offmap</option>
            <option key={"om1"} value={"Offmap 1"}>offmap 1</option>
            <option key={"om2"} value={"Offmap 2"}>offmap 2</option>
          </select>
        </div>
      </div>
      <div className={`designer-radio${ selectionType.set === "elevation" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="elevation"
               checked={ selectionType.set === "elevation" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "elevation" }}
               )} />
        <label className="design-label flex-fill">elevation:</label>
      </div>
      <div className={`designer-details${ selectionType.set === "elevation" ? " designer-selected" : ""}`} >
        <div style={{width: "120px"}}>
          <label className="design-label">height</label>
          <select name="tdir" value={selectionType.elevation} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, elevation: Number(target.value) as Elevation }
                    })
                  }} >
            {
              [0, 1, 2, 3, 4, 5].map(n => {
                return <option key={`e${n+1}`} value={n}>height {n}</option>
              })
            }
          </select>
        </div>
      </div>
      <div className={`designer-radio${ selectionType.set === "border" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="border"
               checked={ selectionType.set === "border" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "border" }}
               )} />
        <label className="design-label flex-fill">borders:</label>
      </div>
      <div className={`designer-details${ selectionType.set === "border" ? " designer-selected" : ""}`} >
        <div style={{width: "150px"}}>
          <label className="design-label">type</label>
          <select name="border" value={selectionType.border} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, border: target.value as BorderType }
                    })
                  }} >
            <option key={"r"} value={"River"}>river</option>
            <option key={"mr"} value={"Major River"}>major river</option>
            <option key={"s"} value={"Shore"}>shore</option>
            <option key={"st"} value={"Steep"}>steep</option>
            <option key={"e"} value={"Escarpment"}>escarpment</option>
            <option key={"i"} value={"Impassible"}>impassible</option>
          </select>
        </div>
        {
          [1, 2, 3, 4, 5, 6].map(n => {
            return (
              <div key={`d${n}`} className="ml1em" style={{width: "20px"}}>
                <label className="design-label">{n}</label>
                <input type="checkbox" className="mr1em"
                       name={`b${n}`}
                       checked={selectionType.borderEdges.includes(n as MapDirection)}
                       onChange={() => setSelectionType(s => {
                         let edges = s.borderEdges
                         if (edges.includes(n as MapDirection)) {
                           edges = edges.filter(i => i !== n)
                         } else {
                           edges.push(n as MapDirection)
                           edges.sort()
                         }
                         return { ...s, borderEdges: edges }
                       })} />
              </div>
            )
          })
        }
      </div>
      <div className={`designer-radio${ selectionType.set === "road" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="road"
               checked={ selectionType.set === "road" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "road" }}
               )} />
        <label className="design-label flex-fill">roads:</label>
      </div>
      <div className={`designer-details${ selectionType.set === "road" ? " designer-selected" : ""}`} >
        <div style={{width: "150px"}}>
          <label className="design-label">type</label>
          <select name="road" value={selectionType.road} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, road: target.value as RoadType }
                    })
                  }} >
            <option key={"r1"} value={"Primary"}>primary</option>
            <option key={"r2"} value={"Secondary"}>secondary</option>
            <option key={"r3"} value={"Tertiary"}>tertiary</option>
            <option key={"t"} value={"Track"}>track</option>
          </select>
        </div>
        {
          [1, 2, 3, 4, 5, 6].map(n => {
            return (
              <div key={`d${n}`} className="ml1em" style={{width: "20px"}}>
                <label className="design-label">{n}</label>
                <input type="checkbox" className="mr1em"
                       name={`r${n}`}
                       checked={selectionType.roadDirs.includes(n as MapDirection)}
                       onChange={() => setSelectionType(s => {
                         let edges = s.roadDirs
                         if (edges.includes(n as MapDirection)) {
                           edges = edges.filter(i => i !== n)
                         } else {
                           edges.push(n as MapDirection)
                           edges.sort()
                         }
                         return { ...s, roadDirs: edges }
                       })} />
              </div>
            )
          })
        }
      </div>
      <div className={`designer-radio${ selectionType.set === "secondary" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="secondary"
               checked={ selectionType.set === "secondary" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "secondary" }}
               )} />
        <label className="design-label flex-fill">secondary roads:</label>
      </div>
      <div className={`designer-details${ selectionType.set === "secondary" ? " designer-selected" : ""}`} >
        <div style={{width: "150px"}}>
          <label className="design-label">type</label>
          <select name="secondary" value={selectionType.secondRoad} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, secondRoad: target.value as RoadType }
                    })
                  }} >
            <option key={"r1"} value={"Primary"}>primary</option>
            <option key={"r2"} value={"Secondary"}>secondary</option>
            <option key={"r3"} value={"Tertiary"}>tertiary</option>
            <option key={"t"} value={"Track"}>track</option>
          </select>
        </div>
        {
          [1, 2, 3, 4, 5, 6].map(n => {
            return (
              <div key={`d${n}`} className="ml1em" style={{width: "20px"}}>
                <label className="design-label">{n}</label>
                <input type="checkbox" className="mr1em"
                       name={`r${n}`}
                       checked={selectionType.secondRoadDirs.includes(n as MapDirection)}
                       onChange={() => setSelectionType(s => {
                         let edges = s.secondRoadDirs
                         if (edges.includes(n as MapDirection)) {
                           edges = edges.filter(i => i !== n)
                         } else {
                           edges.push(n as MapDirection)
                           edges.sort()
                         }
                         return { ...s, secondRoadDirs: edges }
                       })} />
              </div>
            )
          })
        }
      </div>
      <div className={`designer-radio${ selectionType.set === "bridge" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="bridge"
               checked={ selectionType.set === "bridge" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "bridge" }}
               )} />
        <label className="design-label flex-fill">bridges:</label>
      </div>
      <div className={`designer-details${ selectionType.set === "bridge" ? " designer-selected" : ""}`} >
        <div style={{width: "150px"}}>
          <label className="design-label">type</label>
          <select name="secondary" value={selectionType.bridge} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, bridge: target.value as BridgeType }
                    })
                  }} >
            <option key={"b"} value={"Bridge"}>bridge</option>
            <option key={"bb"} value={"Blown"}>blown</option>
            <option key={"p"} value={"Pontoon"}>pontoon</option>
            <option key={"r1"} value={"Repair 1"}>repair 1</option>
            <option key={"r2"} value={"Repair 2"}>repair 2</option>
            <option key={"r3"} value={"Repair 3"}>repair 3</option>
            <option key={"b1"} value={"Build 1"}>build 1</option>
            <option key={"b2"} value={"Build 2"}>build 2</option>
            <option key={"b3"} value={"Build 3"}>build 3</option>
          </select>
        </div>
        {
          [1, 2, 3, 4, 5, 6].map(n => {
            return (
              <div key={`d${n}`} className="ml1em" style={{width: "20px"}}>
                <label className="design-label">{n}</label>
                <input type="checkbox" className="mr1em"
                       name={`r${n}`}
                       checked={selectionType.bridgeDirs.includes(n as MapDirection)}
                       onChange={() => setSelectionType(s => {
                         let edges = s.bridgeDirs
                         if (edges.includes(n as MapDirection)) {
                           edges = edges.filter(i => i !== n)
                         } else {
                           edges.push(n as MapDirection)
                           edges.sort()
                         }
                         return { ...s, bridgeDirs: edges }
                       })} />
              </div>
            )
          })
        }
      </div>
      <div className={`designer-radio${ selectionType.set === "railroad" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="railroad"
               checked={ selectionType.set === "railroad" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "railroad" }}
               )} />
        <label className="design-label flex-fill">railroads:</label>
      </div>
      <div className={`designer-details${ selectionType.set === "railroad" ? " designer-selected" : ""}`} >
        {
          [1, 2, 3, 4, 5, 6].map(n => {
            return (
              <div key={`d${n}`} className="ml1em" style={{width: "20px"}}>
                <label className="design-label">{n}</label>
                <input type="checkbox" className="mr1em"
                       name={`r${n}`}
                       checked={selectionType.railroadDirs.includes(n as MapDirection)}
                       onChange={() => setSelectionType(s => {
                         let edges = s.railroadDirs
                         if (edges.includes(n as MapDirection)) {
                           edges = edges.filter(i => i !== n)
                         } else {
                           edges.push(n as MapDirection)
                           edges.sort()
                         }
                         return { ...s, railroadDirs: edges }
                       })} />
              </div>
            )
          })
        }
      </div>
      <div className={`designer-radio${ selectionType.set === "urban" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="urban"
               checked={ selectionType.set === "urban" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "urban" }}
               )} />
        <label className="design-label flex-fill">cities and towns:</label>
      </div>
      <div className={`designer-details${ selectionType.set === "urban" ? " designer-selected" : ""}`} >
        <div style={{width: "150px"}}>
          <label className="design-label">type</label>
          <select name="urban" value={selectionType.urban} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, urban: target.value as UrbanType }
                    })
                  }} >
            <option key={"t"} value={"Town"}>town</option>
            <option key={"c"} value={"City"}>city</option>
            <option key={"mc"} value={"Major City"}>major city</option>
            <option key={"af"} value={"Airfield"}>airfield</option>
            <option key={"ap"} value={"Airport"}>airport</option>
            <option key={"n"} value={"None"}>none</option>
          </select>
        </div>
        {
          [1, 2, 3, 4, 5, 6].map(n => {
            return (
              <div key={`d${n}`} className="ml1em" style={{width: "20px"}}>
                <label className="design-label">{n}</label>
                <input type="checkbox" className="mr1em"
                       name={`r${n}`}
                       checked={selectionType.urbanDirs.includes(n as MapDirection)}
                       onChange={() => setSelectionType(s => {
                         let edges = s.urbanDirs
                         if (edges.includes(n as MapDirection)) {
                           edges = edges.filter(i => i !== n)
                         } else {
                           edges.push(n as MapDirection)
                           edges.sort()
                         }
                         return { ...s, urbanDirs: edges }
                       })} />
              </div>
            )
          })
        }
      </div>
      <div className={`designer-radio${ selectionType.set === "label" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="label"
               checked={ selectionType.set === "label" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "label" }}
               )} />
        <label className="design-label flex-fill">label:</label>
      </div>
      <div className={`designer-details${ selectionType.set === "label" ? " designer-selected" : ""}`} >
        <div style={{width: "200px"}}>
          <label className="design-label">text</label>
          <input type="text" className="form-input"
            name="label"
            value={selectionType.name}
            onChange={({ target }) => {
              setSelectionType(s => {
                return { ...s, name: target.value }
              })
            }} />
        </div>
        <div className="ml1em" style={{width: "100px"}}>
          <label className="design-label">size</label>
          <select name="namesize" value={selectionType.nameSize} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, nameSize: target.value as NameSize }
                    })
                  }} >
            <option key={"l"} value={"Large"}>large</option>
            <option key={"m"} value={"Medium"}>medium</option>
            <option key={"s"} value={"Small"}>small</option>
          </select>
        </div>
        <div className="ml1em" style={{width: "100px"}}>
          <label className="design-label">color</label>
          <select name="namecolor" value={selectionType.nameColor} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, nameColor: target.value as NameColor }
                    })
                  }} >
            <option key={"bk"} value={"Black"}>black</option>
            <option key={"w"} value={"White"}>white</option>
            <option key={"r"} value={"Red"}>red</option>
            <option key={"g"} value={"Green"}>green</option>
            <option key={"bl"} value={"Blue"}>blue</option>
          </select>
        </div>
      </div>
      <div className={`designer-details${ selectionType.set === "label" ? " designer-selected" : ""}`} >
        <div style={{width: "100px"}}>
          <label className="design-label">anchor</label>
          <select name="nameanchor" value={selectionType.nameAnchor} className="form-input"
                  onChange={({ target }) => {
                    setSelectionType(s => {
                      return { ...s, nameAnchor: target.value as NameAnchor }
                    })
                  }} >
            <option key={"s"} value={"start"}>start</option>
            <option key={"m"} value={"middle"}>middle</option>
            <option key={"e"} value={"end"}>end</option>
          </select>
        </div>
        <div className="mt1em ml1em unselectable control-medium">
          <CaretLeftFill onClick={
            () => setSelectionType(s => { return { ...s, nameXOffset: s.nameXOffset - 1 }})
          }/>
        </div>
        <div className="mt1em unselectable control-medium" style={{width: "70px", textAlign: "right"}}>
          x {  (Math.round(selectionType.nameXOffset * 5) / 100).toFixed(2) }
        </div>
        <div className="mt1em unselectable control-medium">
          <CaretRightFill onClick={
            () => setSelectionType(s => { return { ...s, nameXOffset: s.nameXOffset + 1 }})
          }/>
        </div>
        <div className="mt1em ml1em unselectable control-medium">
          <CaretLeftFill onClick={
            () => setSelectionType(s => { return { ...s, nameYOffset: s.nameYOffset - 1 }})
          }/>
        </div>
        <div className="mt1em unselectable control-medium" style={{width: "70px", textAlign: "right"}}>
          y { (Math.round(selectionType.nameYOffset * 5) / 100).toFixed(2) }
        </div>
        <div className="mt1em unselectable control-medium">
          <CaretRightFill onClick={
            () => setSelectionType(s => { return { ...s, nameYOffset: s.nameYOffset + 1 }})
          }/>
        </div>
      </div>
      <div className={`designer-radio${ selectionType.set === "grab" ? " designer-selected" : ""}`} >
        <input type="radio" className="mr05em"
               name="select"
               value="grab"
               checked={ selectionType.set === "grab" }
               onChange={() => setSelectionType(s =>
                 { return { ...s, set: "grab" }}
               )} />
        <label className="design-label flex-fill">capture hex data</label>
      </div>
    </form>
  )
}
