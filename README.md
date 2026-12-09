<div align="center">

<img src="docs/screenshots/ss-01.jpg" alt="Pixel Alchemist: the foggy forest of Level 1" width="760">

# Pixel Alchemist

**Master the four elements. Merge them in the right order. Find your way home.**

A 2D pixel-art puzzle adventure written in C/C++ on the iGraphics (OpenGL/GLUT) library.<br/>
Built as the CSE 1200 Software Development project at Ahsanullah University of Science and Technology (AUST).<br/>
For players who like slow, hand-made puzzle chains, and for students learning event-driven game code in C++.

<br/>

![C++](https://img.shields.io/badge/C++-00599C?style=for-the-badge&logo=cplusplus&logoColor=white)
![C](https://img.shields.io/badge/C-A8B9CC?style=for-the-badge&logo=c&logoColor=black)
![OpenGL](https://img.shields.io/badge/OpenGL-5586A4?style=for-the-badge&logo=opengl&logoColor=white)
![GLUT](https://img.shields.io/badge/GLUT_3.7-2E7D32?style=for-the-badge)
![iGraphics](https://img.shields.io/badge/iGraphics_4.0-E8742A?style=for-the-badge)

![Visual Studio](https://img.shields.io/badge/Visual_Studio-5C2D91?style=for-the-badge&logo=visualstudio&logoColor=white)
![MSBuild](https://img.shields.io/badge/MSBuild-512BD4?style=for-the-badge&logo=dotnet&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)
![cppcheck](https://img.shields.io/badge/cppcheck-8D6E63?style=for-the-badge)

[![CI/CD](https://img.shields.io/github/actions/workflow/status/mubasshirahin/PIXEL-ALCHEMIST/ci-cd.yml?branch=main&style=flat-square&label=CI%2FCD)](https://github.com/mubasshirahin/PIXEL-ALCHEMIST/actions/workflows/ci-cd.yml)
[![Last commit](https://img.shields.io/github/last-commit/mubasshirahin/PIXEL-ALCHEMIST?style=flat-square)](https://github.com/mubasshirahin/PIXEL-ALCHEMIST/commits/main)
[![Repo size](https://img.shields.io/github/repo-size/mubasshirahin/PIXEL-ALCHEMIST?style=flat-square)](https://github.com/mubasshirahin/PIXEL-ALCHEMIST)

[About](#about) · [Features](#features) · [Screenshots](#screenshots) · [Docs](#design-documentation) · [Tech stack](#tech-stack) · [Getting started](#getting-started) · [Controls](#controls) · [CI/CD](#cicd) · [Authors](#authors)

[▶ Gameplay video](https://www.youtube.com/watch?v=kd8M45eKhvQ) · [📄 Project report](https://drive.google.com/file/d/1U3aIyCNhHdOQCzBb3bQ4HdH6kWl0DGhD/view?usp=sharing)

</div>

---

## About

A character wakes up lost in a mysterious forest. The only way home is through alchemy: gather **Fire, Water, Earth and Air**, then combine them to change the world. Steam clears the fog, a full set of elements shatters a gem, and fire and earth turn into lava. Each of the three levels is a chain of small puzzles in which the order matters. You can't dig without fire, and you can't break the wall until you hold three elements.

### Who it's for

| Audience | What they get |
|---|---|
| **Players** | A short, hand-drawn puzzle adventure with three levels, an inventory, guided instruction pages and an ending |
| **CSE students** | A complete iGraphics project to study: callbacks, timers, sprite animation, hit boxes and level state in plain C++ |
| **Instructors / reviewers** | Requirements, UML, DFDs and a traceability matrix in [`docs/`](docs/), all written from the actual code |

> [!IMPORTANT]
> This is a **Windows-only** game. iGraphics relies on Win32 timers and `PlaySound`, and the bundled GLUT/GLAUX libraries are 32-bit. Run the executable with the **repository root (or the unzipped build folder) as working directory**, because every image and sound is loaded by relative path.

## Features

### 🔥 Elemental puzzles
- **Level 1: Foggy forest.** Collect floating Fire and Water to make steam, clear the fog and unlock the portal.
- **Level 2: Windmill valley.** Find a matchbox, shovel and axe. Light the campfire, dig for Earth, catch Air from the windmill, smash the brick wall to reach the waterfall, then break the gem with all four elements.
- **Level 3: Lava cliffs.** Cut a tree, throw a rope to release a waterfall, focus sunlight through a glass lens, create lava to burn the plant enemies, and defeat the boat guardian with a thrown lava ball.

### 🎒 Player experience
- 4-direction walk sprites and WASD movement, with areas that stay blocked until their puzzle is solved
- Context prompts ("Enter X to Break", "Enter T to Throw Rope") whenever an action is available
- Inventory chest that shows which elements you hold
- 11 illustrated instruction pages at key story beats
- Animated world: flickering fire, bobbing water, a windmill, waterfalls, an explosion, a portal, lava and a patrolling guardian
- Ending cutscene and a closing quote

### 🖥️ Menus and polish
- 35-frame animated title screen
- Main menu with hover highlights: Start, Back Story, Help, Credits
- Looping background music with an on-screen toggle

## Screenshots

<table>
  <tr>
    <td><img src="docs/screenshots/ss-01.jpg" width="400"><br/><sub><b>Level 1: Fire and Water in the foggy forest</b></sub></td>
    <td><img src="docs/screenshots/ss-02.jpg" width="400"><br/><sub><b>Fire + Water make steam that clears the fog</b></sub></td>
  </tr>
  <tr>
    <td><img src="docs/screenshots/ss-03.jpg" width="400"><br/><sub><b>Inventory of collected elements</b></sub></td>
    <td><img src="docs/screenshots/ss-04.jpg" width="400"><br/><sub><b>Level map and progression</b></sub></td>
  </tr>
  <tr>
    <td><img src="docs/screenshots/ss-05.jpg" width="400"><br/><sub><b>Level 2: the windmill valley and the guarded gem</b></sub></td>
    <td><img src="docs/screenshots/ss-06.jpg" width="400"><br/><sub><b>Breaking the gem with the right sequence</b></sub></td>
  </tr>
  <tr>
    <td><img src="docs/screenshots/ss-07.jpg" width="400"><br/><sub><b>Removing the brick wall</b></sub></td>
    <td><img src="docs/screenshots/ss-08.jpg" width="400"><br/><sub><b>Collecting water from the waterfall</b></sub></td>
  </tr>
  <tr>
    <td><img src="docs/screenshots/ss-09.jpg" width="400"><br/><sub><b>Level 3: creating lava</b></sub></td>
    <td><img src="docs/screenshots/ss-10.jpg" width="400"><br/><sub><b>Lava defeats the plant enemies</b></sub></td>
  </tr>
  <tr>
    <td><img src="docs/screenshots/ss-11.jpg" width="400"><br/><sub><b>Final confrontation with the boat guardian</b></sub></td>
    <td><img src="docs/screenshots/ss-12.jpg" width="400"><br/><sub><b>Guardian defeated: taking the boat home</b></sub></td>
  </tr>
</table>

## Design documentation

Full software design documentation lives in [`docs/`](docs/), and every diagram is derived from the source.

| # | Document | Contents |
|---|---|---|
| 01 | [Requirements (SRS)](docs/01-requirements.md) | Scope, actors, FR/NFR, game rules |
| 02 | [Use cases](docs/02-use-cases.md) | Use case diagram, specifications, user stories |
| 03 | [Game state & data design](docs/03-game-state-design.md) | Conceptual model, state dictionary, asset catalogue |
| 04 | [UML diagrams](docs/04-uml-diagrams.md) | Module, sequence, activity and state machine diagrams |
| 05 | [Data flow diagrams](docs/05-data-flow-diagrams.md) | DFD levels 0–2 |
| 06 | [Architecture](docs/06-architecture.md) | Layers, components, runtime, CI/CD design |
| 07 | [Controls & engine reference](docs/07-controls-and-engine-reference.md) | Every key binding with hit boxes and preconditions |
| 08 | [Testing & project plan](docs/08-testing-and-project-plan.md) | Test cases, traceability, timeline, known issues |

<details>
<summary><b>Preview: game model and Level 2 progression</b></summary>

```mermaid
erDiagram
    PLAYER ||--|| INVENTORY : owns
    INVENTORY ||--|{ ELEMENT : "tracks 4"
    LEVEL ||--|{ INTERACTABLE : places
    INTERACTABLE }o--o{ TOOL : requires
    INTERACTABLE }o--o{ ELEMENT : yields
    LEVEL ||--|| GOAL : "ends with"
```

```mermaid
stateDiagram-v2
    [*] --> Start
    Start --> Fire : F with matchbox
    Fire --> Earth : X dig with shovel
    Earth --> Air : X at windmill
    Air --> WallBroken : X with axe
    WallBroken --> AllFour : P water
    AllFour --> GemBroken : X at gem
    GemBroken --> [*] : E through portal
```

</details>

## Tech stack

| Layer | Technology |
|---|---|
| Language | C / C++ (MSVC) |
| Game library | iGraphics 4.0 (AUST CSE), stb_image |
| Graphics | OpenGL through GLUT 3.7 and GLAUX |
| Audio | WinMM `PlaySound` |
| IDE / build | Visual Studio 2013 project (`v120`), built in CI with MSBuild on `v143` |
| Platform | Windows, Win32 (x86) |
| CI/CD | GitHub Actions: asset check, cppcheck, MSBuild matrix, gated GitHub Release |

## Architecture

```mermaid
flowchart LR
    Player(["Player"]) -- "keys / mouse" --> CB["iMain.cpp<br/>iKeyboard · iMouse"]
    CB --> State[("Global game state<br/>screens · position · elements · level flags")]
    Timers["9 Win32 timers"] --> State
    State --> Draw["iDraw()<br/>show* functions per feature header"]
    Draw --> IG["iGraphics"]
    IG --> GL["GLUT / OpenGL"]
    Assets[("Images/ Level3/<br/>Animation/ Music/")] --> IG
    GL --> Screen(["1025×594 window"])
```

Each feature lives in its own header: `FireIcon.h`, `waterIcon.h`, `windIcon.h`, `FogAnimation.h`, `level2.h`, `level3.h`, `Inventory.h`, `instruction.h` and so on. Each header owns its flags plus `show*()` and `update*()` functions, and `iMain.cpp` calls them all from `iDraw()` every frame. See [docs/06-architecture.md](docs/06-architecture.md).

## Getting started

### Prerequisites
- Windows 10/11
- Visual Studio with the **Desktop development with C++** workload. VS 2013 opens the project as-is, and newer versions will offer to retarget it.

### Clone
```powershell
git clone https://github.com/mubasshirahin/PIXEL-ALCHEMIST.git
```

### Build and run in Visual Studio
1. Open **`PIXEL ALCHEMIST.vcxproj`**. Visual Studio creates the solution for you.
2. If you are on VS 2015 or newer, accept **Retarget project** (or set *Platform Toolset* to your installed one).
3. Select **Debug | Win32** and press **Ctrl + F5**.

> [!TIP]
> On VS 2015 or newer, if linking fails on `glaux.lib`, add `legacy_stdio_definitions.lib` to *Linker → Input → Additional Dependencies* and set *Linker → Advanced → Image Has Safe Exception Handlers* to **No**. CI does exactly this.

### Build from the command line
```powershell
msbuild "PIXEL ALCHEMIST.vcxproj" /p:Configuration=Debug /p:Platform=Win32 /p:PlatformToolset=v143
```

### Download a build
Every CI run uploads a ready-to-play bundle (exe, `GLUT32.DLL` and assets). Open the latest [workflow run](https://github.com/mubasshirahin/PIXEL-ALCHEMIST/actions/workflows/ci-cd.yml), download **pixel-alchemist-Release-win32**, unzip it and run `PIXEL ALCHEMIST.exe` from inside the folder.

### Useful commands
| Command | What it does |
|---|---|
| `bash scripts/check-assets.sh` | Verifies every image and sound path referenced in the code exists |
| `cppcheck --enable=warning iMain.cpp` | Static analysis (CI suppresses the bundled third-party headers) |

## Controls

| Key | Action |
|---|---|
| `W` `A` `S` `D` | Move |
| `X` | Collect, dig, break, cut |
| `P` | Pick up a tool, collect water, pull the rope |
| `F` | Light fire |
| `T` | Throw rope / lava |
| `U` / `E` | Unlock / enter a portal |
| `↓` | Go to the next area (Level 3) |
| `Enter` / `Space` | Continue, or close an instruction page |
| Mouse | Menu, Back button, music toggle, inventory chest |

Every binding with its hit box and preconditions is listed in [docs/07-controls-and-engine-reference.md](docs/07-controls-and-engine-reference.md).

## Project structure

```text
PIXEL-ALCHEMIST/
├── iMain.cpp                 # iGraphics callbacks, input handling, timers, main()
├── StartPage.h               # title animation, menu, hover, music, back story
├── MainGameStart.h           # level map, Level 1 background, player position
├── FireIcon.h  waterIcon.h  windIcon.h   # element sprites + proximity checks
├── FogAnimation.h            # Level 1 fog and steam trigger
├── levelTwoTransition.h      # portal and level-map transitions
├── level2.h                  # Level 2 tools, elements, wall, gem, portal
├── level3.h                  # Level 3 rope, waterfall, lens, lava, guardian, ending
├── Inventory.h  instruction.h  charachterplot.h  Help.h  Credits.h
├── iGraphics.h  glut.h  glaux.h  stb_image.h  bitmap_loader.h   # bundled engine
├── *.lib  GLUT32.DLL         # bundled 32-bit GLUT / OpenGL / GLAUX
├── Images/  Level3/  Animation/  Music/   # game assets (BMP, WAV)
├── PIXEL ALCHEMIST.vcxproj   # Visual Studio project
├── scripts/check-assets.sh   # CI asset reference check
├── docs/                     # design documentation + screenshots
└── .github/                  # CI/CD workflow, issue and PR templates
```

## CI/CD

```mermaid
flowchart LR
    A(["push · PR · manual"]) --> B["Asset references"]
    A --> C["cppcheck"]
    B --> D["MSBuild Win32<br/>Debug + Release"]
    D --> E[["Playable artifact"]]
    C --> F{"main + DEPLOY_ENABLED"}
    E --> F
    F -- yes --> G["GitHub Release"]
```

| Stage | Runner | What it does |
|---|---|---|
| Asset references | ubuntu | Fails if any `Images//…`, `Level3//…`, `Animation//…` or `Music//…` path in the code is missing, and warns on case-only mismatches |
| Static analysis | ubuntu | cppcheck on the game sources, with third-party headers suppressed |
| Build | windows | MSBuild matrix (Debug, Release) for Win32 on the current toolset, then uploads exe, DLL and assets as an artifact |
| Release (CD) | ubuntu | Zips the Release artifact and publishes a GitHub Release (`environment: production`) |

> [!NOTE]
> The release job only runs on pushes to `main` when the repository variable `DEPLOY_ENABLED` is `true`. It is currently unset, so CD is skipped while CI still runs on every push and PR. To turn it on, set **Settings → Secrets and variables → Actions → Variables → `DEPLOY_ENABLED = true`** and optionally add reviewers to the `production` environment.

## Authors

<table>
  <tr>
    <td align="center" width="160">
      <a href="https://github.com/mubasshirahin">
        <img src="https://github.com/mubasshirahin.png" width="90" alt="Mubasshir Ahin"><br/>
        <sub><b>Mubasshir Ahin</b></sub>
      </a>
    </td>
    <td align="center" width="160">
      <a href="https://github.com/Sadman-Wolfie">
        <img src="https://github.com/Sadman-Wolfie.png" width="90" alt="Sadman Mahin"><br/>
        <sub><b>Sadman Mahin</b></sub>
      </a>
    </td>
    <td align="center" width="160">
      <a href="https://github.com/ahona030">
        <img src="https://github.com/ahona030.png" width="90" alt="Ahona Zabin"><br/>
        <sub><b>Ahona Zabin</b></sub>
      </a>
    </td>
  </tr>
</table>

Engine: iGraphics by S. M. Shahriar Nirjon, last updated by Mohammad Imrul Jubair (AUST CSE).

---

<div align="center">

*"Master the four, become the fifth."* (Elder Alaric)

If you enjoyed Pixel Alchemist, consider giving it a ⭐

</div>
