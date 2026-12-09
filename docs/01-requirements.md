# 01 · Software Requirements Specification

## 1. Problem statement

Pixel Alchemist is a single-player puzzle adventure. A character is lost in a mysterious forest and can only get home by mastering the four classical elements (Fire, Water, Earth and Air) and combining them in the right order. The game was built as the CSE 1200 (Software Development I) project at AUST to practise C/C++ programming, event-driven design and 2D graphics with the iGraphics library.

## 2. Scope

| In scope | Out of scope |
|---|---|
| Title animation, main menu (Start, Back Story, Help, Credits), sound toggle | Save/load, multiple save slots |
| Three levels, each a chain of item and element puzzles | Score, timer, leaderboard (the menu has no leaderboard entry) |
| Keyboard movement with 4-direction sprite animation | Gamepad input, key remapping |
| Inventory screen showing the four collected elements | Multiplayer |
| Full-screen instruction pages that guide the player | Linux/macOS builds (iGraphics uses Win32 timers and `PlaySound`) |
| Ending cutscene and closing quote | |

## 3. Actors

| Actor | Description |
|---|---|
| **Player** | The only human actor. Uses the keyboard to move and interact and the mouse for menus and the inventory chest. |
| **Timer system** | Win32 timers registered through `iSetTimer` that advance animations (fire, water, windmill, title frames, rope, waterfall, ending). |
| **Render loop** | GLUT idle/display callback that calls `iDraw()` every frame. |

## 4. Functional requirements

### Menu and navigation
| ID | Requirement | Source |
|---|---|---|
| FR-01 | The game shall play a 35-frame title animation and blink "Press Enter to Continue" until Enter is pressed. | `StartPage.h` `homepage()`, `aniChange()`, `TextBlink()` |
| FR-02 | The main menu shall offer START, BACK STORY, HELP and CREDITS, highlighting the option under the mouse. | `StartPage.h` `texts()`, `Hover()`; `iMain.cpp` `iPassiveMouseMove()` |
| FR-03 | Back Story, Help and Credits shall each show a full-screen page with a Back button that returns to the menu. | `story()`, `helpp()`, `credits()`, `back()` |
| FR-04 | The player shall be able to toggle looping background music from the menu. | `sound()`, `iMouse()` |
| FR-05 | Selecting START shall show the level map with an animated indicator moving to Level 1. | `MainGameStart.h` `showLevel()`, `updateforOne()` |

### Core gameplay
| ID | Requirement | Source |
|---|---|---|
| FR-06 | The player shall move the character with W/A/S/D in 20 px steps, kept inside the 1025 × 594 window. | `iKeyboard()` |
| FR-07 | The character sprite shall animate in the direction of travel and return to a standing frame when idle. | `charachterplot.h` |
| FR-08 | When the character is close to an interactive object, a prompt (for example "Press X to collect") shall be shown at the bottom of the screen. | every `show*()` / `check*Proximity()` function |
| FR-09 | Clicking the chest icon shall open an inventory that shows which of the four elements have been collected. | `Inventory.h` |
| FR-10 | Instruction pages shall appear at story beats and be dismissed with Enter or Space. | `instruction.h`, `iKeyboard()` |

### Level 1: Foggy forest
| ID | Requirement | Source |
|---|---|---|
| FR-11 | Floating Fire and Water elements shall be collectable with X. | `FireIcon.h`, `waterIcon.h` |
| FR-12 | Collecting both shall show a steam instruction; confirming it shall clear the fog and reveal the portal. | `FogAnimation.h` `checkFogClear()` |
| FR-13 | Near the portal a prompt shall ask the player to press U to unlock and then E to enter Level 2. (The key handlers themselves do not re-check position; see known issues in 08.) | `levelTwoTransition.h` `goTolevel2()` |

### Level 2: Windmill valley
| ID | Requirement | Source |
|---|---|---|
| FR-14 | A matchbox, shovel and axe shall be picked up with P. | `showMatchBox()`, `showShovel()`, `showAxe()` |
| FR-15 | With the matchbox, F at the campfire shall produce Fire. | `lightUpFire()` |
| FR-16 | With the shovel and Fire, X at the dig spot shall produce Earth. | `digging()`, `showDirt()` |
| FR-17 | With Fire and Earth, X at the windmill shall collect Air. | `collectAir()`, `takeAir()` |
| FR-18 | With the axe and Fire, Earth and Air, X at the brick wall shall break it, and P shall then collect Water from the waterfall. | `breakWall()`, `collectWater()` |
| FR-19 | The walled area (x 600–1021, y 398–594) shall block movement until the wall is broken. | `iKeyboard()` movement guards |
| FR-20 | With all four elements, X at the gem shall play an explosion and open a portal; E shall enter Level 3. | `showToBreakgem()`, `updateGemBreakAnimation()`, `showPortal()` |

### Level 3: Lava cliffs
| ID | Requirement | Source |
|---|---|---|
| FR-21 | The player shall pick up an axe (P), cut a tree (X), and then pick up a rope (P). | `showAxee2()`, `cutTree()`, `showRope()` |
| FR-22 | T shall throw the rope upward from the bottom path; it latches only if released between x 530 and 560. Otherwise it resets. | `throwRope()`, `updateRope()` |
| FR-23 | After a successful throw, P shall pull the rope, releasing an animated waterfall and a Water element (X). | `toPull()`, `showPani()` |
| FR-24 | The Down arrow at the bottom edge shall move to the second map. | `nextPage1()`, `iSpecialKeyboard()` |
| FR-25 | On map 2, a glass lens (X) shall let the player light Fire (F). Reaching the dirt pile while holding Water shall collect Earth (X clears the pile). | `showGlass()`, `lightUp()`, `showToPickingEarth()` |
| FR-26 | Combining Fire and Earth shall create lava that kills the seven plant enemies and unblocks the upper area. | `checkForInstruction()`, `showLava()`, `showDead()`, `blockMovement()` |
| FR-27 | On map 3, a guardian shall patrol a rectangle. T shall throw a lava ball that defeats it on contact. | `updateBhut()`, `throwBall()`, `updateBall()` |
| FR-28 | After the guardian is defeated, Enter at the boat shall play a 10-frame ending and show the closing quote. | `takeBoat()`, `ending()`, `blackScreen()` |

## 5. Non-functional requirements

| ID | Category | Requirement |
|---|---|---|
| NFR-01 | Platform | Runs on Windows as a 32-bit (Win32) desktop application. |
| NFR-02 | Toolchain | Builds with the Visual Studio C++ toolchain; the project file targets VS 2013 (`v120`) and CI builds it with the current toolset (`v143`). |
| NFR-03 | Resolution | Fixed 1025 × 594 window. All hit boxes are in window pixels. |
| NFR-04 | Responsiveness | Animations run on timers of 10–1000 ms; the frame is redrawn every GLUT idle cycle. |
| NFR-05 | Portability of assets | All assets are loaded by relative path (`Images//`, `Level3//`, `Animation//`, `Music//`). The executable must run with the repo root as working directory. |
| NFR-06 | Resource limits | iGraphics supports at most 10 timers; the game registers 9 before `iStart()`. |
| NFR-07 | Maintainability | Each feature lives in its own header (fire, water, wind, fog, inventory, levels). CI checks that every referenced asset exists. |
| NFR-08 | Usability | Every interaction is announced on screen with the key to press; instruction pages explain each puzzle. |

## 6. Business (game) rules

| ID | Rule |
|---|---|
| BR-01 | Elements are only obtainable in order. In Level 2: Fire → Earth → Air → Water. Earth needs Fire, Air needs Fire and Earth, and the wall needs all three. |
| BR-02 | Tools are prerequisites, not elements: matchbox for Fire, shovel for Earth, axe for the wall (Level 2); axe → rope (Level 3); glass for Fire (Level 3, map 2). |
| BR-03 | Elements do not carry over between levels. Entering Level 2 resets Fire and Water; entering Level 3 resets all four. |
| BR-04 | A level is complete only when all four elements have been combined into the level's goal (fog cleared, gem broken, guardian defeated). |
| BR-05 | A missed rope throw or lava throw simply resets the projectile. There is no life counter or game-over state in the code. |
| BR-06 | Movement into blocked zones is refused until the matching puzzle is solved (Level 2 wall, Level 3 map 2 plants, Level 3 map 3 water). |
