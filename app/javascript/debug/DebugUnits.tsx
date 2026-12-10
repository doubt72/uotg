import React, { Children, useEffect, useState } from "react";
import { getAPI } from "../utilities/network";
import CounterDisplay from "../components/game/CounterDisplay";
import Marker, { MarkerData } from "../engine/Marker";
import Unit, { UnitData } from "../engine/Unit";
import { FormationInfoType } from "../engine/Scenario";


export default function DebugUnits() {
  const [markers, setMarkers] = useState<{ [index: string]: MarkerData | UnitData }>({})

  useEffect(() => {
    getAPI("/api/v1/scenarios/test_units", {
      ok: respons => respons.json().then(json => { setMarkers(json) })
    })
  }, [])

  const svgContainer = (counter: Marker | Unit | undefined, key: number) => {
    if (!counter) { return <></> }
    return <CounterDisplay key={key} target={counter} />
  }

  const makeUnit = (data: MarkerData | UnitData): Marker | Unit => {
    if (data.mk) {
      return new Marker(data)
    } else {
      return new Unit(data as UnitData)
    }
  }

  const makeBrokenUnit = (data: MarkerData | UnitData): Marker | Unit | undefined => {
    if (data.mk) {
      return
    } else {
      const unit = new Unit(data as UnitData)
      unit.disrupt()
      return unit
    }
  }

  const allUnits = () => {
    const top: FormationInfoType = { name: "US Army", children: [] }
    const div: FormationInfoType = { name: "Division", parent: top, children: [] }
    top.children.push(div)
    div.children.push({
      name: "225 Infantry", parent: div, children: [], iconColor: "#D00", iconStroke: "#FFF",
    })
    div.children.push({
      name: "23 Armored", parent: div, children: [], iconColor: "#000", iconStroke: "#FFF",
    })
    const rc = []
    const keys = Object.keys(markers)
    for (let i = 0; i < keys.length; i++) {
      const key = keys[i]
      const data = markers[key]
      const counter = makeUnit({ ...data, id: key })
      if (!data.mk) {
        const unit = counter as Unit
        unit.setFormation([top])
        const select = i % 7 === 1
        const target = i % 7 === 2
        const support = i % 7 === 3
        const last = i % 7 === 4
        if (select) { unit.select() }
        if (target) { unit.selectTarget() }
        if (support) { unit.selectSupport() }
        if (last) { unit.selectLast() }
      }
      rc.push(svgContainer(counter, i))
    }
    for (let i = 0; i < keys.length; i++) {
      const key = keys[i]
      const data = markers[key]
      if (data.mk) { continue }
      const supply = i % 3
      const bonus = i % 4 > 1 ? (i % 4) - 1 : 0
      const fatigue = i % 5 * 3
      const unit = makeBrokenUnit({ ...data, id: key }) as Unit
      unit.addSpareSupply(supply)
      unit.addCommandBonus(bonus)
      unit.addFatigue(fatigue)
      rc.push(svgContainer(unit, i + keys.length))
    }
    return rc
  }

  return (
    <div className="p1em flex flex-wrap">
      { allUnits() }
    </div>
  )
}
