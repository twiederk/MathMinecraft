# Design

## Context

`Companion.start_following(player)` is shared by the pickup handler and saved Wolf setup. Both companion scenes are physics bodies on the world layer; the player's mask includes that layer, and companions also detect the player layer. The pickup area is a separate `Area2D`. See the proposal and companion delta for the desired behavior.

## Goals / Non-Goals

**Goals:**
- Apply the exception at the common transition into following, including restored followers.
- Keep the change local to the specific companion and player pair.

**Non-Goals:**
- Reorganizing collision layers or changing follower movement, pickup effects, or persistence.

## Decisions

1. Add pair-specific physics collision exceptions when `start_following` is called. Ensure both the player's and the companion's movement ignore the other body, and verify this in physics tests. Shared layers or disabling collision shapes were rejected because they could also disable collisions with walls or other creatures.
2. Leave the pickup area unchanged. Acquisition must still work before the follower transition, and its detection should not depend on altering a global layer.
3. Use the existing level setup path for saved Wolves rather than adding special persistence handling. Allays are picked up in a level and then disappear; existing Allay level-load behavior remains unchanged.

## Risks / Trade-offs

- [One-sided collision filtering may leave one body blocked] -> Exercise movement from both directions in a physics-enabled test.
- [Pickup occurs during an area signal] -> Verify the transition during pickup in the engine and handle any physics-server timing restriction without delaying gameplay unnecessarily.
- [Exception accidentally affects unrelated bodies] -> Test world and other-companion collisions and leave masks and shapes unchanged.

## Migration Plan

Implement and test the shared transition as one runnable phase, then verify pickup and level restoration in a second runnable phase. No save migration is needed; reverting the code restores the previous behavior.
