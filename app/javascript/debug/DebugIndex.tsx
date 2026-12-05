import React from "react";
import { Link } from "react-router-dom";

export default function DebugIndex() {
  return (
    <div className="flex">
      <div className="p1em">
        Maps:
        <ul>
          <li><Link to={"/debug/map/0"}>Map 0</Link></li>
        </ul>
      </div>
      <div className="p1em">
        Scenario Statistics:
        <ul>
          <li>
            <Link to={"/debug/stats/scenarios"}>page</Link>&nbsp;
            [ <Link to={"/debug/stats/scenarios-p"}>proto</Link> ]
          </li>
        </ul>
      </div>
      <div className="p1em">
        Units and Markers:
        <ul>
          <li><Link to={"/debug/units"}>all</Link></li>
        </ul>
      </div>
    </div>
  )
}
