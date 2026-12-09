# 02 · Use Cases

## 1. Use case diagram

```mermaid
flowchart LR
    Player(["👤 Player"])
    Timer(["⏱ Timer system"])

    subgraph Game["Pixel Alchemist"]
        direction TB
        UC1(["UC-01 Navigate menu"])
        UC2(["UC-02 Toggle music"])
        UC3(["UC-03 Read back story / help / credits"])
        UC4(["UC-04 Move character"])
        UC5(["UC-05 Pick up tool"])
        UC6(["UC-06 Collect element"])
        UC7(["UC-07 View inventory"])
        UC8(["UC-08 Read instruction page"])
        UC9(["UC-09 Clear the fog (Level 1)"])
        UC10(["UC-10 Break the gem (Level 2)"])
        UC11(["UC-11 Throw rope / lava (Level 3)"])
        UC12(["UC-12 Defeat guardian and escape"])
        UC13(["UC-13 Animate world"])
    end

    Player --- UC1 & UC2 & UC3 & UC4 & UC5 & UC6 & UC7 & UC8
    Player --- UC9 & UC10 & UC11 & UC12
    Timer --- UC13

    UC9 -. "«include»" .-> UC6
    UC10 -. "«include»" .-> UC6
    UC10 -. "«include»" .-> UC5
    UC12 -. "«include»" .-> UC11
    UC6 -. "«extend»" .-> UC8
```

## 2. Actor–use case matrix

| Use case | Player | Timer system | Render loop |
|---|:---:|:---:|:---:|
| UC-01 Navigate menu | ● | | ○ |
| UC-02 Toggle music | ● | | |
| UC-03 Read back story / help / credits | ● | | ○ |
| UC-04 Move character | ● | | ○ |
| UC-05 Pick up tool | ● | | ○ |
| UC-06 Collect element | ● | | ○ |
| UC-07 View inventory | ● | | ○ |
| UC-08 Read instruction page | ● | | ○ |
| UC-09 Clear the fog | ● | | ○ |
| UC-10 Break the gem | ● | ○ | ○ |
| UC-11 Throw rope / lava | ● | ○ | ○ |
| UC-12 Defeat guardian and escape | ● | ○ | ○ |
| UC-13 Animate world | | ● | ○ |

● primary · ○ supporting

## 3. Use case specifications

### UC-04 Move character
| Field | Value |
|---|---|
| Actor | Player |
| Precondition | A level background is active (`_mainGameBG`, `checkFor2` or `level3`), the inventory is closed and no instruction page is open. |
| Main flow | 1. Player presses W, A, S or D. 2. `iKeyboard()` checks the window bounds and any blocked zone. 3. `charX`/`charY` change by 20 px and the matching direction flag is set. 4. `characterPlot()` draws the next frame of that direction. |
| Alternate flow | 2a. The target is inside a blocked zone (Level 2 wall area before `breaked`, Level 3 map 2 above y 277 before lava, Level 3 map 3 water area) → the position is not changed or is reset. |
| Postcondition | The character is at the new position; after about 20 frames without movement the idle sprite is shown. |

### UC-06 Collect element
| Field | Value |
|---|---|
| Actor | Player |
| Precondition | The character is inside the element's hit box and every prerequisite for that element is met (see BR-01, BR-02). |
| Main flow | 1. The system shows a prompt such as "Enter X to Collect". 2. Player presses the indicated key. 3. The matching flag (`fireCollected`, `waterCollected`, `earthCollected`, `windCollected`) becomes true. 4. The sprite disappears and the inventory shows the element. |
| Alternate flow | 1a. A prerequisite is missing → no prompt is shown and the key does nothing. |
| Extension | When the level's set is complete, an instruction page opens (UC-08). |

### UC-09 Clear the fog (Level 1)
| Field | Value |
|---|---|
| Precondition | Level 1 is active and fog is shown. |
| Main flow | 1. Player collects Fire and Water (UC-06). 2. `checkFogClear()` opens instruction 4 ("steam"). 3. Player presses Enter → `fogCleared = true`. 4. The portal appears at (400, 400). 5. Near the portal, U unlocks it and E enters Level 2. |
| Postcondition | Level map shows the indicator moving to Level 2. |

### UC-10 Break the gem (Level 2)
| Field | Value |
|---|---|
| Precondition | All four elements collected in Level 2. |
| Main flow | 1. Player walks to the gem (x 460–590, y 462–560). 2. Presses X → `gemBreaked = true`. 3. Five explosion frames play. 4. The animated green portal appears. 5. Player presses E → level map, then Space and Enter → Level 3. |
| Postcondition | All four element flags are reset, and the character is placed at (100, 100). |

### UC-11 Throw rope / lava (Level 3)
| Field | Value |
|---|---|
| Precondition | Rope: rope picked up, character on the bottom path (`charY == 100`, x 193–811). Lava: map 3, character in the left throw zone. |
| Main flow | 1. Player presses T. 2. The projectile spawns at the character. 3. The timer or frame update moves it (rope +20 px up, lava ball +50 px right). 4. On a hit, the success flag is set (`done` or `killed`). |
| Alternate flow | 4a. Miss → the projectile resets and the player may throw again. |

### UC-12 Defeat guardian and escape
| Field | Value |
|---|---|
| Precondition | Map 3 reached (lava created on map 2). |
| Main flow | 1. The guardian patrols the rectangle x 700–950, y 140–300. 2. Player throws lava (UC-11) and hits it → `killed`. 3. Player walks to the boat (x 783–956, y 297–310) and presses Enter. 4. Ten ending frames play (`ending()` is called from `iDraw()` and from a 5-second timer). 5. The closing quote is shown on a black screen. |

## 4. User stories

| ID | As a… | I want to… | So that… | Covered by |
|---|---|---|---|---|
| US-01 | player | see an animated title and a clear menu | I know how to start | FR-01, FR-02 |
| US-02 | player | read a back story | I understand why the character is lost | FR-03 |
| US-03 | player | be told which key to press near an object | I never guess controls | FR-08 |
| US-04 | player | open an inventory | I can check which elements I still need | FR-09 |
| US-05 | player | get instruction pages at key moments | I don't get stuck on a puzzle | FR-10 |
| US-06 | player | combine elements to change the world (steam clears fog, lava kills plants) | the puzzles feel like alchemy | FR-12, FR-26 |
| US-07 | player | retry a missed throw without penalty | the skill sections stay fun | FR-22, FR-27 |
| US-08 | player | mute the music | I can play quietly | FR-04 |
| US-09 | player | see a proper ending | the journey feels complete | FR-28 |
