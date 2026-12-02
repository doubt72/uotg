import React, { Dispatch, SetStateAction } from "react";
import { DesignStack } from "./DesignerMain";

interface DesignerOrderOfBattleTabProps {
  designStack: DesignStack;
  setDesignStack: Dispatch<SetStateAction<DesignStack>>;
}

export default function DesignerOrderOfBattleTab({
  designStack, setDesignStack,
}: DesignerOrderOfBattleTabProps) {
  return (
    <div>
      <form>
        <div className="flex mb1em">
          Nothing
        </div>
      </form>
    </div>
  )
}
