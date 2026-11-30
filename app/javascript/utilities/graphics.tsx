export function colorblind(): boolean {
  if (typeof localStorage === "undefined") { return false }
  return localStorage.getItem("colorblind") === "true"
}

export function colorBaseLookup(key: string): string {
  return {
    // actionOrange: "#B80", diceColor: "#780", coordColor: "#888",

    // counterRed: "#E00", counterObserved: "#777", markerYellow: "#FF7", markerYellowText: "#BB0",
    // actionBlue: "#00E",
    actionGreen: "#070",
    // selectColor: "#E00", targetSelectColor: "#E70", dropSelectColor: "#999",
    // loaderSelectColor: "#E70", loadedSelectColor: "#E70", lastSelectColor: "#55E",
    // counterGreen: "#2F2", counterElite: "#070",

    // failRed: "#A00", passBlue: "#00A", passGreen: "#070",

    // calmColor: "#DDF", breezeColor: "#AAE", moderateColor: "#77B", strongColor: "#448",

    // dryColor: "#DDF", fogColor: "#777", rainColor: "#44D", snowColor: "#DFDFDF",
    // sandColor: "#DD8", dustColor: "#DB9",

    // dryTextColor: "#99B", fogTextColor: "#999", rainTextColor: "#44D", snowTextColor: "#999",
    // sandTextColor: "#AA7", dustTextColor: "#A97",
  }[key] ?? "#777"
}

export function colorLookup(key: string): string {
  const rc = {
    // actionOrange: "#BB0",

    // counterRed: "#A0A", counterObserved: "#55E", markerYellow: "#EE0", markerYellowText: "#BB0",
    // selectColor: "#E00", targetSelectColor: "#E0E", dropSelectColor: "#E0E",
    // loaderSelectColor: "#E0E", loadedSelectColor: "#E0E", lastSelectColor: "#55E",
    // counterGreen: "#2F2", counterElite: "#070",

    // failRed: "#E00", passBlue: "#00A", passGreen: "#A0A",
  }[key]
  return (!colorblind() || !rc) ? colorBaseLookup(key) : rc
}

export function actionGreen(): string { return colorLookup("actionGreen") }

export const clearColor = "rgba(0,0,0,0)"
