import React from "react";
import MapCounter from "./map/MapCounter";
import Unit from "../../engine/Unit";
import Marker from "../../engine/Marker";
import Counter from "../../engine/Counter";

interface CounterDisplayProps {
  target: Unit | Marker,
  large?: boolean,
}

export default function CounterDisplay({ target, large }: CounterDisplayProps) {
  const size = large ? 120 : 80

  return (
    <div style={{padding: "2px"}} >
      <svg height={size} width={size} viewBox="-4 -1 85 85">
        <MapCounter counter={new Counter(undefined, target)} ovCallback={() => {}} />
      </svg>
    </div>
  )
}
