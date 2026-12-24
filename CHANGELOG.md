# Changelog

## 0.2.0
- FLOP Operator branding and isolated local state directory.
- Added `tasks` command for the 20-task pool.
- Added persistent per-wallet round-robin task cursor.
- Retry same task after miner failure; advance only after SDK returns a verified session.
- Stop further paid sessions after empty/very short miner response.
- Learn and remember miner minimum escrow requirements when explicitly reported before channel creation.
- Retry the same session with another miner after a minimum escrow refusal without penalizing the refusing miner.
- Avoid unnecessary retry waits when all miners are excluded solely by permanent budget constraints.
- Preserve normal retry behavior for temporary or other miner exclusion reasons.
- Removed upstream KFA update-check behavior.
