# Spec Delta

## MODIFIED Requirements

### Requirement: Start menu
The system SHALL offer a start menu titled "Math Minecraft" with the buttons "Spiel starten", difficulty, game mode, "Neuen Character erstellen", "Character wechseln", "Bestenliste" and "Beenden", with the focus on the start button. The character widget SHALL show name, health, damage, armor, wolf and allay counts and portrait of the active character.

#### Scenario: Opening
- **WHEN** the start menu opens
- **THEN** the active character's stats are shown and "Spiel starten" has focus

#### Scenario: Quit
- **WHEN** "Beenden" is pressed
- **THEN** the application closes

### Requirement: Starting a game
The system SHALL reset the session and achievements and start the countdown (timed run only) when "Spiel starten" opens the overworld.

#### Scenario: Classic start
- **WHEN** "Spiel starten" is pressed
- **THEN** score and achievements are reset and the overworld scene loads

### Requirement: Health meter and stats sheet
The system SHALL draw the health meter as a full bar of width hit points × 10 + 2 pixels over an empty bar of width max hit points × 10 + 2 pixels. The in-game stats sheet SHALL show the active character's name above the health meter, "Schaden: N" and "Rüstung: N", and update when the character's stats change.

#### Scenario: Character name in gameplay stats
- **WHEN** a classic game world is active
- **THEN** the active character's name is shown above the health meter in the in-game stats sheet

#### Scenario: Damage taken
- **WHEN** hit points are 3 of 5
- **THEN** the full bar is 32 pixels wide and the empty bar 52 pixels wide

## REMOVED Requirements

### Requirement: Procedural standard character name
**Reason**: The procedural game mode and its dedicated character are being removed.
**Migration**: Players continue with their selected classic character.

#### Scenario: Procedural character is retired
- **WHEN** a game is started from the start menu
- **THEN** no procedural standard character is created
