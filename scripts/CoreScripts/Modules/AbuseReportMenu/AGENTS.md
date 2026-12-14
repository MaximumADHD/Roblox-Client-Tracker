# AbuseReportMenu Agent Guidelines

This file applies only to `content/scripts/CoreScripts/Modules/AbuseReportMenu/`.

## Architecture & Guardrails

The active In-Game-Menu (IGM) Report tab lives in `V2/` (`V2/AbuseReportMenu.lua`) and is a thin CoreScripts host over `GenericAbuseReporting.UXFlows.DynamicReportInExpContainer` (Dynamic Report V2).

Read [`generic-abuse-reporting/AGENTS.md`](../../../../../modules/trust-and-safety/generic-abuse-reporting/AGENTS.md) before making changes. All Dynamic Report V2 invariants apply here:

- Align in `#ts-user-behavior-abuse-reporting` or `#ts-user-behavior-oncall` and read [Integrating with Abuse Reports: In-Game-Menu](https://roblox.atlassian.net/wiki/spaces/SAFE/pages/5405606407/Integrating+with+Abuse+Reports+In-Game-Menu) before integrating a partner or non-safety flow into the IGM Report tab.
- Do not bolt custom UI branches, extra tabs, or client-side config mutations onto `AbuseReportMenu` to inject options into the report flow. Pass availability booleans and handoff callbacks into `DynamicReportInExpContainer` so server config drives visibility via caller attributes and `clientAction` handlers.

## Local Structure

- `V2/` - active Dynamic Report V2 IGM host (`AbuseReportMenu.lua`), in-experience data loaders (`inExpChatMessagesLoader`, `inExpVoiceUsersLoader`), and open/close safety signals
- `Hooks/` - shared screenshot capture lifecycle (`useCaptureScreenshotV2`)
- `ReportAnything/` - scene screenshot annotation and highlight-mode UI
- `Components/`, `MenuConfigs/`, `Reducers/` - legacy V1 IGM report menu; do not add new features here unless explicitly maintaining legacy fallback behavior

## Testing

```bash
lest -e AbuseReporting --forceExit true
```
