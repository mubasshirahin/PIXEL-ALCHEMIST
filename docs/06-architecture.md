# 06 · Architecture

## 1. Layered architecture

```mermaid
flowchart TB
    subgraph L1["Game logic (this repo)"]
        direction LR
        M1["iMain.cpp<br/>callbacks + timers"]
        M2["Feature headers<br/>StartPage, MainGameStart, FireIcon, waterIcon,<br/>windIcon, FogAnimation, level2, level3,<br/>levelTwoTransition, Inventory, instruction, charachterplot"]
    end
    subgraph L2["Engine (bundled)"]
        direction LR
        E1["iGraphics.h 4.0"]
        E2["stb_image.h"]
        E3["bitmap_loader.h (bundled, not included)"]
    end
    subgraph L3["Graphics & windowing"]
        direction LR
        G1["GLUT 3.7<br/>glut32.lib / GLUT32.DLL"]
        G2["OpenGL 1.x<br/>OPENGL32.LIB, GLU32.LIB"]
        G3["GLAUX<br/>Glaux.lib"]
    end
    subgraph L4["Operating system"]
        direction LR
        W1["Win32 SetTimer"]
        W2["WinMM PlaySound"]
    end
    L1 --> L2 --> L3 --> L4
    M2 -. "PlaySound" .-> W2
```

| Layer | Responsibility |
|---|---|
| Game logic | All gameplay rules, screens and level state as global flags plus `show*`/`update*` functions |
| Engine | iGraphics wraps GLUT setup, the draw loop, input callbacks, up to 10 timers, and BMP drawing with a transparent colour |
| Graphics | GLUT owns the window and event loop, and OpenGL draws pixels |
| OS | Win32 timers drive animation, and WinMM plays `bg.wav` |

## 2. Component diagram

```mermaid
flowchart LR
    subgraph UI["Presentation"]
        Menu["Menu & pages<br/>StartPage.h, Help.h, Credits.h"]
        Instr["Instruction pages<br/>instruction.h"]
        Inv["Inventory<br/>Inventory.h"]
        Char["Character sprite<br/>charachterplot.h"]
    end
    subgraph World["World"]
        L1["Level 1<br/>FireIcon.h, waterIcon.h, FogAnimation.h, MainGameStart.h"]
        Tr["Level map & transitions<br/>levelTwoTransition.h"]
        L2["Level 2<br/>level2.h, windIcon.h"]
        L3["Level 3<br/>level3.h"]
    end
    Core["iMain.cpp<br/>iDraw · iKeyboard · iMouse · main"]
    Engine["iGraphics"]
    Assets[("Assets")]

    Core --> Menu & Instr & Inv & Char
    Core --> L1 & Tr & L2 & L3
    Menu & Instr & Inv & Char & L1 & Tr & L2 & L3 --> Engine
    Engine --> Assets
```

## 3. Runtime and deployment

```mermaid
flowchart TB
    subgraph PC["Windows PC"]
        subgraph Proc["PIXEL ALCHEMIST.exe (Win32 process)"]
            Loop["GLUT main loop<br/>iDraw every idle cycle"]
            Timers["9 Win32 timers<br/>10 ms – 5 s"]
            State["Global game state"]
        end
        DLL["GLUT32.DLL"]
        Folder["Working directory<br/>Images/ Level3/ Animation/ Music/"]
        GPU["OpenGL driver"]
        Audio["WinMM audio"]
    end
    Loop --> State
    Timers --> State
    Proc --> DLL --> GPU
    Proc -- "relative paths" --> Folder
    Proc --> Audio
```

Timers registered in `main()` (iGraphics allows at most 10):

| # | Interval | Callback |
|---|---|---|
| 1 | 100 ms | `updateFireAnimation` |
| 2 | 100 ms | `updateFireMovement` |
| 3 | 50 ms | `updateWaterMovement` |
| 4 | 100 ms | `updateWindmillAnimation` |
| 5 | 100 ms | `aniChange` (via `startAnimation()`) |
| 6 | 10 ms | `updateforOne` |
| 7 | 50 ms | `updateRope` |
| 8 | 1000 ms | `updateBackgroundAnimation` |
| 9 | 5000 ms | `ending` |

`iSetTimer(100, TextBlink)` appears after `iStart()`, which does not return, so it is never registered. `TextBlink()` still runs because `iDraw()` calls it every frame.

## 4. CI/CD design

```mermaid
flowchart LR
    Push(["push / PR / manual"]) --> A["Asset references<br/>ubuntu"]
    Push --> B["Static analysis<br/>cppcheck"]
    A --> C["Build matrix<br/>windows · MSBuild · Win32<br/>Debug + Release"]
    C --> D[["Artifact<br/>exe + DLL + assets"]]
    B --> G{"main push and<br/>DEPLOY_ENABLED?"}
    D --> G
    G -- yes --> R["Publish GitHub Release<br/>environment: production"]
    G -- no --> S(["Skipped"])
```

| Decision | Reason |
|---|---|
| Asset check before build | The game loads ~170 files by relative path at runtime. A typo shows up only as an invisible sprite, so it is caught in CI. Case-only mismatches are warnings, because Windows resolves them. |
| cppcheck on game sources only | The bundled third-party headers (`stb_image.h`, `glut.h`, `glaux.h`, `iGraphics.h`) are suppressed so findings are about our code. |
| Build with `v143` while the project targets `v120` | The project still opens in VS 2013 as the course required, and CI proves it builds on a current toolset. `_LINK_=legacy_stdio_definitions.lib /SAFESEH:NO` keeps the 1990s `glaux.lib` linkable. |
| Debug + Release matrix | Release enables whole-program optimisation and stricter linking. Both have to pass. |
| Artifact is a playable bundle | The exe is useless without `GLUT32.DLL` and the asset folders beside it. |
| Release job gated by `vars.DEPLOY_ENABLED` and `environment: production` | Publishing is opt-in and can require a reviewer. It reuses the CI artifact instead of rebuilding. |
| `concurrency` with cancel-in-progress, `permissions: contents: read` | Saves runner minutes. Least privilege, and only the release job gets `contents: write`. |

## 5. Security and robustness notes

| Area | Status |
|---|---|
| Network | None. The game makes no network calls. |
| File access | Read-only access to assets by fixed relative paths, with no user-supplied paths. |
| Input | Only single key codes and mouse coordinates, compared against constants. |
| Native binaries in repo | `GLUT32.DLL` and the `.lib` files are the standard iGraphics course distribution. They are committed so the project builds offline. |
| Build output | `Debug/` artifacts were previously committed and are now ignored via `.gitignore`. |

## 6. Access matrix (who can trigger what)

There are no user accounts. The closest equivalent to RBAC is which **game context** enables which action:

| Action | Title | Menu | Level map | Instruction open | Level 1 | Level 2 | Level 3 |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| Enter / Space advance | ✓ | | ✓ | ✓ | | | ✓ (boat) |
| Mouse menu / Back | | ✓ | | | | | |
| Sound toggle | | ✓ | | | | | |
| WASD move | | | | ✗ hidden | ✓ | ✓ | ✓ |
| Inventory chest | | | | | ✓ | ✓ | ✓ |
| X / P / F actions | | | | | ✓ (X) | ✓ | ✓ |
| U / E portal | | | | | ✓ | ✓ (E) | |
| T throw | | | | | | | ✓ |
| Down arrow | | | | | | | ✓ (map 1 exit) |
