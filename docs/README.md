# Pixel Alchemist: Design Documentation

This folder holds the design documentation for **Pixel Alchemist**, a 2D pixel-art puzzle adventure written in C/C++ on the iGraphics (OpenGL/GLUT) library for the AUST CSE 1200 course.

Every diagram is written in [Mermaid](https://mermaid.js.org/) and is derived from the source code in this repository (`iMain.cpp` and the game headers). There is no database or network layer: the whole game is a single Windows process whose state lives in global flags and coordinates, so the "data" documents describe that in-memory state.

## Contents

| # | Document | What it covers |
|---|---|---|
| 01 | [Requirements (SRS)](01-requirements.md) | Problem, scope, actors, functional and non-functional requirements, game rules |
| 02 | [Use cases](02-use-cases.md) | Use case diagram, actor matrix, use case specifications, user stories |
| 03 | [Game state & data design](03-game-state-design.md) | Conceptual model, state variable dictionary, asset catalogue, coordinate system |
| 04 | [UML diagrams](04-uml-diagrams.md) | Module (class) diagrams, sequence, activity and state machine diagrams |
| 05 | [Data flow diagrams](05-data-flow-diagrams.md) | DFD level 0, 1 and 2 |
| 06 | [Architecture](06-architecture.md) | Layers, components, runtime/deployment view, CI/CD design |
| 07 | [Controls & engine reference](07-controls-and-engine-reference.md) | Every key/mouse binding with its preconditions, iGraphics calls and timers |
| 08 | [Testing & project plan](08-testing-and-project-plan.md) | Test cases, traceability matrix, timeline, known issues and future work |

## Diagram index

| Diagram | Type | Location |
|---|---|---|
| Conceptual game model | `erDiagram` | [03](03-game-state-design.md#1-conceptual-model) |
| Use case diagram | `flowchart` | [02](02-use-cases.md#1-use-case-diagram) |
| Module diagram | `classDiagram` | [04](04-uml-diagrams.md#1-module-diagram) |
| iGraphics engine facade | `classDiagram` | [04](04-uml-diagrams.md#2-engine-facade) |
| Frame render loop | `sequenceDiagram` | [04](04-uml-diagrams.md#31-frame-render-loop) |
| Keyboard interaction | `sequenceDiagram` | [04](04-uml-diagrams.md#32-collecting-an-element) |
| Gem break and portal | `sequenceDiagram` | [04](04-uml-diagrams.md#33-breaking-the-gem-level-2) |
| Rope throw | `sequenceDiagram` | [04](04-uml-diagrams.md#34-throwing-the-rope-level-3) |
| Guardian fight | `sequenceDiagram` | [04](04-uml-diagrams.md#35-defeating-the-guardian-level-3) |
| Level 2 walkthrough | `flowchart` (activity) | [04](04-uml-diagrams.md#41-level-2-element-collection) |
| Level 3 walkthrough | `flowchart` (activity) | [04](04-uml-diagrams.md#42-level-3-escape) |
| Screen navigation | `stateDiagram-v2` | [04](04-uml-diagrams.md#51-screen-navigation) |
| Level 1 / 2 / 3 progress | `stateDiagram-v2` | [04](04-uml-diagrams.md#5-state-machines) |
| Guardian patrol | `stateDiagram-v2` | [04](04-uml-diagrams.md#55-guardian-patrol) |
| Character animation | `stateDiagram-v2` | [04](04-uml-diagrams.md#56-character-sprite) |
| Context (DFD 0) | `flowchart` | [05](05-data-flow-diagrams.md#1-level-0-context-diagram) |
| DFD level 1 and 2 | `flowchart` | [05](05-data-flow-diagrams.md) |
| Layered architecture | `flowchart` | [06](06-architecture.md#1-layered-architecture) |
| Component diagram | `flowchart` | [06](06-architecture.md#2-component-diagram) |
| Runtime / deployment | `flowchart` | [06](06-architecture.md#3-runtime-and-deployment) |
| CI/CD pipeline | `flowchart` | [06](06-architecture.md#4-cicd-design) |
| Repository timeline | `gantt` | [08](08-testing-and-project-plan.md#3-timeline) |
