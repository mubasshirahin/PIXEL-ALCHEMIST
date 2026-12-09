# 03 · Game State & Data Design

Pixel Alchemist has **no database and no save file**. All state lives in global variables declared in the game headers and is lost when the window closes. This document plays the role a database design would play in a data-driven app: it models the entities the code works with, lists every state variable, and catalogues the assets.

## 1. Conceptual model

The code does not define these as structs. The model below groups the global flags and coordinates into the concepts they represent.

```mermaid
erDiagram
    GAME ||--|{ SCREEN : "shows one at a time"
    GAME ||--|{ LEVEL : "has 3"
    LEVEL ||--|{ SCENE : "has background states"
    LEVEL ||--|{ INTERACTABLE : "places"
    LEVEL ||--|| GOAL : "ends with"
    INTERACTABLE }o--o{ ELEMENT : "yields"
    INTERACTABLE }o--o{ TOOL : "requires"
    PLAYER ||--|| INVENTORY : "owns"
    INVENTORY ||--|{ ELEMENT : "tracks 4"
    PLAYER }o--|| LEVEL : "is in"
    LEVEL ||--o{ ENEMY : "may contain"
    INSTRUCTION }o--|| LEVEL : "explains"

    GAME {
        bool _sound
        int z "title frame 0-34"
    }
    SCREEN {
        string name "title, menu, story, help, credits, level map"
        bool visible
    }
    LEVEL {
        int number "1-3"
        bool active "level1, level2BG, level3"
    }
    SCENE {
        string bmp "background file"
        string condition "flags that select it"
    }
    INTERACTABLE {
        int x
        int y
        string hitbox "x/y range"
        char key "X, P, F, T, U, E, Enter"
    }
    ELEMENT {
        string kind "Fire, Water, Earth, Air"
        bool collected
    }
    TOOL {
        string kind "matchbox, shovel, axe, rope, glass"
        bool picked
    }
    PLAYER {
        int charX
        int charY
        string facing "up, down, left, right"
    }
    INVENTORY {
        bool _inventory "open"
    }
    ENEMY {
        string kind "plant, guardian"
        bool defeated
    }
    GOAL {
        string kind "fog cleared, gem broken, boat taken"
    }
    INSTRUCTION {
        int number "1-11"
        bool visible
    }
```

### Cardinalities

| Relationship | Cardinality | Meaning in code |
|---|---|---|
| GAME → SCREEN | 1 : N | Only one full-screen page is drawn on top at a time; flags such as `_menuOptions`, `_help`, `_credit`, `_story` select it. |
| LEVEL → SCENE | 1 : N | Level 2 has 4 backgrounds (`level2_1`–`level2_4`), and Level 3 has 3 static and 1 animated plus 2 extra maps. |
| INVENTORY → ELEMENT | 1 : 4 | Exactly four booleans: `fireCollected`, `waterCollected`, `earthCollected`, `windCollected`. |
| INTERACTABLE ↔ TOOL | M : N | For example, the wall needs the axe, and Fire on map 2 needs the glass. |
| LEVEL → ENEMY | 1 : 0..N | Level 3 has 7 plant sprites and 1 guardian. Levels 1 and 2 have none. |

## 2. State variable dictionary

### 2.1 Screen and navigation (`StartPage.h`, `MainGameStart.h`)
| Variable | Type | Initial | Meaning |
|---|---|---|---|
| `_gameNamePage` | bool | true | Title animation is showing |
| `_menuOptions` | bool | false | Main menu background is showing |
| `_menuOptionsTexts` | bool | false | Menu labels are drawn |
| `isHovering1..4` | bool | false | Mouse is over START / BACK STORY / HELP / CREDITS |
| `_story`, `_help`, `_credit` | bool | false | Full-screen info pages |
| `_backHover` | bool | false | Mouse over the Back button |
| `_sound` | bool | true | Background music is looping |
| `_start` | bool | false | START was clicked |
| `_levelPage` | bool | false | Level map with indicator is showing |
| `idx1`, `idx2` | int | -10, 400 | Level-map indicator position |
| `z` | int | 0 | Title animation frame (0–34) |

### 2.2 Player (`MainGameStart.h`, `charachterplot.h`)
| Variable | Type | Initial | Meaning |
|---|---|---|---|
| `charX`, `charY` | int | 100, 300 | Character position (bottom-left of the sprite) |
| `upMovement` … `rightMovement` | bool | false | Current facing / animation direction |
| `i` | int | 0 | Walk-cycle frame (0–3) |
| `standingCounter` | int | 0 | Frames counted for the idle check |

### 2.3 Elements and inventory (`FireIcon.h`, `waterIcon.h`, `windIcon.h`, `level2.h`, `Inventory.h`)
| Variable | Type | Set when |
|---|---|---|
| `fireCollected` | bool | X at the Level 1 fire, F at the campfire (L2), or lens fire lit (L3 map 2) |
| `waterCollected` | bool | X at the Level 1 drop, P at the broken wall (L2), or X at the waterfall pool (L3) |
| `earthCollected` | bool | Dig done (L2), or near the dirt pile with water (L3 map 2) |
| `windCollected` | bool | Air taken at the windmill (L2) |
| `_inventory` | bool | Chest icon clicked (toggle) |

### 2.4 Level progress
| Level | Variables |
|---|---|
| 1 | `level1`, `_mainGameBG`, `fogCleared`, `showed4`, `_open`, `temp1` |
| 2 | `level2`, `level2BG`, `checkFor2`, `pickedmatchBox`, `pickedShovel`, `pickedAxe`, `fireIcon`, `digDone`, `pickedAir`, `breaked`, `nearWall`, `gemBreaked`, `pressedBreak`, `portalVisible`, `entered`, `showeddd` |
| 3 | `level3`, `pickedAxee2`, `cutted`, `pickedRope`, `isThrowing`, `ropeidx1/2`, `done`, `pullDone`, `moved`, `readyToMove2`, `map2`, `pickedGlass`, `lightUpFire2`, `pickingDirt2`, `showOneTime`, `lavaOn`, `map3`, `bhutX/Y`, `goRight/Down/Left/Up`, `isThrowing2`, `ballidx1/2`, `killed`, `collision`, `took`, `dd`, `ok` |

### 2.5 Instructions (`instruction.h`)
`_instruction1` … `_instruction11`: each shows one full-screen BMP (`Images/instructionN.bmp`). While any is true, the character is hidden.

| # | Shown when | Dismissed by |
|---|---|---|
| 1 | Enter on the level map (start) | Space |
| 2 | After 1 | Enter → Level 1 starts |
| 3 | Enter on the level map (Level 2) | Space |
| 4 | Fire + Water in Level 1 | Enter → fog clears |
| 5 | After 3 | Enter → Level 2 starts |
| 6 | All four elements in Level 2 | Space |
| 7 | Space on the level map after the gem | Enter → Level 3 starts |
| 8 | Fire lit at the campfire | Enter |
| 9 | Dig done | Enter |
| 10 | Air collected | Enter |
| 11 | Fire + Earth on Level 3 map 2 | Enter → lava appears |

## 3. Normalisation note

Because there is no relational store, normal forms don't apply directly. The equivalent design concern is **redundant state**. For example, `fireIcon` and `fireCollected` both track Level 2 fire, and `gemBreaked` / `pressedBreak` / `portalVisible` overlap. Collapsing these into one `enum LevelStage` per level is listed under future work in [08](08-testing-and-project-plan.md#5-future-work).

## 4. Asset catalogue

| Folder | Files | Used for |
|---|---|---|
| `Animation/` | `ani1`–`ani35.bmp`, `levelMap.bmp` | Title screen animation |
| `Images/` | 130+ BMPs | Menu, backgrounds, character walk cycles, element and tool sprites, instruction pages, inventory, portal, explosion, windmill, waterfall |
| `Level3/` | Backgrounds, `enemy1–5`, `lava1–10`, `end1–10`, `bhut.bmp`, `dead.bmp` | Level 3 maps, plant enemies, lava, guardian, ending |
| `Music/` | `bg.wav` | Looping background music via `PlaySound` |
| `docs/screenshots/` | `ss-01`–`ss-12.jpg` | README and documentation only |

The CI job **Asset references** (`scripts/check-assets.sh`) checks that all 168 unique paths in the source exist. It currently warns about four case-only mismatches (`Images//right1–4.bmp` in code vs `Images/Right1–4.bmp` on disk). These work on Windows, which is case-insensitive.

## 5. Coordinate system

- Window: **1025 × 594** px (`iInitialize(1025, 594, ...)`).
- Origin (0, 0) is the **bottom-left** corner (OpenGL convention); y grows upward.
- Every hit box in the code is an axis-aligned rectangle tested against `charX`/`charY`, for example `charX > 460 && charX < 590 && charY > 462 && charY < 560` for the gem.
- Sprites are drawn with `iShowBMP2(x, y, file, 0)`, where `0` (black) is the transparent colour.
