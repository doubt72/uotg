import React, { useEffect, useState } from "react";
import { getAPI } from "../utilities/network";
import CounterDisplay from "../components/game/CounterDisplay";
import Marker, { MarkerData } from "../engine/Marker";
import Unit, { UnitData } from "../engine/Unit";


export default function DebugUnits() {
  const [markers, setMarkers] = useState<{ [index: string]: MarkerData | UnitData }>({})

  useEffect(() => {
    getAPI("/api/v1/scenarios/test_units", {
      ok: respons => respons.json().then(json => { setMarkers(json) })
    })
  }, [])

  const svgContainer = (counter: Marker | Unit | undefined, key: number) => {
    if (!counter) { return <></> }
    const fullKey = `${key}-${counter.isMarker ? "m" : "u"}-` +
      `${counter.isMarker ? "m" : ((counter as Unit).isDisrupted ? "d" : "n")}`
    return <CounterDisplay key={fullKey} target={counter} />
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

  return (
    <div className="p1em flex flex-wrap">
      { Object.keys(markers).map((k, i) => svgContainer(makeUnit({ ...markers[k], id: k }), i)).
          concat(Object.keys(markers).map((k, i) => svgContainer(makeBrokenUnit({ ...markers[k], id: k }), i))) }
    </div>
  )
}
