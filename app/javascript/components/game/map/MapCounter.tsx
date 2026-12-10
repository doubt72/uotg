import React, { useCallback, useEffect, useState } from "react";
import Counter from "../../../engine/Counter";
import { clearColor } from "../../../utilities/graphics";
import {
  counterOutlineStyle, counterPath, counterStyle, shadowPath
} from "../../../engine/support/counterLayout";
import MapHexPatterns from "./MapHexPatterns";
import { markerIconLayout, markerLayout, turnLayout } from "../../../engine/support/markerLayout";
import {
  attackLayout, capabilityLayout, extraMoveLayout, extraPowerLayout, moveLayout, nameBackgroundPath, nameBackgroundStyle, nameLayout, powerLayout, rangeLayout, strengthLayout, tempStatsLayout, unitIconElement
} from "../../../engine/support/unitLayout";
import { count } from "node:console";

interface MapCounterProps {
  counter: Counter;
  // eslint-disable-next-line @typescript-eslint/ban-types
  ovCallback: Function;
  onClick?: () => void;
  firingSmoke?: boolean;
  large: boolean;
}

export default function MapCounter({
  counter, ovCallback, onClick, firingSmoke = false, large
}: MapCounterProps) {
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

  const nameBackground = () => {
    const path = nameBackgroundPath(counter)
    if (path) {
      return <path d={path} style={nameBackgroundStyle(counter) as object} />
    }
  }

  const name = () => {
    const layout = nameLayout(counter)
    if (layout) {
      return (
        <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor="start"
              style={layout.style as object}>{layout.name}</text>
      )
    }
  }

  const unitIcon = () => {
    return unitIconElement(counter)
  }

  const markerIcon = () => {
    const layout = markerIconLayout(counter)
    if (layout) {
      return (
        <image width={layout.size} height={layout.size} x={layout.x} y={layout.y}
               href={`/assets/units/${layout.icon}.svg`} /> 
      )
    }
  }

  const strength = () => {
    const layout = strengthLayout(counter)
    if (layout) {
      return (
        <g>
          <path d={layout.path} style={layout.style as object} />
          <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor="middle"
                style={layout.tStyle as object} fontFamily="'Google Sans Code', monospace">
            {layout.value}
          </text>
        </g>
      )
    }
  }

  const attack = () => {
    const layout = attackLayout(counter)
    if (layout) {
      return (
        <g>
          <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor="middle"
                style={layout.tStyle as object} fontFamily="'Google Sans Code', monospace">
            {layout.value}
          </text>
        </g>
      )
    }
  }

  const movement = () => {
    const layout = moveLayout(counter)
    if (layout) {
      return (
        <g>
          <path d={layout.path} style={layout.style as object} />
          <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor="middle"
                style={layout.tStyle as object} fontFamily="'Google Sans Code', monospace">
            {layout.value}
          </text>
        </g>
      )
    }
  }

  const extraMove = () => {
    const layout = extraMoveLayout(counter)
    if (layout) {
      return (
        <g>
          <path d={layout.path} style={layout.style as object} />
          <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor="middle"
                style={layout.tStyle as object} fontFamily="'Google Sans Code', monospace">
            {layout.value}
          </text>
        </g>
      )
    }
  }

  const range = () => {
    const layout = rangeLayout(counter)
    if (layout) {
      return (
        <g>
          <path d={layout.path} style={layout.style as object} />
          <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor="middle"
                style={layout.tStyle as object} fontFamily="'Google Sans Code', monospace">
            {layout.value}
          </text>
        </g>
      )
    }
  }

  const power = () => {
    const layout = powerLayout(counter)
    if (layout) {
      return (
        <g>
          <path d={layout.path} style={layout.style as object} />
          <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor="middle"
                style={layout.tStyle as object} fontFamily="'Google Sans Code', monospace">
            {layout.value}
          </text>
        </g>
      )
    }
  }

  const extraPower = () => {
    const layout = extraPowerLayout(counter)
    if (layout) {
      return (
        <g>
          <path d={layout.path} style={layout.style as object} />
        </g>
      )
    }
  }

  const capability = () => {
    const layout = capabilityLayout(counter)
    if (layout) {
      return (
        <g>
          <text x={layout.x} y={layout.y} fontSize={layout.size} textAnchor="start"
                style={layout.tStyle as object} fontFamily="'Google Sans Code', monospace">
            {layout.value}
          </text>
        </g>
      )
    }
  }

  const tempStats = () => {
    const layout = tempStatsLayout(counter)
    if (layout) {
      return layout.map((l, i) => {
        return (
          <g key={i} >
            <path d={l.path} style={l.style as object} />
            <text x={l.x} y={l.y} fontSize={l.size} textAnchor="middle"
                  style={l.tStyle as object} fontFamily="'Google Sans Code', monospace">
              {l.value}
            </text>
          </g>
        )
      })
    }
  }

  const marker = () => {
    const layout = markerLayout(counter)
    if (layout) {
      return (
        <g className="tracking-ac-k" >
          {
            layout.map((l, i) => {
              const back = l.path ? <path d={l.path} style={l.style as object} /> : ""
              const text = l.text
              return (
                <g key={i}>
                  { back }
                  <text x={text.x} y={text.y} fontSize={text.size} textAnchor="middle"
                        fontFamily="'Google Sans Code', monospace" style={text.style as object}>
                    {text.value}
                  </text>
                </g>
              )
            })
          }
        </g>
      )
    }
  }

  const turnBadges = () => {
    const layout = turnLayout(counter)
    if (layout) {
      return (
        <g className={"tracking-mc-tb"}>
          <MapHexPatterns />
          {layout.map((c, i) => <circle key={i} cx={c.x} cy={c.y} r={c.r}
                                        style={c.style as object}/>)}
        </g>
      )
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
    <g className={"tracking-mc-cp"}
       transform={large ? undefined :
         `translate(${counter.x+40}, ${counter.y+40}) scale(0.75) translate(-${counter.x+40}, -${counter.y+40})`} >
      {shadow()}
      {counterBack}
      {nameBackground()}{name()}
      {unitIcon()}
      {strength()}{attack()}{movement()}{extraMove()}
      {range()}{power()}{extraPower()}{capability()}
      {tempStats()}
      {marker()}{markerIcon()}{turnBadges()}
      {counterOutline}
      {overlay()}
    </g>
  )
}
