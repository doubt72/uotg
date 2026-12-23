import React, { Dispatch, SetStateAction, useEffect, useState } from "react";
import { DesignStack, pushDesignStack, UnitSelectionType } from "./DesignerMain";
import CounterDisplay from "../components/game/CounterDisplay";
import Unit from "../engine/Unit";
import Scenario from "../engine/Scenario";
import { CaretLeftFill, CaretRightFill } from "react-bootstrap-icons";
import { UnitIconType } from "../components/utilities/icons";
import { Player, UnitSize } from "../utilities/commonTypes";
import { UnitDeploy } from "../engine/Map";

function scenarioFormations(scenario: Scenario, player: Player): string[] {
  const rc: string[] = []
  const formations = player === 1 ? scenario.playerOneFormations : scenario.playerTwoFormations
  for (const t of formations) {
    for (const p of t.children) {
      for (const f of p.children) {
        rc.push(f.name)
      }
    }
  }
  return rc
}

interface DesignerUnitsProps {
  scenario: Scenario,
  unitSelection: UnitSelectionType,
  setUnitSelection: Dispatch<SetStateAction<UnitSelectionType>>,
  designStack: DesignStack,
  setDesignStack: Dispatch<SetStateAction<DesignStack>>,
}

export default function DesignerUnitsTab({
  scenario, unitSelection, setUnitSelection, designStack, setDesignStack,
}: DesignerUnitsProps) {
  const data = designStack.data[designStack.index]
  const metadata = data.metadata

  const [counter, setCounter] = useState<React.JSX.Element | undefined>()

  useEffect(() => {
    const unit = new Unit(unitSelection.data)
    unit.setFormation(
      unitSelection.player === 1 ? scenario.playerOneFormations : scenario.playerTwoFormations
    )
    setCounter(<CounterDisplay target={unit} large={true} />)
  }, [unitSelection.update, unitSelection.player, scenario])

  return (
    <div>
      <form>
        <div className="ml1em mt1em pl1em mb1em">
          { counter }
        </div>
        <div className="flex mb05em">
          <div>
            <input type="radio" className="mr05em"
                  name="player"
                  value="player1"
                  checked={ unitSelection.player === 1 }
                  onChange={() => setUnitSelection(s =>
                    { return { ...s, player: 1, data: { ...s.data, f: scenario.playerOne } }}
                  )} />
            <label className="design-label flex-fill mr1em">player 1</label>
          </div>
          <div>
            <input type="radio" className="mr05em"
                  name="player"
                  value="player2"
                  checked={ unitSelection.player === 2 }
                  onChange={() => setUnitSelection(s =>
                    { return { ...s, player: 2, data: { ...s.data, f: scenario.playerTwo } }}
                  )} />
            <label className="design-label flex-fill mr1em">player 2</label>
          </div>
        </div>
        <div className="mb05em flex">
          <div className="" style={{width: "150px"}}>
            <label className="design-label">name</label>
            <input type="text" className="form-input"
              name={`unit-name`}
              value={unitSelection.data.n}
              onChange={({ target }) => setUnitSelection(s => {
                return { ...s, update: s.update + 1, data: { ...s.data, n: target.value } }
              })} />
          </div>
          <div className="ml05em">
            <label className="design-label">small</label>
            <div className="flex">
              <div className="unselectable control-medium">
                <CaretLeftFill onClick={
                  () => setUnitSelection(s => {
                    const sn = s.data.sn ?? 0
                    if (sn < 2) {
                      const data = structuredClone(s.data)
                      if (data.sn) { delete data.sn }
                      return { ...s, update: s.update + 1, data }
                    }
                    return { ...s, update: s.update + 1, data: { ...s.data, sn: sn - 1 } }
                  })
                }/>
              </div>
              <div className="unselectable control-medium">
                { unitSelection.data.sn ?? "0" }
              </div>
              <div className="mr05em unselectable control-medium">
                <CaretRightFill onClick={
                  () => setUnitSelection(s => {
                    const sn = (s.data.sn ?? 0) + 1
                    if (sn > 5) { return s }
                    return { ...s, update: s.update + 1, data: { ...s.data, sn } }
                  })
                }/>
              </div>
            </div>
          </div>
          <div style={{width: "140px"}}>
            <label className="design-label">type</label>
            <select name="unit-icon" value={unitSelection.data.i} className="form-input"
                    onChange={({ target }) => {
                      setUnitSelection(s => {
                        return {
                          ...s, update: s.update + 1,
                          data: { ...s.data, i: target.value as UnitIconType },
                        }
                      })
                    }} >
              <option key={"Infantry"} value={"Infantry"}>infantry</option>
              <option key={"Airborne"} value={"Airborne"}>airborne</option>
              <option key={"Airmobile"} value={"Airmobile"}>airmobile</option>
              <option key={"Cavalry"} value={"Cavalry"}>cavalry</option>
              <option key={"Artillery"} value={"Artillery"}>artillery</option>
              <option key={"Antiair"} value={"Antiair"}>aa</option>
              <option key={"Antitank"} value={"Antitank"}>at</option>
              <option key={"Engineer"} value={"Engineer"}>engineer</option>
              <option key={"Mobile"} value={"Mobile"}>mobile</option>
              <option key={"Mobile Artillery"} value={"Mobile Artillery"}>mobile art</option>
              <option key={"Mobile Antiair"} value={"Mobile Antiair"}>mobile aa</option>
              <option key={"Mobile Antitank"} value={"Mobile Antitank"}>mobile at</option>
              <option key={"Recon"} value={"Recon"}>recon</option>
              <option key={"Mechanized"} value={"Mechanized"}>mechanized</option>
              <option key={"Armored"} value={"Armored"}>armored</option>
              <option key={"Armored Artillery"} value={"Armored Artillery"}>sp artillery</option>
              <option key={"Armored Antiair"} value={"Armored Antiair"}>sp antiair</option>
              <option key={"Armored Antitank"} value={"Armored Antitank"}>sp antitank</option>
              <option key={"Armored Engineer"} value={"Armored Engineer"}>armored eng</option>
              <option key={"Armored Recon"} value={"Armored Recon"}>armored recon</option>
              <option key={"Att Helicopter"} value={"Att Helicopter"}>att helicopter</option>
              <option key={"Fighter"} value={"Fighter"}>fighter</option>
              <option key={"Supply"} value={"Supply"}>supply</option>
              <option key={"Air Supply"} value={"Air Supply"}>air supply</option>
              <option key={"Headquarters"} value={"Headquarters"}>headquarters</option>
            </select>
          </div>
          <div className="ml05em" style={{width: "100px"}}>
            <label className="design-label">size</label>
            <select name="unit-size" value={unitSelection.data.s} className="form-input"
                    onChange={({ target }) => {
                      setUnitSelection(s => {
                        return {
                          ...s, update: s.update + 1,
                          data: { ...s.data, s: target.value as UnitSize },
                        }
                      })
                    }} >
              <option key={"Division"} value={"Division"}>division</option>
              <option key={"Brigade"} value={"Brigade"}>brigade</option>
              <option key={"Regiment"} value={"Regiment"}>regiment</option>
              <option key={"Battalion"} value={"Battalion"}>battalion</option>
              <option key={"Company"} value={"Company"}>company</option>
            </select>
          </div>
        </div>
        <div className="mb05em flex">
          <div className="" style={{width: "150px"}}>
            <label className="design-label">formation</label>
            <select name="unit-formation" value={unitSelection.data.x} className="form-input"
                    onChange={({ target }) => {
                      setUnitSelection(s => {
                        return {
                          ...s, update: s.update + 1, data: { ...s.data, x: target.value },
                        }
                      })
                    }} >
              { scenarioFormations(scenario, unitSelection.player).map((f, i) => {
                return <option key={i} value={f}>{f}</option>
              }) }
            </select>
          </div>
          <div className="ml05em" style={{width: "40px"}}>
            <label className="design-label">str</label>
            <input type="text" className="form-input"
              name={`unit-strength`}
              value={unitSelection.data.q}
              onChange={({ target }) => setUnitSelection(s => {
                return {
                  ...s, update: s.update + 1, data: { ...s.data, q: Number(target.value)}
                }
              })} />
          </div>
          <div className="flex ml05em pt1em">
            <input type="checkbox" className="mr05em"
                  name="unit-hard"
                  checked={ !!unitSelection.data.h }
                  onChange={(target) => setUnitSelection(s => {
                    const hard = target.target.checked
                    const data = s.data
                    delete data.ac
                    if (!hard) { delete data.h }
                    return {
                      ...s, update: s.update + 1, data: hard ? { ...data, h: 1 } : data
                    }
                  })} />
            <label className="design-label flex-fill mt075em">hard</label>
          </div>
          <div className="flex ml05em pt1em">
            <input type="checkbox" className="mr05em"
                  name="unit-aircraft"
                  checked={ !!unitSelection.data.ac }
                  onChange={(target) => setUnitSelection(s => {
                    const ac = target.target.checked
                    const data = s.data
                    delete data.h
                    if (!ac) { delete data.ac }
                    return {
                      ...s, update: s.update + 1, data: ac ? { ...data, ac: 1 } : data
                    }
                  })} />
            <label className="design-label flex-fill mt075em">aircraft</label>
          </div>
          <div className="ml05em" style={{width: "40px"}}>
            <label className="design-label">att</label>
            <input type="text" className="form-input"
              name={`unit-attack`}
              value={unitSelection.data.fp}
              onChange={({ target }) => setUnitSelection(s => {
                return {
                  ...s, update: s.update + 1, data: { ...s.data, fp: Number(target.value)}
                }
              })} />
          </div>
          <div className="ml05em" style={{width: "40px"}}>
            <label className="design-label">sh</label>
            <input type="text" className="form-input"
              name={`unit-shock`}
              value={unitSelection.data.sh ?? 0}
              onChange={({ target }) => setUnitSelection(s => {
                const shock = Number(target.value)
                const data = s.data
                if (shock === 0) { delete data.sh }
                return {
                  ...s, update: s.update + 1, data: shock > 0 ? { ...data, sh: shock } : data
                }
              })} />
          </div>
        </div>
        <div className="mb05em flex">
          <div className="" style={{width: "40px"}}>
            <label className="design-label">mv</label>
            <input type="text" className="form-input"
              name={`unit-move`}
              value={unitSelection.data.mv}
              onChange={({ target }) => setUnitSelection(s => {
                return {
                  ...s, update: s.update + 1, data: { ...s.data, mv: Number(target.value)}
                }
              })} />
          </div>
          <div className="flex ml05em pt1em">
            <input type="checkbox" className="mr05em"
                  name="unit-transport"
                  checked={ !!unitSelection.data.mvt }
                  onChange={(target) => setUnitSelection(s => {
                    const mvt = target.target.checked
                    const data = s.data
                    delete data.mvv
                    if (!mvt) {
                      delete data.mvt
                      delete data.mvo
                    }
                    return {
                      ...s, update: s.update + 1, data: mvt ? { ...data, mvt: 1 } : data
                    }
                  })} />
            <label className="design-label flex-fill mt075em">transport</label>
          </div>
          <div className="flex ml05em pt1em">
            <input type="checkbox" className="mr05em"
                  name="unit-organic"
                  checked={ !!unitSelection.data.mvo }
                  onChange={(target) => setUnitSelection(s => {
                    const mvo = target.target.checked
                    const data = s.data
                    delete data.mvv
                    if (!mvo) { delete data.mvo }
                    return {
                      ...s, update: s.update + 1, data: mvo ? { ...data, mvt: 1, mvo: 1 } : data
                    }
                  })} />
            <label className="design-label flex-fill mt075em">organic</label>
          </div>
          <div className="ml05em" style={{width: "40px"}}>
            <label className="design-label">mva</label>
            <input type="text" className="form-input"
              name={`unit-airmobile-move`}
              value={unitSelection.data.mva ?? 0}
              onChange={({ target }) => setUnitSelection(s => {
                const mva = Number(target.value)
                const data = s.data
                delete data.mvv
                if (mva === 0) { delete data.mva }
                return {
                  ...s, update: s.update + 1, data: mva > 0 ? { ...data, mva } : data
                }
              })} />
          </div>
          <div className="flex ml05em pt1em">
            <input type="checkbox" className="mr05em"
                  name="unit-vehicle"
                  checked={ !!unitSelection.data.mvv }
                  onChange={(target) => setUnitSelection(s => {
                    const mvv = target.target.checked
                    const data = s.data
                    delete data.mvt
                    delete data.mvo
                    delete data.mva
                    if (!mvv) { delete data.mvv }
                    return {
                      ...s, update: s.update + 1, data: mvv ? { ...data, mvv: 1 } : data
                    }
                  })} />
            <label className="design-label flex-fill mt075em">vehicle</label>
          </div>
        </div>
        <div className="mb05em flex">
          <div className="" style={{width: "40px"}}>
            <label className="design-label">rng</label>
            <input type="text" className="form-input"
              name={`unit-range`}
              value={unitSelection.data.r ?? 0}
              onChange={({ target }) => setUnitSelection(s => {
                const data = s.data
                delete data.eng
                delete data.at
                delete data.rec
                const range = Number(target.value)
                if (range === 0) { delete data.r }
                return {
                  ...s, update: s.update + 1, data: range > 0 ? { ...data, r: range } : data
                }
              })} />
          </div>
          <div className="ml05em" style={{width: "40px"}}>
            <label className="design-label">fp</label>
            <input type="text" className="form-input"
              name={`unit-firepower`}
              value={unitSelection.data.rfp ?? 0}
              onChange={({ target }) => setUnitSelection(s => {
                const data = s.data
                delete data.aa
                delete data.sup
                delete data.supa
                delete data.hq
                const fp = Number(target.value)
                if (fp === 0) { delete data.rfp }
                return {
                  ...s, update: s.update + 1, data: fp > 0 ? { ...data, rfp: fp } : data
                }
              })} />
          </div>
          <div className="ml05em" style={{width: "40px"}}>
            <label className="design-label">aa</label>
            <input type="text" className="form-input"
              name={`unit-antiair`}
              value={unitSelection.data.aa ?? 0}
              onChange={({ target }) => setUnitSelection(s => {
                const data = s.data
                delete data.rfp
                delete data.sup
                delete data.supa
                delete data.hq
                const aa = Number(target.value)
                if (aa === 0) { delete data.aa }
                return {
                  ...s, update: s.update + 1, data: aa > 0 ? { ...data, aa } : data
                }
              })} />
          </div>
          <div className="ml05em" style={{width: "40px"}}>
            <label className="design-label">hq</label>
            <input type="text" className="form-input"
              name={`unit-headquarters`}
              value={unitSelection.data.hq ?? 0}
              onChange={({ target }) => setUnitSelection(s => {
                const data = s.data
                delete data.rfp
                delete data.aa
                delete data.sup
                delete data.supa
                const hq = Number(target.value)
                if (hq === 0) { delete data.hq }
                return {
                  ...s, update: s.update + 1, data: hq > 0 ? { ...data, hq } : data
                }
              })} />
          </div>
          <div className="ml05em" style={{width: "40px"}}>
            <label className="design-label">air s</label>
            <input type="text" className="form-input"
              name={`unit-firepower`}
              value={unitSelection.data.supa ?? 0}
              onChange={({ target }) => setUnitSelection(s => {
                const data = s.data
                delete data.rfp
                delete data.aa
                delete data.sup
                delete data.hq
                const supa = Number(target.value)
                if (supa === 0) { delete data.supa }
                return {
                  ...s, update: s.update + 1, data: supa > 0 ? { ...data, supa } : data
                }
              })} />
          </div>
        </div>
        <div className="mb05em flex">
          <div className="flex">
            <input type="checkbox" className="mr05em"
                  name="unit-engineer"
                  checked={ !!unitSelection.data.eng }
                  onChange={(target) => setUnitSelection(s => {
                    const eng = target.target.checked
                    const data = s.data
                    delete data.r
                    delete data.rfp
                    delete data.aa
                    delete data.at
                    delete data.rec
                    delete data.sup
                    delete data.supa
                    delete data.hq
                    if (!eng) { delete data.eng }
                    return {
                      ...s, update: s.update + 1, data: eng ? { ...data, eng: 1 } : data
                    }
                  })} />
            <label className="design-label flex-fill">engineer</label>
          </div>
          <div className="flex ml05em">
            <input type="checkbox" className="mr05em"
                  name="unit-antitank"
                  checked={ !!unitSelection.data.at }
                  onChange={(target) => setUnitSelection(s => {
                    const at = target.target.checked
                    const data = s.data
                    delete data.r
                    delete data.rfp
                    delete data.aa
                    delete data.eng
                    delete data.rec
                    delete data.sup
                    delete data.supa
                    delete data.hq
                    if (!at) { delete data.at }
                    return {
                      ...s, update: s.update + 1, data: at ? { ...data, at: 1 } : data
                    }
                  })} />
            <label className="design-label flex-fill">antitank</label>
          </div>
          <div className="flex ml05em">
            <input type="checkbox" className="mr05em"
                  name="unit-recon"
                  checked={ !!unitSelection.data.rec }
                  onChange={(target) => setUnitSelection(s => {
                    const rec = target.target.checked
                    const data = s.data
                    delete data.r
                    delete data.rfp
                    delete data.aa
                    delete data.eng
                    delete data.at
                    delete data.sup
                    delete data.supa
                    delete data.hq
                    if (!rec) { delete data.rec }
                    return {
                      ...s, update: s.update + 1, data: rec ? { ...data, rec: 1 } : data
                    }
                  })} />
            <label className="design-label flex-fill">recon</label>
          </div>
          <div className="flex ml05em">
            <input type="checkbox" className="mr05em"
                  name="unit-supply"
                  checked={ !!unitSelection.data.sup }
                  onChange={(target) => setUnitSelection(s => {
                    const sup = target.target.checked
                    const data = s.data
                    delete data.r
                    delete data.rfp
                    delete data.aa
                    delete data.eng
                    delete data.rec
                    delete data.at
                    delete data.supa
                    delete data.hq
                    if (!sup) { delete data.sup }
                    return {
                      ...s, update: s.update + 1, data: sup ? { ...data, sup: 1 } : data
                    }
                  })} />
            <label className="design-label flex-fill">supply</label>
          </div>
        </div>
        <div className="mb05em flex">
          Presets
        </div>
        <div className="mb05em flex">
          <div className="design-button" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "infantry", i: "Infantry", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 5, fp: 9, mv: 4, mvt: 1,
                      }
                    }
                  })
                }}>infantry</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "airborne", i: "Airborne", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 7, fp: 7, mv: 4, mvt: 1,
                      }
                    }
                  })
                }}>airborne</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "airmobile", i: "Airmobile", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 7, fp: 7, mv: 4, mvt: 1, mvo: 1, mva: 16,
                      }
                    }
                  })
                }}>airmobile</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "cavalry", i: "Cavalry", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 6, fp: 8, mv: 7,
                      }
                    }
                  })
                }}>cavalry</div>
        </div>
        <div className="mb05em flex ">
          <div className="design-button" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "artillery", i: "Artillery", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, fp: 1, mv: 1, mvt: 1, r: 5, rfp: 2,
                      }
                    }
                  })
                }}>artillery</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "antiair", i: "Antiair", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, fp: 1, mv: 1, mvt: 1, aa: 12, r: 4,
                      }
                    }
                  })
                }}>antiair</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "antitank", i: "Antitank", s: "Company",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, fp: 1, mv: 1, mvt: 1, at: 1,
                      }
                    }
                  })
                }}>antitank</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "engineer", i: "Engineer", s: "Company",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, fp: 1, mv: 4, mvt: 1, eng: 1, mvo: 1,
                      }
                    }
                  })
                }}>engineer</div>
        </div>
        <div className="mb05em flex">
          <div className="design-button" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "mobile", i: "Mobile", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 6, fp: 8, mv: 4, mvt: 1, mvo: 1,
                      }
                    }
                  })
                }}>mobile</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "mob art", i: "Mobile Artillery", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, fp: 1, mv: 1, mvt: 1, r: 5, rfp: 2, mvo: 1,
                      }
                    }
                  })
                }}>mobile art</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "mob aa", i: "Mobile Antiair", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, fp: 1, mv: 1, mvt: 1, aa: 12, r: 4, mvo: 1,
                      }
                    }
                  })
                }}>mobile aa</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "mob at", i: "Mobile Antitank", s: "Company",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, fp: 1, mv: 1, mvt: 1, at: 1, mvo: 1,
                      }
                    }
                  })
                }}>mobile at</div>
        </div>
        <div className="mb05em flex">
          <div className="design-button" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "recon", i: "Recon", s: "Company",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, fp: 1, mv: 7, mvv: 1, rec: 1,
                      }
                    }
                  })
                }}>recon</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "mech", i: "Mechanized", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 6, h: 1, fp: 8, sh: 3, mv: 6, mvv: 1,
                      }
                    }
                  })
                }}>mechanized</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "armored", i: "Armored", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 6, h: 1, fp: 7, sh: 6, mv: 6, mvv: 1,
                      }
                    }
                  })
                }}>armored</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "sp art", i: "Armored Artillery", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, h: 1, fp: 1, mv: 5, mvv: 1, r: 5, rfp: 2,
                      }
                    }
                  })
                }}>sp artillery</div>
        </div>
        <div className="mb05em flex">
          <div className="design-button" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "sp aa", i: "Armored Antiair", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, h: 1, fp: 1, mv: 5, mvv: 1, r: 4, aa: 12,
                      }
                    }
                  })
                }}>sp antiair</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "sp at", i: "Armored Antitank", s: "Company",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, h: 1, fp: 1, sh: 1, mv: 5, mvv: 1, at: 1,
                      }
                    }
                  })
                }}>sp antitank</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "arm eng", i: "Armored Engineer", s: "Company",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, h: 1, fp: 1, mv: 5, mvv: 1, eng: 1,
                      }
                    }
                  })
                }}>arm eng</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "arm rec", i: "Armored Recon", s: "Company",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, h: 1, fp: 1, mv: 7, mvv: 1, rec: 1,
                      }
                    }
                  })
                }}>arm recon</div>
        </div>
        <div className="mb05em flex">
          <div className="design-button" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "att heli", i: "Att Helicopter", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 0, ac: 1, fp: 0, mv: 16, r: 12, rfp: 2,
                      }
                    }
                  })
                }}>att heli</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "bomber", i: "Fighter", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 0, ac: 1, fp: 0, mv: 0, r: 99, rfp: 4,
                      }
                    }
                  })
                }}>bomber</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "supply", i: "Supply", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 0, fp: 0, mv: 0, r: 12, sup: 1,
                      }
                    }
                  })
                }}>supply</div>
          <div className="design-button ml05em" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "air supply", i: "Air Supply", s: "Battalion",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 0, ac: 1, fp: 0, mv: 0, r: 12, sup: 1, supa: 2
                      }
                    }
                  })
                }}>air supply</div>
        </div>
        <div className="mb05em flex">
          <div className="design-button" style={{ width: "100px", textAlign: "center" }}
                onClick={() => {
                  setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, data: {
                        id: "sample", n: "hq", i: "Headquarters", s: "Brigade",
                        f: unitSelection.player === 1 ? scenario.playerOne : scenario.playerTwo,
                        x: s.data.x, q: 1, fp: 1, mv: 1, mvt: 1, mvo: 1, r: 5, hq: 4,
                      }
                    }
                  })
                }}>hq</div>
        </div>
        <div className="mb05em mt05em flex">
          all units
        </div>
        <div className="mb05em mt05em flex">
          <div className="design-button" style={{
                  width: "100px", textAlign: "center"
                }}
                onClick={() => {
                  pushDesignStack(
                    {
                      ...data, metadata: {
                        ...metadata, map_data: {
                          ...metadata.map_data, units: []
                        }
                      }
                    }, setDesignStack)
                  setUnitSelection(s => {
                    return { ...s, update: s.update + 1 }
                  })
                }}>clear</div>
        </div>
        <div className="mb05em mt05em flex">
          <div>
            Units in play
          </div>
          <div className="flex ml05em">
            <input type="checkbox" className="mr05em"
                  name="unit-supply"
                  checked={ unitSelection.filter }
                  onChange={(target) => setUnitSelection(s => {
                    return {
                      ...s, update: s.update + 1, filter: target.target.checked,
                    }
                  })} />
            <label className="design-label flex-fill">filter</label>
          </div>
        </div>
        <table>
          <tbody>
            { metadata.map_data.units.filter(c =>
              !unitSelection.filter || (c.unit.x === unitSelection.data.x &&
                c.unit.f === (unitSelection.player === 1 ? data.player_one : data.player_two))
            ).map((c, i) => {
              return (
                <tr key={i}>
                  <td>
                    <div className="design-button" style={{
                            width: "32px", textAlign: "center"
                          }}
                          onClick={() => {
                            const id = c.unit.id
                            const units = structuredClone(metadata.map_data.units.filter(u =>
                              u.unit.id !== c.unit.id
                            ))
                            pushDesignStack(
                              {
                                ...data, metadata: {
                                  ...metadata, map_data: {
                                    ...metadata.map_data, units
                                  }
                                }
                              }, setDesignStack)
                            setUnitSelection(s => {
                              return { ...s, update: s.update + 1 }
                            })
                          }}>-</div>
                  </td>
                  <td>
                    <div className="design-button" style={{
                            width: "32px", textAlign: "center"
                          }}
                          onClick={() => {
                            const player1 = c.unit.f === data.player_one
                            setUnitSelection(s => {
                              return {
                                ...s, data: {...c.unit, id: "sample" }, update: s.update + 1,
                                player: player1 ? 1 : 2,
                              }
                            })
                          }}>C</div>
                  </td>
                  <td>
                    <div className="design-button" style={{
                            width: "32px", textAlign: "center"
                          }}
                          onClick={() => {
                            const units: UnitDeploy[] = []
                            for (const u of metadata.map_data.units) {
                              if (u.unit.id === c.unit.id) {
                                units.push({
                                  x: u.x, y: u.y, turn: u.turn, unit: {
                                    ...unitSelection.data, id: u.unit.id,
                                  }
                                })
                              } else {
                                units.push(u)
                              }
                            }
                            pushDesignStack(
                              {
                                ...data, metadata: {
                                  ...metadata, map_data: {
                                    ...metadata.map_data, units,
                                  }
                                }
                              }, setDesignStack)
                            setUnitSelection(s => {
                              return { ...s, update: s.update + 1 }
                            })
                          }}>U</div>
                  </td>
                  <td className="pr1em">
                    { c.x },{ c.y }
                  </td>
                  <td className="pr1em">
                    { c.unit.f }
                  </td>
                  <td>
                    { c.unit.n }
                  </td>
                  <td>
                    - { c.unit.x }
                  </td>
                </tr>
              )
            }) }
          </tbody>
        </table>
      </form>
    </div>
  )
}
