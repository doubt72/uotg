import React, { Dispatch, SetStateAction } from "react";
import { BaseTerrainType, Player } from "../utilities/commonTypes";
import { iconSymbols } from "../utilities/graphics";
import { codeToName } from "../utilities/utilities";
import { DesignStack, pushDesignStack } from "./DesignerMain";

interface DesignerDataTabProps {
  designStack: DesignStack,
  setDesignStack: Dispatch<SetStateAction<DesignStack>>,
}

export default function DesignerDataTab({ designStack, setDesignStack }: DesignerDataTabProps) {
  const data = designStack.data[designStack.index]
  const metadata = data.metadata

  return (
    <form>
      <div className="flex mb05em">
        <div style={{width: "60px"}}>
          <label className="design-label">id</label>
          <input type="text" className="form-input"
            name="id"
            value={data.id}
            onChange={({ target }) => pushDesignStack(
              { ...data, id: target.value }, setDesignStack
            )} />
        </div>
        <div className="ml1em" style={{width: "400px"}}>
          <label className="design-label">name</label>
          <input type="text" className="form-input"
            name="name"
            value={data.name}
            onChange={({ target }) => pushDesignStack(
              { ...data, name: target.value }, setDesignStack
            )} />
        </div>
      </div>
      <div className="flex mb05em">
        <div style={{width: "200px"}}>
          <label className="design-label">author</label>
          <input type="text" className="form-input"
            name="author"
            value={metadata.author}
            onChange={({ target }) => pushDesignStack(
              { ...data, metadata: { ...metadata, author: target.value } }, setDesignStack
            )} />
        </div>
      </div>
      <div className="flex mb05em">
        <div style={{width: "60px"}}>
          <label className="design-label">version</label>
          <input type="text" className="form-input"
            name="version"
            value={data.version}
            onChange={({ target }) => pushDesignStack(
              { ...data, version: target.value }, setDesignStack
            )} />
        </div>
        <div className="ml1em" style={{width: "120px"}}>
          <label className="design-label">status</label>
          <select name="status" value={data.status} className="form-input"
                  onChange={({ target }) => pushDesignStack(
                    { ...data, status: target.value }, setDesignStack
                  )}>
            <option value="">ready</option>
            <option value="b">beta</option>
            <option value="a">alpha</option>
            <option value="p">prototype</option>
          </select>
        </div>
        <div className="ml1em" style={{width: "80px"}}>
          <label className="design-label">year</label>
          <select name="year" value={metadata.date[0]} className="form-input"
                  onChange={({ target }) => pushDesignStack(
                    { ...data, metadata: {
                      ...metadata, date: [Number(target.value), metadata.date[1], metadata.date[2]],
                    } }, setDesignStack
                  )}>
            { Array.from(Array(157).keys()).map(i => <option key={i} value={i+1870}>{i+1870}</option>) }
          </select>
        </div>
        <div className="ml1em" style={{width: "60px"}}>
          <label className="design-label">month</label>
          <select name="month" value={metadata.date[1]} className="form-input"
                  onChange={({ target }) => pushDesignStack(
                    { ...data, metadata: {
                      ...metadata, date: [metadata.date[0], Number(target.value), metadata.date[2]],
                    } }, setDesignStack
                  )}>
            { Array.from(Array(12).keys()).map(i => <option key={i} value={i+1}>{i+1}</option>) }
          </select>
        </div>
        <div className="ml1em" style={{width: "60px"}}>
          <label className="design-label">day</label>
          <select name="day" value={metadata.date[2]} className="form-input"
                  onChange={({ target }) => pushDesignStack(
                    { ...data, metadata: {
                      ...metadata, date: [metadata.date[0], metadata.date[1], Number(target.value)],
                    } }, setDesignStack
                  )}>
            { Array.from(Array(31).keys()).map(i => <option key={i} value={i+1}>{i+1}</option>) }
          </select>
        </div>
      </div>
      <div className="flex mb05em">
        <div style={{width: "400px"}}>
          <label className="design-label">location</label>
          <input type="text" className="form-input"
            name="location"
            value={metadata.location}
            onChange={({ target }) => pushDesignStack(
              { ...data, metadata: { ...metadata, location: target.value } }, setDesignStack
            )} />
        </div>
      </div>
      <div style={{width: "480px"}}>
        <label className="design-label">description</label>
      </div>
      { metadata.description.map((d, i) =>
        <div key={i} className="flex mb05em" style={{width: "480px"}} >
          <div className="flex-vertical mt05em">
            { i === 0 ?
              <div className="design-button-disable mr05em" style={{ width: "32px", textAlign: "center" }}>
                {iconSymbols("no")}
              </div> :
              <div className="design-button mr05em" style={{ width: "32px", textAlign: "center" }}
                   onClick={() => {
                     const d = [...metadata.description]
                     d.splice(i, 1)
                     pushDesignStack(
                       { ...data, metadata: { ...metadata, description: d } }, setDesignStack
                   )}}>
                {iconSymbols("no")}
              </div> }
            <div className="flex-fill"></div>
          </div>
          <textarea className="form-input-text"
            name={`description-${i}`}
            value={metadata.description[i].replace(/[\n\r\t]/gm, "").replace(/\s+/gm, " ")}
            onChange={({target}) => {
              const d = [...metadata.description]
              d[i] = target.value
              pushDesignStack(
                { ...data, metadata: { ...metadata, description: d } }, setDesignStack
            )}}/>
        </div>
      )}
      <div className="flex mb05em" style={{width: 480, height: "1.8em"}}>
        <div className="flex-fill"></div>
        <div className="design-button" style={{ width: "32px", textAlign: "center" }}
             onClick={() => {
               const d = [...metadata.description, ""]
               pushDesignStack(
                 { ...data, metadata: { ...metadata, description: d } }, setDesignStack
             )}}>+</div>
      </div>
      <div className="flex mb05em">
        <div style={{width: "150px"}}>
          <label className="design-label">player one</label>
          <select name="allies" value={data.player_one} className="form-input"
                  onChange={({ target }) => pushDesignStack(
                    { ...data, player_one: target.value }, setDesignStack
                  )} >
            { [
                "ussr", "usa", "nato", "blue",
              ].map(n => <option key={n} value={n}>{codeToName(n)}</option>) }
          </select>
        </div>
        <div className="ml1em" style={{width: "150px"}}>
          <label className="design-label">player two</label>
          <select name="axis" value={data.player_two} className="form-input"
                  onChange={({ target }) => pushDesignStack(
                    { ...data, player_two: target.value }, setDesignStack
                  )} >
            { [
                "ger", "wp", "red",
              ].map(n => <option key={n} value={n}>{codeToName(n)}</option>) }
          </select>
        </div>
      </div>
      <div className="flex mb05em">
        <div style={{width: "130px"}}>
          <label className="design-label">initiative</label>
          <select name="initiative" value={metadata.first_action} className="form-input"
                  onChange={({ target }) => pushDesignStack(
                    { ...data, metadata: { ...metadata, first_action: Number(target.value) as Player }},
                    setDesignStack
                  )}>
            <option value={1}>player one</option>
            <option value={2}>player two</option>
          </select>
        </div>
        <div className="ml1em" style={{width: "60px"}}>
          <label className="design-label">turns</label>
          <select name="turns" value={metadata.turns} className="form-input"
                  onChange={({ target }) => pushDesignStack(
                    { ...data, metadata: { ...metadata, turns: Number(target.value) }},
                    setDesignStack
                  )}>
            { Array.from(Array(30).keys()).map(i => <option key={i} value={i+1}>{i+1}</option>) }
          </select>
        </div>
        <div className="ml1em" style={{width: "90px"}}>
          <label className="design-label">base</label>
          <select name="allies" value={metadata.map_data.base_terrain} className="form-input"
                  onChange={({ target }) => pushDesignStack(
                    { ...data, metadata: { ...metadata, map_data: {
                      ...metadata.map_data, base_terrain: target.value as BaseTerrainType
                    }}}, setDesignStack)
                  }>
            <option value={"Grass"}>grass</option>
            <option value={"Arid"}>arid</option>
            <option value={"Snow"}>snow</option>
            <option value={"Desert"}>desert</option>
            <option value={"Mud"}>mud</option>
          </select>
        </div>
      </div>
    </form>
  )
}