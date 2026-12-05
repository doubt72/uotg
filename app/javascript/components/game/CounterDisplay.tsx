import React from "react";
import MapCounter from "./map/MapCounter";
import Unit from "../../engine/Unit";
import Marker from "../../engine/Marker";
import Counter from "../../engine/Counter";

interface CounterDisplayProps {
  target: Unit | Marker
}

export default function CounterDisplay({ target }: CounterDisplayProps) {

  return (
    <div style={{padding: "2px"}} >
      <svg height="80" width="80" viewBox="-4 -1 85 85">
        <MapCounter counter={new Counter(undefined, target)} ovCallback={() => {}} />
      </svg>
    </div>
  )
}
