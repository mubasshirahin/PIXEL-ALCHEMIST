# 05 · Data Flow Diagrams

Data stores here are in-memory groups of global variables (see [03](03-game-state-design.md)) plus the asset folders on disk. Nothing is written back to disk.

## 1. Level 0: context diagram

```mermaid
flowchart LR
    Player(["Player"])
    Disk[("Asset files<br/>Images/ Level3/ Animation/ Music/")]
    Screen(["Display"])
    Speakers(["Speakers"])
    P0(("0<br/>Pixel Alchemist"))

    Player -- "key presses, mouse clicks, mouse position" --> P0
    Disk -- "BMP frames, bg.wav" --> P0
    P0 -- "rendered frame 1025×594" --> Screen
    P0 -- "looping music" --> Speakers
    P0 -- "prompts, instruction pages, ending" --> Player
```

## 2. Level 1: main processes

```mermaid
flowchart TB
    Player(["Player"])
    Screen(["Display"])
    Disk[("D1 Asset files")]
    S1[("D2 Screen flags")]
    S2[("D3 Player position")]
    S3[("D4 Element & tool flags")]
    S4[("D5 Level progress flags")]
    S5[("D6 Animation counters")]

    P1(("1.0<br/>Handle input"))
    P2(("2.0<br/>Update world"))
    P3(("3.0<br/>Resolve interactions"))
    P4(("4.0<br/>Render frame"))
    P5(("5.0<br/>Play audio"))

    Player -- "keys" --> P1
    Player -- "mouse" --> P1
    P1 -- "menu choice, back" --> S1
    P1 -- "WASD moves" --> S2
    P1 -- "action key" --> P3
    S2 -- "charX, charY" --> P3
    S3 -- "prerequisites" --> P3
    P3 -- "collected / picked" --> S3
    P3 -- "goal reached" --> S4
    P2 -- "frame indices, projectile, guardian" --> S5
    S4 -- "active level" --> P2
    S1 --> P4
    S2 --> P4
    S3 --> P4
    S4 --> P4
    S5 --> P4
    Disk -- "BMP files" --> P4
    P4 -- "frame" --> Screen
    S1 -- "_sound" --> P5
    Disk -- "bg.wav" --> P5
```

| Process | Implemented by |
|---|---|
| 1.0 Handle input | `iKeyboard`, `iSpecialKeyboard`, `iMouse`, `iPassiveMouseMove` |
| 2.0 Update world | Timer callbacks (`updateFireAnimation`, `updateWaterMovement`, `updateWindmillAnimation`, `aniChange`, `updateforOne`, `updateRope`, `updateBackgroundAnimation`, `ending`) and per-frame updates in `iDraw` (`updateBhut`, `updateBall`, `updateLava`, …) |
| 3.0 Resolve interactions | Proximity checks (`checkFireProximity`, `breakWall`, `showToBreakgem`, …) and the action branches in `iKeyboard` |
| 4.0 Render frame | `iDraw` → `show*` functions → `iShowBMP`, `iShowBMP2`, `iText` |
| 5.0 Play audio | `sound()` → `PlaySound` |

## 3. Level 2: resolve interactions (3.0)

```mermaid
flowchart TB
    Key(["Action key<br/>X / P / F / T / U / E / Enter"])
    Pos[("D3 Player position")]
    Flags[("D4 Element & tool flags")]
    Prog[("D5 Level progress")]
    Instr[("D2 Instruction flags")]

    P31(("3.1<br/>Proximity test"))
    P32(("3.2<br/>Check prerequisites"))
    P33(("3.3<br/>Show prompt"))
    P34(("3.4<br/>Apply action"))
    P35(("3.5<br/>Detect level goal"))
    P36(("3.6<br/>Trigger instruction"))

    Pos -- "charX, charY" --> P31
    P31 -- "near* = true" --> P32
    Flags -- "tool picked? elements held?" --> P32
    P32 -- "allowed" --> P33
    P33 -- "'Enter X to …' text" --> Screen(["Display"])
    Key --> P34
    P32 -- "allowed" --> P34
    P34 -- "set collected / picked" --> Flags
    Flags -- "all four?" --> P35
    P35 -- "fogCleared / gemBreaked / killed" --> Prog
    P35 --> P36
    P34 --> P36
    P36 -- "_instructionN = true" --> Instr
```
