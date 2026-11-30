import React from "react";
import { ExclamationCircleFill } from "react-bootstrap-icons";
import { Tooltip } from "react-tooltip";

interface CustomTooltipProps {
  text: string,
  id: string,
}

// pass html to the props (so can include line breaks and such)
function CustomTooltip({ text, id }: CustomTooltipProps) {
  return (
    <span>
      <span className="standard-tooltip" data-tooltip-id={id} data-tooltip-content={text}>
        <ExclamationCircleFill />
      </span>
      <Tooltip className="standard-tooltip-popout" id={id}
               style={{ whiteSpace: "pre-wrap", wordBreak: "break-word", maxWidth: "380px" }} />
    </span>
  )
}

export function PasswordTooltip() {
  const text = "we don't enforce any password quality at all but " +
               "you should still choose a unique, secure password " +
               "and if you don't, that's on you"

  return <CustomTooltip text={text} id="password-tt" />
}

export function SignupEmailTooltip () {
  const text = "email will be used to send a verification code to complete signup"

  return <CustomTooltip text={text} id="signup-tt" />
}
