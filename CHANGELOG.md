# Changelog

## 0.2.0
- FLOP Operator branding and isolated local state directory.
- Added `tasks` command for the 20-task pool.
- Added persistent per-wallet round-robin task cursor.
- Retry same task after miner failure; advance only after SDK returns a verified session.
- Stop further paid sessions after empty/very short miner response.
- Removed upstream KFA update-check behavior.
