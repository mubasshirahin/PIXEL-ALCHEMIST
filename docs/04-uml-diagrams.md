# 04 · UML Diagrams

The game is written in a procedural C-style C++: each header holds global variables and free functions for one feature, and `iMain.cpp` wires them into the iGraphics callbacks. In the class diagrams below, **each header is modelled as a module («module»)**. Its globals are shown as attributes and its functions as operations.

## 1. Module diagram

```mermaid
classDiagram
    direction LR
    class iMain {
        <<module>>
        +iDraw()
        +iKeyboard(key)
        +iSpecialKeyboard(key)
        +iMouse(button, state, mx, my)
        +iPassiveMouseMove(mx, my)
        +main()
    }
    class StartPage {
        <<module>>
        +bool _gameNamePage
        +bool _menuOptions
        +bool _sound
        +int z
        +homepage()
        +texts()
        +Hover()
        +TextBlink()
        +story()
        +sound()
        +aniChange()
    }
    class MainGameStart {
        <<module>>
        +int charX
        +int charY
        +bool _levelPage
        +bool _mainGameBG
        +showLevel()
        +updateforOne()
        +showDoor()
        +showBackgroundOfGame()
    }
    class FireIcon {
        <<module>>
        +bool fireCollected
        +bool nearFire
        +showFire()
        +updateFireAnimation()
        +checkFireProximity(x, y)
    }
    class WaterIcon {
        <<module>>
        +bool waterCollected
        +bool nearWater
        +showWater()
        +updateWaterMovement()
        +checkWaterProximity(x, y)
    }
    class WindIcon {
        <<module>>
        +bool windCollected
        +showWind()
        +updateWindAnimation()
    }
    class FogAnimation {
        <<module>>
        +bool fogCleared
        +showFog()
        +checkFogClear()
    }
    class LevelTwoTransition {
        <<module>>
        +bool level2
        +goTolevel2()
        +showLevel2()
        +updateForLevel2()
        +updateforLevel3()
    }
    class Level2 {
        <<module>>
        +bool level2BG
        +bool breaked
        +bool gemBreaked
        +bool earthCollected
        +showLevel2BG()
        +breakWall()
        +showGemBreakAnimation()
        +showPortal()
    }
    class Level3 {
        <<module>>
        +bool level3
        +bool map2
        +bool map3
        +bool killed
        +showLv3BG()
        +updateRope()
        +showLava()
        +updateBhut()
        +updateBall()
        +ending()
    }
    class Inventory {
        <<module>>
        +bool _inventory
        +showInventoryIcon()
        +openInventory()
    }
    class Instruction {
        <<module>>
        +bool _instruction1..11
        +showInstruction()
    }
    class CharacterPlot {
        <<module>>
        +int i
        +characterPlot()
        +DownChange()
        +StandingCounterr()
    }
    class iGraphics {
        <<library>>
    }

    iMain ..> StartPage
    iMain ..> MainGameStart
    iMain ..> FireIcon
    iMain ..> WaterIcon
    iMain ..> WindIcon
    iMain ..> FogAnimation
    iMain ..> LevelTwoTransition
    iMain ..> Level2
    iMain ..> Level3
    iMain ..> Inventory
    iMain ..> Instruction
    iMain ..> CharacterPlot
    iMain ..> iGraphics
    FogAnimation ..> FireIcon : reads fireCollected
    FogAnimation ..> WaterIcon : reads waterCollected
    Level2 ..> WindIcon : sets windCollected
    Inventory ..> Level2 : reads element flags
    CharacterPlot ..> Instruction : hidden while open
```

## 2. Engine facade

The subset of the iGraphics 4.0 API the game actually calls, and the callbacks it must implement.

```mermaid
classDiagram
    class iGraphics {
        <<library>>
        +iInitialize(width, height, title)
        +iSetTimer(msec, fn) int
        +iShowBMP(x, y, file)
        +iShowBMP2(x, y, file, ignoreColor)
        +iText(x, y, str, font)
        +iSetColor(r, g, b)
        +iFilledRectangle(left, bottom, dx, dy)
        +iClear()
        +iStart()
    }
    class GameCallbacks {
        <<interface>>
        +iDraw()
        +iKeyboard(key)
        +iSpecialKeyboard(key)
        +iMouse(button, state, mx, my)
        +iMouseMove(mx, my)
        +iPassiveMouseMove(mx, my)
    }
    class GLUT {
        <<library>>
    }
    class Win32 {
        <<platform>>
        +SetTimer()
        +PlaySound()
    }
    iGraphics ..> GameCallbacks : calls
    iGraphics ..> GLUT : window, input, idle loop
    iGraphics ..> Win32 : timers
    GameCallbacks ..> iGraphics : draws with
```

## 3. Sequence diagrams

### 3.1 Frame render loop

```mermaid
sequenceDiagram
    participant GLUT
    participant iG as iGraphics
    participant Draw as iDraw()
    participant Mods as Feature modules
    GLUT->>iG: displayFF() / animFF()
    iG->>Draw: iDraw()
    Draw->>iG: iClear()
    Draw->>Mods: homepage(), texts(), credits(), story() ...
    Draw->>Mods: showBackgroundOfGame(), showLevel2BG(), showLv3BG()
    Draw->>Mods: showFire(), showWater(), showFog(), showWind() ...
    Note over Mods: each function returns early<br/>unless its screen/level flag is true
    Draw->>Mods: openInventory(), showInventoryIcon(), showInstruction()
    Draw->>Mods: characterPlot(), movement(), StandingCounterr()
    Mods->>iG: iShowBMP / iShowBMP2 / iText
    iG->>GLUT: glutSwapBuffers()
```

### 3.2 Collecting an element

```mermaid
sequenceDiagram
    actor Player
    participant GLUT
    participant Key as iKeyboard()
    participant Draw as iDraw()
    participant Fire as FireIcon
    participant Inv as Inventory
    loop every frame
        Draw->>Fire: checkFireProximity(charX, charY)
        Fire-->>Fire: nearFire = within 50 px
        Draw->>Fire: showFire()
        Fire-->>Player: "Press X to collect"
    end
    Player->>GLUT: presses X
    GLUT->>Key: iKeyboard('x')
    Key->>Fire: nearFire && !fireCollected → fireCollected = true
    Key->>Key: checkFogClear()
    Player->>GLUT: clicks chest (15-55, 12-40)
    GLUT->>Inv: _inventory = true
    Inv-->>Player: invlevel2.bmp + fireCollected.bmp
```

### 3.3 Breaking the gem (Level 2)

```mermaid
sequenceDiagram
    actor Player
    participant Key as iKeyboard()
    participant L2 as Level2
    participant Timer as Frame updates
    participant Map as LevelTwoTransition
    Player->>L2: walk to gem (x 460-590, y 462-560)
    L2-->>Player: "Enter X to Break" (needs all 4 elements)
    Player->>Key: X
    Key->>L2: gemBreaked = true, pressedBreak = true
    loop 5 frames
        Timer->>L2: updateGemBreakAnimation()
        L2-->>Player: explosion1..5.bmp
    end
    L2->>L2: portalVisible = true
    Timer->>L2: updatePortalAnimation() (loop 5 frames)
    Player->>Key: E
    Key->>L2: entered = true, level2BG = false, reset elements
    Key->>Map: _levelPage = true
    Map-->>Player: indicator slides to Level 3, "Press Space"
```

### 3.4 Throwing the rope (Level 3)

```mermaid
sequenceDiagram
    actor Player
    participant Key as iKeyboard()
    participant L3 as Level3
    participant T as Timer (50 ms)
    Player->>L3: stand on path (charY == 100, x 193-811)
    L3-->>Player: "Enter T to Throw Rope"
    Player->>Key: T
    Key->>L3: throwRope() → ropeidx1 = charX, ropeidx2 = 120
    loop every 50 ms
        T->>L3: updateRope() → ropeidx2 += 20
        alt ropeidx2 >= 520 and 530 < ropeidx1 < 560
            L3->>L3: done = true (rope latched)
        else ropeidx2 > 530
            L3->>L3: isThrowing = false (missed, retry)
        end
    end
    Player->>Key: P
    Key->>L3: pullDone = true → animated waterfall
```

### 3.5 Defeating the guardian (Level 3)

```mermaid
sequenceDiagram
    actor Player
    participant Key as iKeyboard()
    participant L3 as Level3
    participant Frame as iDraw() per frame
    loop every frame
        Frame->>L3: updateBhut() (patrol rectangle, speed 2)
    end
    Player->>L3: stand in throw zone (x < 267, y 225-395)
    L3-->>Player: "Enter T to Throw Lava"
    Player->>Key: T
    Key->>L3: throwBall() from (charX, charY)
    loop every frame
        Frame->>L3: updateBall() → ballidx1 += 50
        alt ball inside guardian box (±10 / +80 px)
            L3->>L3: killed = true, collision = true
        else ballidx1 >= 1000
            L3->>L3: isThrowing2 = false (retry)
        end
    end
    Player->>Key: Enter at boat
    Key->>L3: took = true
    loop 10 draws (iDraw and a 5 s timer both call ending())
        L3-->>Player: end1..end10.bmp
    end
    L3-->>Player: "Master the four, become the fifth"
```

## 4. Activity diagrams

### 4.1 Level 2: element collection

```mermaid
flowchart TD
    A([Enter Level 2]) --> B[Pick up matchbox, shovel, axe with P]
    B --> C{Matchbox?}
    C -- yes --> D[F at campfire → Fire]
    D --> E{Shovel?}
    E -- yes --> F[X at dig spot → Earth]
    F --> G[X at windmill → Air]
    G --> H{Axe?}
    H -- yes --> I[X at brick wall → wall breaks]
    I --> J[P at waterfall → Water]
    J --> K[Instruction 6: all four collected]
    K --> L[X at gem → explosion]
    L --> M[Portal opens]
    M --> N[E → level map → Level 3]
    N --> O([End])
    C -- no --> B
    E -- no --> B
    H -- no --> B
```

### 4.2 Level 3: escape

```mermaid
flowchart TD
    A([Enter Level 3]) --> B[P axe]
    B --> C[X cut tree]
    C --> D[P rope]
    D --> E[T throw rope]
    E --> F{Latched?}
    F -- no --> E
    F -- yes --> G[P pull rope → waterfall]
    G --> H[X collect Water]
    H --> I[Down arrow → map 2]
    I --> J[X glass lens]
    J --> K[F light Fire]
    K --> L[Walk to dirt → Earth]
    L --> M[Instruction 11 → Enter]
    M --> N[Lava kills plants, path opens]
    N --> O[Walk north → map 3]
    O --> P[T throw lava]
    P --> Q{Hit guardian?}
    Q -- no --> P
    Q -- yes --> R[Enter at boat]
    R --> S[Ending frames + quote]
    S --> T([End])
```

## 5. State machines

### 5.1 Screen navigation

```mermaid
stateDiagram-v2
    [*] --> Title
    Title --> Menu : Enter
    Menu --> BackStory : click BACK STORY
    Menu --> Help : click HELP
    Menu --> Credits : click CREDITS
    BackStory --> Menu : click Back
    Help --> Menu : click Back
    Credits --> Menu : click Back
    Menu --> LevelMap : click START
    LevelMap --> Instruction1 : Enter
    Instruction1 --> Instruction2 : Space
    Instruction2 --> Level1 : Enter
    Level1 --> LevelMap2 : E at portal
    LevelMap2 --> Level2 : Enter, Space, Enter
    Level2 --> LevelMap3 : E at gem portal
    LevelMap3 --> Level3 : Space, Enter
    Level3 --> Ending : Enter at boat
    Ending --> Quote : 10 frames
    Quote --> [*]
```

### 5.2 Level 1 progress

```mermaid
stateDiagram-v2
    [*] --> Foggy
    Foggy --> HasOne : collect Fire or Water
    HasOne --> HasBoth : collect the other
    HasBoth --> SteamInstruction : checkFogClear()
    SteamInstruction --> Clear : Enter (fogCleared)
    Clear --> Unlocked : U
    Unlocked --> [*] : E
```

### 5.3 Level 2 progress

```mermaid
stateDiagram-v2
    [*] --> Start
    Start --> Fire : F with matchbox
    Fire --> Earth : X dig with shovel
    Earth --> Air : X at windmill
    Air --> WallBroken : X with axe
    WallBroken --> AllFour : P water
    AllFour --> GemBroken : X at gem
    GemBroken --> PortalOpen : 5 explosion frames
    PortalOpen --> [*] : E
```

### 5.4 Level 3 progress

```mermaid
stateDiagram-v2
    [*] --> Map1
    state Map1 {
        [*] --> TreeStanding
        TreeStanding --> TreeCut : X with axe
        TreeCut --> HoldingRope : P rope
        HoldingRope --> Throwing : T
        Throwing --> HoldingRope : miss
        Throwing --> Latched : hit
        Latched --> Pulled : P
        Pulled --> HasWater : X
    }
    Map1 --> Map2 : Down arrow
    state Map2 {
        [*] --> Blocked
        Blocked --> HasLens : X glass
        HasLens --> HasFire : F
        HasFire --> HasEarth : reach dirt
        HasEarth --> Lava : Enter on instruction 11
    }
    Map2 --> Map3 : walk north
    state Map3 {
        [*] --> GuardianAlive
        GuardianAlive --> GuardianAlive : lava miss
        GuardianAlive --> GuardianDefeated : lava hit
        GuardianDefeated --> Sailing : Enter at boat
    }
    Map3 --> [*]
```

### 5.5 Guardian patrol

```mermaid
stateDiagram-v2
    [*] --> Right
    Right --> Down : bhutX >= 950
    Down --> Left : bhutY <= 140
    Left --> Up : bhutX <= 700
    Up --> Right : bhutY >= 300
    Right --> Defeated : lava hit
    Down --> Defeated : lava hit
    Left --> Defeated : lava hit
    Up --> Defeated : lava hit
    Defeated --> [*]
```

### 5.6 Character sprite

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> WalkUp : W
    Idle --> WalkDown : S
    Idle --> WalkLeft : A
    Idle --> WalkRight : D
    WalkUp --> Idle : standingCounter >= 20
    WalkDown --> Idle : standingCounter >= 20
    WalkLeft --> Idle : standingCounter >= 20
    WalkRight --> Idle : standingCounter >= 20
    note right of Idle : down1.bmp
    note right of WalkRight : Right1-4.bmp, frame i cycles 0-3
```
