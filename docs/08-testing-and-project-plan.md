# 08 · Testing & Project Plan

## 1. Test cases

The game has no unit-test harness (all logic is global state inside iGraphics callbacks). Verification is automated in CI where possible and manual for gameplay.

### 1.1 Automated (CI)
| ID | Check | Tool | Pass criteria |
|---|---|---|---|
| AT-01 | Every asset path in the source exists | `scripts/check-assets.sh` | 0 missing (case-only mismatches are warnings) |
| AT-02 | No warnings in game sources | cppcheck `--enable=warning` | Exit code 0 |
| AT-03 | Debug build links | MSBuild, Win32, `v143` | Build succeeds |
| AT-04 | Release build links | MSBuild, Win32, `v143` | Build succeeds |
| AT-05 | Playable bundle produced | `upload-artifact` | Artifact contains the exe, `GLUT32.DLL` and 4 asset folders |

### 1.2 Manual gameplay
| ID | Steps | Expected result | Req. |
|---|---|---|---|
| TC-01 | Launch the game | Title animation loops, and "Press Enter to Continue" blinks | FR-01 |
| TC-02 | Enter, then hover each menu item | Item text turns white | FR-02 |
| TC-03 | Click HELP, then Back | Help page, then menu | FR-03 |
| TC-04 | Click the speaker icon twice | Music stops, then restarts | FR-04 |
| TC-05 | START → Enter → Space → Enter | Level 1 with fog, and the character at (100, 300) | FR-05, FR-10 |
| TC-06 | Hold D against the right edge | Character stops at the window edge | FR-06 |
| TC-07 | Walk to the fire and press X | Fire disappears and shows in the inventory | FR-08, FR-09, FR-11 |
| TC-08 | Collect Water too, then press Enter on the steam page | Fog clears and the portal appears | FR-12 |
| TC-09 | U then E at the portal | Level map with the indicator moving to Level 2 | FR-13 |
| TC-10 | In Level 2 press X at the dig spot before lighting fire | Nothing happens (no prompt) | BR-01 |
| TC-11 | Walk into the walled area before breaking the wall | Movement refused | FR-19 |
| TC-12 | Complete Fire → Earth → Air → wall → Water | Instruction 6 appears | FR-14–FR-18 |
| TC-13 | X at the gem, then E | Explosion, portal, then level map | FR-20 |
| TC-14 | Throw the rope away from x 530–560 | Rope resets, and the throw can be repeated | FR-22, BR-05 |
| TC-15 | Throw the rope inside the window, then P | Waterfall animates and Water appears | FR-22, FR-23 |
| TC-16 | ↓ at the bottom edge with Water | Map 2 | FR-24 |
| TC-17 | Try to walk above y 277 on map 2 before lava | Character pushed back to y 275 | BR-06 |
| TC-18 | Glass → F → dirt → Enter | Lava appears and plants turn into dead sprites | FR-25, FR-26 |
| TC-19 | Throw lava when the guardian is out of line | Ball flies off screen and can be thrown again | FR-27 |
| TC-20 | Hit the guardian, then Enter at the boat | Ending frames, then the quote on black | FR-27, FR-28 |

## 2. Requirements traceability matrix

| Requirement | Module | Test |
|---|---|---|
| FR-01 | `StartPage.h` | TC-01 |
| FR-02 | `StartPage.h`, `iMain.cpp` | TC-02 |
| FR-03 | `Help.h`, `Credits.h`, `StartPage.h` | TC-03 |
| FR-04 | `StartPage.h` | TC-04 |
| FR-05 | `MainGameStart.h` | TC-05 |
| FR-06 | `iMain.cpp` | TC-06 |
| FR-07 | `charachterplot.h` | TC-06 |
| FR-08 | all feature headers | TC-07 |
| FR-09 | `Inventory.h` | TC-07 |
| FR-10 | `instruction.h` | TC-05, TC-08 |
| FR-11 | `FireIcon.h`, `waterIcon.h` | TC-07 |
| FR-12 | `FogAnimation.h` | TC-08 |
| FR-13 | `levelTwoTransition.h` | TC-09 |
| FR-14 – FR-18 | `level2.h`, `windIcon.h` | TC-10, TC-12 |
| FR-19 | `iMain.cpp` | TC-11 |
| FR-20 | `level2.h` | TC-13 |
| FR-21 – FR-24 | `level3.h` | TC-14, TC-15, TC-16 |
| FR-25, FR-26 | `level3.h` | TC-17, TC-18 |
| FR-27, FR-28 | `level3.h` | TC-19, TC-20 |
| NFR-02 | `PIXEL ALCHEMIST.vcxproj` | AT-03, AT-04 |
| NFR-05 | assets | AT-01, AT-05 |
| NFR-07 | all | AT-01, AT-02 |

## 3. Timeline

The Gantt chart is built from the dates in the repository's git history. Development itself happened before the first upload, so this shows when work reached GitHub, not the whole course schedule.

```mermaid
gantt
    title Pixel Alchemist: repository timeline
    dateFormat YYYY-MM-DD
    axisFormat %d %b
    section First upload
    Initial commit, source and assets (13 commits)   :done, a1, 2025-02-15, 1d
    section Final version
    Re-upload of source, assets and Level 3 (112 commits) :done, b1, 2025-03-15, 1d
    README and screenshots (19 commits)             :done, b2, 2025-03-16, 1d
    README polish (2 commits)                       :done, b3, 2025-03-17, 1d
    section Redesign
    Docs, CI/CD and repo templates                  :active, c1, 2026-12-10, 1d
```

## 4. Known issues found while documenting

These were found by reading the code for this documentation. None of them blocks a normal playthrough.

| # | Issue | Where |
|---|---|---|
| K-01 | The window title is the template default `"Project Title"` | `main()` |
| K-02 | `U` and `E` on Level 1 are not position-checked. Only the prompt is | `iKeyboard` |
| K-03 | `standingCounter` is never reset, so after the first 20 frames the walk animation falls back to the idle sprite on the next frame | `charachterplot.h` |
| K-04 | `iSetTimer(100, TextBlink)` is after `iStart()` and never runs (harmless, because `iDraw` calls `TextBlink`) | `main()` |
| K-05 | `iMouseMove` prints coordinates to the console on every drag | `iMain.cpp` |
| K-06 | The water collection branch in `iKeyboard` is duplicated | `iMain.cpp` |
| K-07 | Walk-right frames are referenced as `right1–4.bmp`, but the files are `Right1–4.bmp` (works on Windows only) | `charachterplot.h` |
| K-08 | `movementBlocking.h` is empty but still included | `iMain.cpp` |

## 5. Future work

- Replace the per-level boolean flags with one `enum` stage per level (see [03 §3](03-game-state-design.md#3-normalisation-note)) to remove redundant states.
- Add save/continue between levels.
- Put the hit boxes in a table instead of inline constants, so levels can be tuned without touching logic.
- Fix K-01 to K-08.
- Port to a maintained library (for example SDL2 or raylib) so the game can build on Linux/macOS, and drop the 1990s `glaux.lib`.
