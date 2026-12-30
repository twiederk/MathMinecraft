# Tasks

## 1. Pair-specific follower collisions

- [ ] 1.1 Add GUT physics tests for Wolves and Allays covering movement through the player in both directions after following starts, plus unchanged collisions with world bodies and other companions; verify the new follower cases fail before the fix. Each test uses Arrange-Act-Assert with a single act statement.
- [ ] 1.2 Add the pair-specific collision exception at the shared following transition and run the focused GUT tests to verify all cases pass.

## 2. Pickup and restoration integration

- [ ] 2.1 Add GUT coverage that picks up a Wolf and an Allay through their pickup areas, verifies that each starts following without blocking the player, and checks for physics errors during the transition; run the focused tests. Use Arrange-Act-Assert with a single act statement per test.
- [ ] 2.2 Add a GUT level-setup test that restores a saved Wolf and verifies it does not block the player; run the focused test using Arrange-Act-Assert with a single act statement.
- [ ] 2.3 Run the relevant companion tests using the project's existing GUT runner and verify pickup effects and restored follower behavior remain intact.
