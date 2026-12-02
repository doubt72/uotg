import React, { useCallback, useEffect, useState } from "react";
import Counter from "../../../engine/Counter";
import { clearColor } from "../../../utilities/graphics";
import { counterOutlineStyle, counterPath, counterStyle, shadowPath } from "../../../engine/support/counterLayout";

interface MapCounterProps {
  counter: Counter;
  // eslint-disable-next-line @typescript-eslint/ban-types
  ovCallback: Function;
  onClick?: () => void;
  firingSmoke?: boolean;
}

export default function MapCounter({ counter, ovCallback, onClick, firingSmoke = false }: MapCounterProps) {
  const [mouseInside, setMouseInside] = useState<boolean>(false)

  const counterBack = (
    <path d={counterPath(counter)} style={counterStyle(counter) as object} />
  )

  const counterOutline = (
    <path d={counterPath(counter)} style={counterOutlineStyle(counter, firingSmoke) as object} />
  )

  const shadow = () => {
    const layout = shadowPath(counter)
    if (layout) {
      return <path d={layout} style={{ fill: "rgba(0,0,0,0.2)" }} />
    }
  }
  
  const overlay = () => {
    const x = counter.hex?.x
    const y = counter.hex?.y
    return (
      <path d={counterPath(counter)} style={{ fill: clearColor }}
            onMouseEnter={(e: React.MouseEvent) => {
              setMouseInside(true)
              if (e.ctrlKey) { return }
              ovCallback({ show: true, x, y })
            }}
            onMouseLeave={() => setMouseInside(false) }
            onMouseMove={(e: React.MouseEvent) => {
              if (e.ctrlKey) { return }
              ovCallback({ show: true, x, y })
            }}
            onContextMenu={e => {
              if (onClick) {
                e.preventDefault()
                onClick()
              }
            }}
            onClick={onClick} />
    )
  }

  const listener = useCallback((e: KeyboardEvent) => {
    const x = counter.hex?.x
    const y = counter.hex?.y
    if (e.key === "Control") { ovCallback({ show: true, x, y }) }
  }, [])

  useEffect(() => {
    if (!mouseInside) {
      document.removeEventListener("keyup", listener)
      return
    }
    document.addEventListener("keyup", listener)
    return () => {
      document.removeEventListener("keyup", listener)
    }
  }, [mouseInside])

  return (
    <g className={"tracking-mc-cp"} >
      {shadow()}
      {counterBack}
      {counterOutline}
      {overlay()}
    </g>
  )
}
