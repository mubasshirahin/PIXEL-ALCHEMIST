# 07 · Controls & Engine Reference

Pixel Alchemist has no HTTP API. Its "API" is the set of input events the game accepts. This page lists every binding in `iMain.cpp` with its context, its preconditions and its effect, followed by the engine calls and assets each part uses.

## 1. Global controls

| Input | Context | Effect | Code |
|---|---|---|---|
| `Enter` | Title screen | Opens the main menu | `iKeyboard` `'\r'` |
| Mouse hover | Main menu | Highlights START / BACK STORY / HELP / CREDITS in white | `iPassiveMouseMove`, `Hover()` |
| Left click START | Main menu (x 364–730, y 372–416) | Shows the level map | `iMouse` |
| Left click BACK STORY / HELP / CREDITS | Main menu | Opens the matching full-screen page | `iMouse` |
| Left click Back | Info page (x 900–960, y 500–560) | Returns to the menu | `iMouse` |
| Left click speaker | Main menu (x 945–1006, y 19–77) | Toggles music | `iMouse` → `sound()` |
| Left click chest | In game (x 15–55, y 12–40) | Opens or closes the inventory | `iMouse` |
| `W` `A` `S` `D` | In game | Moves 20 px. Clamped to the window and blocked zones | `iKeyboard` |

## 2. Progression keys

| Key | Precondition | Effect |
|---|---|---|
| `Enter` | Level map showing | Instruction 1 |
| `Space` | Instruction 1 | Instruction 2 |
| `Enter` | Instruction 2 | Starts Level 1 |
| `Enter` | Instruction 4 (steam) | Clears the fog |
| `Enter` | `level2` set (map after Level 1) | Instruction 3 |
| `Space` | Instruction 3 | Instruction 5 |
| `Enter` | Instruction 5 | Starts Level 2 and resets Fire and Water |
| `Space` | Instruction 6 (all four) | Dismisses it |
| `Space` | Level map after the gem | Instruction 7 |
| `Enter` | Instruction 7 | Starts Level 3 at (100, 100) and resets all elements |
| `Enter` | Instruction 8 / 9 / 10 / 11 | Dismisses it. Instruction 11 also triggers the lava |

## 3. Level actions

### Level 1
| Key | Where | Requires | Effect |
|---|---|---|---|
| `X` | Within 50 px of the fire (817, 295) | none | `fireCollected` |
| `X` | Within 50 px of the water drop (100, 100) | none | `waterCollected` |
| `U` | Prompt shown near the portal (x 450–600, y 450–600) | none | `_open`. The portal turns green |
| `E` | after `U` | `_open` | Level map, then Level 2 (character to 228, 348) |

### Level 2
| Key | Where (hit box) | Requires | Effect |
|---|---|---|---|
| `P` | Matchbox (x 76–155, y 390–450) | none | `pickedmatchBox` |
| `P` | Shovel (x 254–340, y 460–525) | none | `pickedShovel` |
| `P` | Axe (x 530–570, y 0–100) | none | `pickedAxe` |
| `F` | Campfire (x 100–200, y 100–200) | matchbox | Fire, instruction 8, background changes |
| `X` | Dig spot (x 254–340, y 460–525) | shovel, Fire | Earth, dirt pile, instruction 9 |
| `X` | Windmill (x 730–840, y 90–180) | Fire, Earth | Air, instruction 10 |
| `X` | Brick wall (x 651–905, y 327–395) | axe, Fire, Earth, Air | `breaked`. The wall zone opens |
| `P` | Broken wall | `breaked`, Fire, Air, Earth | Water |
| `X` | Gem (x 460–590, y 462–560) | all four | Explosion, then portal |
| `E` | Gem / portal | `gemBreaked` | Level map, then Level 3 |

### Level 3
| Key | Where | Requires | Effect |
|---|---|---|---|
| `P` | Axe (x 530–570, y 0–100) | none | `pickedAxee2` |
| `X` | Tree (x 800–860, y 0–120) | axe | `cutted` |
| `P` | Rope (x 230–300, y 348–384) | tree cut | `pickedRope` |
| `T` | Bottom path (`charY == 100`, x 193–811) | rope | Rope flies up. Latches if x is 530–560 |
| `P` | anywhere | rope latched | `pullDone`. The waterfall animates |
| `X` | Pool (x 219–264, y 106–148) | `pullDone` | Water |
| `↓` | Bottom edge (x 400–800, y 0–30) | Water | Map 2 at (204, 217) |
| `X` | Glass (x 864–948, y 188–256) | map 2 | `pickedGlass` |
| `F` | Fire spot (x 300–400, y 30–80) | glass | Fire |
| `X` | Dirt pile (x 638–756, y 26–160) | Water | Earth (collected on arrival, X hides the pile) |
| walk north | x 400–650, y > 550 | lava created | Map 3 at (200, 500) |
| `T` | Throw zone (x 0–267, y 225–395) | map 3 | Lava ball flies right at 50 px/frame |
| `Enter` | Boat (x 783–956, y 297–310) | guardian defeated | Ending |

## 4. Engine calls used

| iGraphics function | Used for |
|---|---|
| `iInitialize(1025, 594, "Project Title")` | Creates the window |
| `iSetTimer(ms, fn)` | 9 animation timers (see [06](06-architecture.md#3-runtime-and-deployment)) |
| `iShowBMP(x, y, file)` | Opaque full-screen backgrounds and pages |
| `iShowBMP2(x, y, file, 0)` | Sprites with black (0) as the transparent colour |
| `iText(x, y, str, font)` | Prompts and menu labels (`GLUT_BITMAP_TIMES_ROMAN_24`, `GLUT_BITMAP_9_BY_15`) |
| `iSetColor(r, g, b)` | Text colour and the ending screen |
| `iFilledRectangle(...)` | Black background for the closing quote |
| `iClear()` | Start of every frame |
| `PlaySound(file, NULL, SND_LOOP \| SND_ASYNC)` | Background music (WinMM) |
