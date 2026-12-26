# Spec Delta

## MODIFIED Requirements

### Requirement: Score entry dialog
The system SHALL, when the game ends with a highscore (game over, run end, or ending via the pause menu), show a dialog with "Dein Punktestand: N" and a name field limited to 10 characters. Submitting (button or Enter) a non-blank name SHALL store the score with the current difficulty and correct answers and open the highscore list; a blank name SHALL be ignored. Without a highscore the game goes to the start screen (or highscore list after a timed run).

#### Scenario: Valid name
- **WHEN** the player enters "Anna" and submits
- **THEN** the score is added with that name and the highscore list is shown

#### Scenario: Empty name
- **WHEN** the player submits a blank name
- **THEN** nothing is stored and the dialog stays open
