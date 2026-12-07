import React, { Dispatch, SetStateAction } from "react";
import { DesignStack, pushDesignStack } from "./DesignerMain";

interface DesignerOrderOfBattleTabProps {
  designStack: DesignStack;
  setDesignStack: Dispatch<SetStateAction<DesignStack>>;
}

export default function DesignerOrderOfBattleTab({
  designStack, setDesignStack,
}: DesignerOrderOfBattleTabProps) {
  const data = designStack.data[designStack.index]
  const metadata = data.metadata

  return (
    <div>
      <form>
        <div className="flex">
          tranport
        </div>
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
      </form>
    </div>
  )
}
