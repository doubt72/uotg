import React, { Dispatch, SetStateAction } from "react";
import { DesignStack, pushDesignStack } from "./DesignerMain";
import { factionColorLookup, factionTextLookup } from "../utilities/graphics";

interface DesignerOrderOfBattleTabProps {
  designStack: DesignStack,
  setDesignStack: Dispatch<SetStateAction<DesignStack>>,
}

export default function DesignerOrderOfBattleTab({
  designStack, setDesignStack,
}: DesignerOrderOfBattleTabProps) {
  const data = designStack.data[designStack.index]
  const metadata = data.metadata

  return (
    <div>
      <form>
        <div className="flex mb1em">
          <div style={{width: "100px"}}>
            <label className="design-label">p1 pool</label>
            <input type="text" className="form-input"
              name="p1-transport-pool"
              value={metadata.transport[0].pool}
              onChange={({ target }) => pushDesignStack(
                {
                  ...data, metadata: { ...metadata, transport: [
                    { pool: Number(target.value), range: metadata.transport[0].range },
                    metadata.transport[1],
                  ] }
                }, setDesignStack
              )} />
          </div>
          <div className="ml1em" style={{width: "100px"}}>
            <label className="design-label">p1 range</label>
            <input type="text" className="form-input"
              name="p1-transport-range"
              value={metadata.transport[0].range}
              onChange={({ target }) => pushDesignStack(
                {
                  ...data, metadata: { ...metadata, transport: [
                    { range: Number(target.value), pool: metadata.transport[0].pool },
                    metadata.transport[1],
                  ] }
                }, setDesignStack
              )} />
          </div>
          <div className="ml1em" style={{width: "100px"}}>
            <label className="design-label">p2 pool</label>
            <input type="text" className="form-input"
              name="p2-transport-pool"
              value={metadata.transport[1].pool}
              onChange={({ target }) => pushDesignStack(
                {
                  ...data, metadata: { ...metadata, transport: [
                    metadata.transport[0],
                    { pool: Number(target.value), range: metadata.transport[0].range },
                  ] }
                }, setDesignStack
              )} />
          </div>
          <div className="ml1em" style={{width: "100px"}}>
            <label className="design-label">p2 range</label>
            <input type="text" className="form-input"
              name="p2-transport-range"
              value={metadata.transport[1].range}
              onChange={({ target }) => pushDesignStack(
                {
                  ...data, metadata: { ...metadata, transport: [
                    metadata.transport[0],
                    { range: Number(target.value), pool: metadata.transport[0].pool },
                  ] }
                }, setDesignStack
              )} />
          </div>
        </div>
        <div className="mb05em">
          player 1 formations
        </div>
        { metadata.player_one_formations.map((f, i) => {
          return (
            <div key={`faction-1-${i}`}>
              <div className="flex mb05em">
                <div>
                  <div className="design-button" style={{ marginTop: "2em", width: "32px", textAlign: "center" }}
                        onClick={() => {
                          pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_one_formations: [
                                  ...metadata.player_one_formations.slice(0, i),
                                  ...metadata.player_one_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                        )}}>-</div>
                </div>
                <div className="ml05em" style={{width: "160px"}}>
                  <label className="design-label">name</label>
                  <input type="text" className="form-input"
                    name={`faction-1-${i}-name`}
                    value={metadata.player_one_formations[i].name}
                    onChange={({ target }) => pushDesignStack(
                      {
                        ...data, metadata: {
                          ...metadata, player_one_formations: [
                            ...metadata.player_one_formations.slice(0, i),
                            {
                              ...metadata.player_one_formations[i], name: target.value,
                            },
                            ...metadata.player_one_formations.slice(i + 1),
                          ]
                        }
                      }, setDesignStack
                    )} />
                </div>
                <div className="ml05em" style={{width: "80px"}}>
                  <label className="design-label">color</label>
                  <input type="text" className="form-input"
                    name={`faction-1-${i}-color`}
                    value={metadata.player_one_formations[i].color}
                    onChange={({ target }) => pushDesignStack(
                      {
                        ...data, metadata: {
                          ...metadata, player_one_formations: [
                            ...metadata.player_one_formations.slice(0, i),
                            {
                              ...metadata.player_one_formations[i], color: target.value,
                            },
                            ...metadata.player_one_formations.slice(i + 1),
                          ]
                        }
                      }, setDesignStack
                    )} />
                </div>
                <div className="ml05em" style={{width: "80px"}}>
                  <label className="design-label">text</label>
                  <input type="text" className="form-input"
                    name={`faction-1-${i}-text`}
                    value={metadata.player_one_formations[i].stroke}
                    onChange={({ target }) => pushDesignStack(
                      {
                        ...data, metadata: {
                          ...metadata, player_one_formations: [
                            ...metadata.player_one_formations.slice(0, i),
                            {
                              ...metadata.player_one_formations[i], stroke: target.value,
                            },
                            ...metadata.player_one_formations.slice(i + 1),
                          ]
                        }
                      }, setDesignStack
                    )} />
                </div>
              </div>
              { f.children.map((ff, ii) => {
                return (
                  <div key={`faction-1-${i}-${ii}`} className="mb05em pl1em">
                    <div className="flex mb05em">
                      <div>
                        <div className="design-button" style={{
                                marginTop: "2em", width: "32px", textAlign: "center"
                              }}
                              onClick={() => {
                                pushDesignStack(
                                  {
                                    ...data, metadata: {
                                      ...metadata, player_one_formations: [
                                        ...metadata.player_one_formations.slice(0, i),
                                        { ...metadata.player_one_formations[i], children: [
                                          ...metadata.player_one_formations[i].children.slice(0, ii),
                                          ...metadata.player_one_formations[i].children.slice(ii + 1),
                                        ] },
                                        ...metadata.player_one_formations.slice(i + 1),
                                      ]
                                    }
                                  }, setDesignStack
                              )}}>-</div>
                      </div>
                      <div className="ml05em" style={{width: "160px"}}>
                        <label className="design-label">name</label>
                        <input type="text" className="form-input"
                          name={`faction-1-${i}-${ii}-name`}
                          value={metadata.player_one_formations[i].children[ii].name}
                          onChange={({ target }) => pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_one_formations: [
                                  ...metadata.player_one_formations.slice(0, i),
                                  { ...metadata.player_one_formations[i], children: [
                                    ...metadata.player_one_formations[i].children.slice(0, ii),
                                    {
                                      ...metadata.player_one_formations[i].children[ii], name: target.value,
                                    },
                                    ...metadata.player_one_formations[i].children.slice(ii + 1),
                                  ] },
                                  ...metadata.player_one_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                          )} />
                      </div>
                      <div className="ml05em" style={{width: "80px"}}>
                        <label className="design-label">icon</label>
                        <input type="text" className="form-input"
                          name={`faction-1-${i}-${ii}-color`}
                          value={metadata.player_one_formations[i].children[ii].iconColor}
                          onChange={({ target }) => pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_one_formations: [
                                  ...metadata.player_one_formations.slice(0, i),
                                  { ...metadata.player_one_formations[i], children: [
                                    ...metadata.player_one_formations[i].children.slice(0, ii),
                                    {
                                      ...metadata.player_one_formations[i].children[ii],
                                      iconColor: target.value,
                                    },
                                    ...metadata.player_one_formations[i].children.slice(ii + 1),
                                  ] },
                                  ...metadata.player_one_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                          )} />
                      </div>
                      <div className="ml05em" style={{width: "80px"}}>
                        <label className="design-label">line</label>
                        <input type="text" className="form-input"
                          name={`faction-1-${i}-${ii}-line`}
                          value={metadata.player_one_formations[i].children[ii].iconStroke}
                          onChange={({ target }) => pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_one_formations: [
                                  ...metadata.player_one_formations.slice(0, i),
                                  { ...metadata.player_one_formations[i], children: [
                                    ...metadata.player_one_formations[i].children.slice(0, ii),
                                    {
                                      ...metadata.player_one_formations[i].children[ii],
                                      iconStroke: target.value,
                                    },
                                    ...metadata.player_one_formations[i].children.slice(ii + 1),
                                  ] },
                                  ...metadata.player_one_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                          )} />
                      </div>
                    </div>
                    { ff.children.map((fff, iii) => {
                      return (
                        <div key={`faction-1-${i}-${ii}-${iii}`} className="flex mb05em pl1em">
                          <div>
                            <div className="design-button mt05em" style={{
                                    width: "32px", textAlign: "center"
                                  }}
                                  onClick={() => {
                                    pushDesignStack(
                                      {
                                        ...data, metadata: {
                                          ...metadata, player_one_formations: [
                                            ...metadata.player_one_formations.slice(0, i),
                                            { ...metadata.player_one_formations[i], children: [
                                              ...metadata.player_one_formations[i].children.slice(0, ii),
                                              { ...metadata.player_one_formations[i].children[ii],
                                                children: [
                                                  ...metadata.player_one_formations[i].children[ii].
                                                    children.slice(0, iii),
                                                  ...metadata.player_one_formations[i].children[ii].
                                                    children.slice(iii + 1),
                                                ]
                                              },
                                              ...metadata.player_one_formations[i].children.slice(ii + 1),
                                            ] },
                                            ...metadata.player_one_formations.slice(i + 1),
                                          ]
                                        }
                                      }, setDesignStack
                                  )}}>-</div>
                          </div>
                          <div className="ml05em" style={{width: "160px"}}>
                            <input type="text" className="form-input"
                              name={`faction-1-${i}-${ii}-${iii}-name`}
                              value={metadata.player_one_formations[i].children[ii].children[iii].name}
                              onChange={({ target }) => pushDesignStack(
                                {
                                  ...data, metadata: {
                                    ...metadata, player_one_formations: [
                                      ...metadata.player_one_formations.slice(0, i),
                                      { ...metadata.player_one_formations[i], children: [
                                        ...metadata.player_one_formations[i].children.slice(0, ii),
                                        { ...metadata.player_one_formations[i].children[ii],
                                          children: [
                                            ...metadata.player_one_formations[i].children[ii].
                                              children.slice(0, iii),
                                            {
                                              ...metadata.player_one_formations[i].children[ii].children[iii],
                                              name: target.value,
                                            },
                                            ...metadata.player_one_formations[i].children[ii].
                                              children.slice(iii + 1),
                                          ]
                                        },
                                        ...metadata.player_one_formations[i].children.slice(ii + 1),
                                      ] },
                                      ...metadata.player_one_formations.slice(i + 1),
                                    ]
                                  }
                                }, setDesignStack
                              )} />
                          </div>
                          <div className="ml1em">
                            <svg width={60} height={38} viewBox="0 0 60 38">
                              <path d="M 0 0 h 60 v 38 h -60 z"
                                    style={{ fill: metadata.player_one_formations[i].color }} />
                              <path d="M 4 4 h 30 v 30 h -30 z M 4 4 l 30 30 M 4 36 l 30 -30"
                                    style={{
                                      fill: metadata.player_one_formations[i].children[ii].iconColor,
                                      stroke: metadata.player_one_formations[i].children[ii].iconStroke,
                                      strokeWidth: 1.5,
                                    }} />
                              <text x="46" y="28" textAnchor="middle" fontSize={24}
                                    style={{ fill: metadata.player_one_formations[i].stroke }}
                                    fontFamily="'Google Sans Code', monospace" >6</text>
                            </svg>
                          </div>
                        </div>
                      )
                    }) }
                    <div className="flex mb05em pl1em">
                      <div className="design-button" style={{ width: "32px", textAlign: "center" }}
                            onClick={() => {
                              const d = [...metadata.description, ""]
                                pushDesignStack(
                                  {
                                    ...data, metadata: {
                                      ...metadata, player_one_formations: [
                                        ...metadata.player_one_formations.slice(0, i),
                                        { ...metadata.player_one_formations[i], children: [
                                          ...metadata.player_one_formations[i].children.slice(0, ii),
                                          { ...metadata.player_one_formations[i].children[ii],
                                            children: [
                                              ...metadata.player_one_formations[i].children[ii].children,
                                              {
                                                name: `formation ${
                                                  metadata.player_one_formations[i].children[ii].
                                                    children.length + 1
                                                }`,
                                                children: [],
                                              }
                                            ]
                                          },
                                          ...metadata.player_one_formations[i].children.slice(ii + 1),
                                        ] },
                                        ...metadata.player_one_formations.slice(i + 1),
                                      ]
                                    }
                                  }, setDesignStack
                              )}}>+</div>
                      <div className="ml05em">add sub-formation</div>
                    </div>
                  </div>
                )
              }) }
              <div className="flex mb05em pl1em">
                <div className="design-button" style={{ width: "32px", textAlign: "center" }}
                      onClick={() => {
                        const d = [...metadata.description, ""]
                          pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_one_formations: [
                                  ...metadata.player_one_formations.slice(0, i),
                                  { ...metadata.player_one_formations[i], children: [
                                    ...metadata.player_one_formations[i].children, {
                                      name: `parent ${
                                        metadata.player_one_formations[i].children.length + 1
                                      }`, children: [],
                                      iconColor: factionColorLookup(data.player_one),
                                      iconStroke: factionTextLookup(data.player_one),
                                    }
                                  ] },
                                  ...metadata.player_one_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                      )}}>+</div>
                <div className="ml05em">add sub-formation</div>
              </div>
            </div>
          )
        }) }
        <div className="flex mb1em">
          <div className="design-button" style={{ width: "32px", textAlign: "center" }}
                onClick={() => {
                  const d = [...metadata.description, ""]
                  pushDesignStack(
                    { ...data, metadata: { ...metadata, player_one_formations: [
                      ...metadata.player_one_formations, {
                        name: `top ${metadata.player_one_formations.length + 1}`, children: [],
                        color: factionColorLookup(data.player_one),
                        stroke: factionTextLookup(data.player_one),
                      }
                    ] } }, setDesignStack
                )}}>+</div>
          <div className="ml05em">add formation</div>
        </div>
        <div className="mb05em">
          player 2 formation
        </div>
        { metadata.player_two_formations.map((f, i) => {
          return (
            <div key={`faction-2-${i}`}>
              <div className="flex mb05em">
                <div>
                  <div className="design-button" style={{ marginTop: "2em", width: "32px", textAlign: "center" }}
                        onClick={() => {
                          pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_two_formations: [
                                  ...metadata.player_two_formations.slice(0, i),
                                  ...metadata.player_two_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                        )}}>-</div>
                </div>
                <div className="ml05em" style={{width: "160px"}}>
                  <label className="design-label">name</label>
                  <input type="text" className="form-input"
                    name={`faction-2-${i}-name`}
                    value={metadata.player_two_formations[i].name}
                    onChange={({ target }) => pushDesignStack(
                      {
                        ...data, metadata: {
                          ...metadata, player_two_formations: [
                            ...metadata.player_two_formations.slice(0, i),
                            {
                              ...metadata.player_two_formations[i], name: target.value,
                            },
                            ...metadata.player_two_formations.slice(i + 1),
                          ]
                        }
                      }, setDesignStack
                    )} />
                </div>
                <div className="ml05em" style={{width: "80px"}}>
                  <label className="design-label">color</label>
                  <input type="text" className="form-input"
                    name={`faction-2-${i}-color`}
                    value={metadata.player_two_formations[i].color}
                    onChange={({ target }) => pushDesignStack(
                      {
                        ...data, metadata: {
                          ...metadata, player_two_formations: [
                            ...metadata.player_two_formations.slice(0, i),
                            {
                              ...metadata.player_two_formations[i], color: target.value,
                            },
                            ...metadata.player_two_formations.slice(i + 1),
                          ]
                        }
                      }, setDesignStack
                    )} />
                </div>
                <div className="ml05em" style={{width: "80px"}}>
                  <label className="design-label">text</label>
                  <input type="text" className="form-input"
                    name={`faction-2-${i}-text`}
                    value={metadata.player_two_formations[i].stroke}
                    onChange={({ target }) => pushDesignStack(
                      {
                        ...data, metadata: {
                          ...metadata, player_two_formations: [
                            ...metadata.player_two_formations.slice(0, i),
                            {
                              ...metadata.player_two_formations[i], stroke: target.value,
                            },
                            ...metadata.player_two_formations.slice(i + 1),
                          ]
                        }
                      }, setDesignStack
                    )} />
                </div>
              </div>
              { f.children.map((ff, ii) => {
                return (
                  <div key={`faction-2-${i}-${ii}`} className="mb05em pl1em">
                    <div className="flex mb05em">
                      <div>
                        <div className="design-button" style={{
                                marginTop: "2em", width: "32px", textAlign: "center"
                              }}
                              onClick={() => {
                                pushDesignStack(
                                  {
                                    ...data, metadata: {
                                      ...metadata, player_two_formations: [
                                        ...metadata.player_two_formations.slice(0, i),
                                        { ...metadata.player_two_formations[i], children: [
                                          ...metadata.player_two_formations[i].children.slice(0, ii),
                                          ...metadata.player_two_formations[i].children.slice(ii + 1),
                                        ] },
                                        ...metadata.player_two_formations.slice(i + 1),
                                      ]
                                    }
                                  }, setDesignStack
                              )}}>-</div>
                      </div>
                      <div className="ml05em" style={{width: "160px"}}>
                        <label className="design-label">name</label>
                        <input type="text" className="form-input"
                          name={`faction-2-${i}-${ii}-name`}
                          value={metadata.player_two_formations[i].children[ii].name}
                          onChange={({ target }) => pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_two_formations: [
                                  ...metadata.player_two_formations.slice(0, i),
                                  { ...metadata.player_two_formations[i], children: [
                                    ...metadata.player_two_formations[i].children.slice(0, ii),
                                    {
                                      ...metadata.player_two_formations[i].children[ii], name: target.value,
                                    },
                                    ...metadata.player_two_formations[i].children.slice(ii + 1),
                                  ] },
                                  ...metadata.player_two_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                          )} />
                      </div>
                      <div className="ml05em" style={{width: "80px"}}>
                        <label className="design-label">icon</label>
                        <input type="text" className="form-input"
                          name={`faction-2-${i}-${ii}-color`}
                          value={metadata.player_two_formations[i].children[ii].iconColor}
                          onChange={({ target }) => pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_two_formations: [
                                  ...metadata.player_two_formations.slice(0, i),
                                  { ...metadata.player_two_formations[i], children: [
                                    ...metadata.player_two_formations[i].children.slice(0, ii),
                                    {
                                      ...metadata.player_two_formations[i].children[ii],
                                      iconColor: target.value,
                                    },
                                    ...metadata.player_two_formations[i].children.slice(ii + 1),
                                  ] },
                                  ...metadata.player_two_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                          )} />
                      </div>
                      <div className="ml05em" style={{width: "80px"}}>
                        <label className="design-label">line</label>
                        <input type="text" className="form-input"
                          name={`faction-2-${i}-${ii}-line`}
                          value={metadata.player_two_formations[i].children[ii].iconStroke}
                          onChange={({ target }) => pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_two_formations: [
                                  ...metadata.player_two_formations.slice(0, i),
                                  { ...metadata.player_two_formations[i], children: [
                                    ...metadata.player_two_formations[i].children.slice(0, ii),
                                    {
                                      ...metadata.player_two_formations[i].children[ii],
                                      iconStroke: target.value,
                                    },
                                    ...metadata.player_two_formations[i].children.slice(ii + 1),
                                  ] },
                                  ...metadata.player_two_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                          )} />
                      </div>
                    </div>
                    { ff.children.map((fff, iii) => {
                      return (
                        <div key={`faction-2-${i}-${ii}-${iii}`} className="flex mb05em pl1em">
                          <div>
                            <div className="design-button mt05em" style={{
                                    width: "32px", textAlign: "center"
                                  }}
                                  onClick={() => {
                                    pushDesignStack(
                                      {
                                        ...data, metadata: {
                                          ...metadata, player_two_formations: [
                                            ...metadata.player_two_formations.slice(0, i),
                                            { ...metadata.player_two_formations[i], children: [
                                              ...metadata.player_two_formations[i].children.slice(0, ii),
                                              { ...metadata.player_two_formations[i].children[ii],
                                                children: [
                                                  ...metadata.player_two_formations[i].children[ii].
                                                    children.slice(0, iii),
                                                  ...metadata.player_two_formations[i].children[ii].
                                                    children.slice(iii + 1),
                                                ]
                                              },
                                              ...metadata.player_two_formations[i].children.slice(ii + 1),
                                            ] },
                                            ...metadata.player_two_formations.slice(i + 1),
                                          ]
                                        }
                                      }, setDesignStack
                                  )}}>-</div>
                          </div>
                          <div className="ml05em" style={{width: "160px"}}>
                            <input type="text" className="form-input"
                              name={`faction-2-${i}-${ii}-${iii}-name`}
                              value={metadata.player_two_formations[i].children[ii].children[iii].name}
                              onChange={({ target }) => pushDesignStack(
                                {
                                  ...data, metadata: {
                                    ...metadata, player_two_formations: [
                                      ...metadata.player_two_formations.slice(0, i),
                                      { ...metadata.player_two_formations[i], children: [
                                        ...metadata.player_two_formations[i].children.slice(0, ii),
                                        { ...metadata.player_two_formations[i].children[ii],
                                          children: [
                                            ...metadata.player_two_formations[i].children[ii].
                                              children.slice(0, iii),
                                            {
                                              ...metadata.player_two_formations[i].children[ii].children[iii],
                                              name: target.value,
                                            },
                                            ...metadata.player_two_formations[i].children[ii].
                                              children.slice(iii + 1),
                                          ]
                                        },
                                        ...metadata.player_two_formations[i].children.slice(ii + 1),
                                      ] },
                                      ...metadata.player_two_formations.slice(i + 1),
                                    ]
                                  }
                                }, setDesignStack
                              )} />
                          </div>
                          <div className="ml1em">
                            <svg width={60} height={38} viewBox="0 0 60 38">
                              <path d="M 0 0 h 60 v 38 h -60 z"
                                    style={{ fill: metadata.player_two_formations[i].color }} />
                              <path d="M 4 4 h 30 v 30 h -30 z M 4 4 l 30 30 M 4 36 l 30 -30"
                                    style={{
                                      fill: metadata.player_two_formations[i].children[ii].iconColor,
                                      stroke: metadata.player_two_formations[i].children[ii].iconStroke,
                                      strokeWidth: 1.5,
                                    }} />
                              <text x="46" y="28" textAnchor="middle" fontSize={24}
                                    style={{ fill: metadata.player_two_formations[i].stroke }}
                                    fontFamily="'Google Sans Code', monospace" >6</text>
                            </svg>
                          </div>
                        </div>
                      )
                    }) }
                    <div className="flex mb05em pl1em">
                      <div className="design-button" style={{ width: "32px", textAlign: "center" }}
                            onClick={() => {
                              const d = [...metadata.description, ""]
                                pushDesignStack(
                                  {
                                    ...data, metadata: {
                                      ...metadata, player_two_formations: [
                                        ...metadata.player_two_formations.slice(0, i),
                                        { ...metadata.player_two_formations[i], children: [
                                          ...metadata.player_two_formations[i].children.slice(0, ii),
                                          { ...metadata.player_two_formations[i].children[ii],
                                            children: [
                                              ...metadata.player_two_formations[i].children[ii].children,
                                              {
                                                name: `formation ${
                                                  metadata.player_two_formations[i].children[ii].
                                                    children.length + 1
                                                }`,
                                                children: [],
                                              }
                                            ]
                                          },
                                          ...metadata.player_two_formations[i].children.slice(ii + 1),
                                        ] },
                                        ...metadata.player_two_formations.slice(i + 1),
                                      ]
                                    }
                                  }, setDesignStack
                              )}}>+</div>
                      <div className="ml05em">add sub-formation</div>
                    </div>
                  </div>
                )
              }) }
              <div className="flex mb05em pl1em">
                <div className="design-button" style={{ width: "32px", textAlign: "center" }}
                      onClick={() => {
                        const d = [...metadata.description, ""]
                          pushDesignStack(
                            {
                              ...data, metadata: {
                                ...metadata, player_two_formations: [
                                  ...metadata.player_two_formations.slice(0, i),
                                  { ...metadata.player_two_formations[i], children: [
                                    ...metadata.player_two_formations[i].children, {
                                      name: `parent ${
                                        metadata.player_two_formations[i].children.length + 1
                                      }`, children: [],
                                      iconColor: factionColorLookup(data.player_two),
                                      iconStroke: factionTextLookup(data.player_two),
                                    }
                                  ] },
                                  ...metadata.player_two_formations.slice(i + 1),
                                ]
                              }
                            }, setDesignStack
                      )}}>+</div>
                <div className="ml05em">add sub-formation</div>
              </div>
            </div>
          )
        }) }
        <div className="flex mb1em">
          <div className="design-button" style={{ width: "32px", textAlign: "center" }}
                onClick={() => {
                  const d = [...metadata.description, ""]
                  pushDesignStack(
                    { ...data, metadata: { ...metadata, player_two_formations: [
                      ...metadata.player_two_formations, {
                        name: `top ${metadata.player_two_formations.length + 1}`, children: [],
                        color: factionColorLookup(data.player_two),
                        stroke: factionTextLookup(data.player_two),
                      }
                    ] } }, setDesignStack
                )}}>+</div>
          <div className="ml05em">add formation</div>
        </div>
      </form>
    </div>
  )
}
