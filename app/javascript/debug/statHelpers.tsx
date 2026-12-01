import React from "react"
import { failRed, passBlue, passGreen } from "../utilities/graphics"
export type StatLookup = { [index: string]: number }
export type MonthLookup = {
  [index: string]: { [index]: number }
}

export type StatUserData = {
  username: string,
  email: string,
  proto: string,
  mcp: string,
  cc: string,
  rc: string,
  rc_valid: string,
  verified: string,
  banned: string,
}

export function statIncrementAllOne(arrays: StatLookup[]) {
  for (const a of arrays) { a["all"]++ }
}

export function statAddOne(array: StatLookup, key: string) {
  array[key] !== undefined ? array[key]++ : array[key] = 1
}

export function monthAddOne(array: MonthLookup, year: string, month: string) {
  if (!array[year]) { array[year] = {} }
  array[year][month] !== undefined ? array[year][month]++ : array[year][month] = 1
}

export function statAddMany(array: StatLookup, key: string, count: number) {
  array[key] !== undefined ? array[key] += count : array[key] = count
}

export function displayStat(
  data: StatLookup, key: { [ index: string]: string }, sort: string = "value"
) {
  let width = 2.5
  Object.values(data).forEach(v => {
    if (v > 99 && width < 3) { width = 3 }
    if (v > 999 && width < 3.5) { width = 3.5 }
    if (v > 9999 && width < 4) { width = 4 }
  })
  const items: React.JSX.Element[] = []
  for (const k of Object.keys(data).sort((a, b) => {
      if (sort === "value") { return data[b] - data[a] }
      if (sort === "key") { return a.localeCompare(b) }
      if (sort === "num") { return Number(a) - Number(b) }
      return 0
    }
  )) {
    if (k === "all") { continue }
    const rawPct = data[k] / data["all"]
    const pct = Math.round(rawPct * 100)
    items.push(
      <div className="flex" key={k}>
        <div style={{
          background: "#F00", width: `${data[k]/data["all"] * 80}px`, height: "16px",
          marginTop: "4px"
        }}></div>
        <div style={{
          background: "#DDD", width: `${(1 - data[k]/data["all"]) * 80}px`, height: "16px",
          marginTop: "4px"
        }}></div>
        <div style={{ marginLeft: "0.5em", width: "2.5em" }}>
          {pct}%
        </div>
        <div style={{ marginLeft: "0.5em", width: `${width}em` }}>
          ({data[k]})
        </div>
      </div>
    )
  }
  return (
    <div>
      {items}
    </div>
  )
}