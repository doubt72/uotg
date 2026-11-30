export function colorblind(): boolean {
  if (typeof localStorage === "undefined") { return false }
  return localStorage.getItem("colorblind") === "true"
}

export function colorBaseLookup(key: string): string {
  return {
    primary: "#40476D", secondary: "#D5C7BC", alert: "#BA3B46", highlight: "#1EA896",
  }[key] ?? "#777"
}

export function colorLookup(key: string): string {
  const rc = {

  }[key]
  return (!colorblind() || !rc) ? colorBaseLookup(key) : rc
}

export function primaryColor(): string { return colorLookup("primary") }
export function secondaryColor(): string { return colorLookup("secondary") }
export function alertColor(): string { return colorLookup("alert") }
export function highlightColor(): string { return colorLookup("highlight") }

export const clearColor = "rgba(0,0,0,0)"
