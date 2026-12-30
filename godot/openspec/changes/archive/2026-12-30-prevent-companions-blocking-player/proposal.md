# Proposal

## Why

Following companions can obstruct the player's movement. Players should be able to move freely through their own companions without changing the rest of the world's collision behavior.

## What Changes

- Prevent a following Wolf or Allay from physically blocking its player, starting when it becomes a companion.
- Apply the same behavior to saved companions restored as followers when a level starts.
- Preserve pickup detection and collisions with the world and other companions.

Out of scope: changing follower movement, companion effects, persistence, or collisions between unrelated entities.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `companions`: Following companions no longer physically collide with their player.

## Impact

- Shared companion following behavior and its pickup and level-setup paths.
- GUT coverage for collision behavior and existing interactions.
- No new dependencies or player-visible text.
