---
title: Resume
description: Resume of Alexander "Sander" Verbeek, game developer and software engineer. C#, C++, Unity and Unreal Engine.
layout: resume
date: 2026-12-24
aliases: [/resume.html]
heading: Alexander "Sander" Verbeek, Game Developer
lead: Programmer / Software Engineer, with a passion for video games. Making games since 2012.
# Phone, address and birth year live in private/contact.yaml, see README.md.
contact:
  - label: Citizenship
    value: The Netherlands
  - label: Location
    value: Solna, Sweden
  - label: Portfolio
    value: sanderman01.github.io/portfolio
    url: https://sanderman01.github.io/portfolio/
  - label: LinkedIn
    value: linkedin.com/in/averbeek
    url: https://www.linkedin.com/in/averbeek/
  - label: Email
    value: sanderman@gmail.com
    url: mailto:sanderman@gmail.com
---

## Profile

Gameplay and systems programmer with more than ten years in the games industry, from an indie release to console ports and co-op shooters. Expert in Unity and C#, with a focus on performance, networking and tools. A persistent and thorough problem solver who adapts quickly to new technology.

## Notable Projects

* **[Den of Wolves](https://www.denofwolves.com/en)** Co-Op Heist FPS (10 Chambers)
* **[GTFO](https://gtfothegame.com/)** Hardcore Co-Op Horror FPS (10 Chambers)
* **[Shadowrun Trilogy](https://www.youtube.com/watch?v=IinkPsj5taA)** Dystopian RPG port to Xbox, PlayStation, Switch (Codeglue, now Behaviour Interactive)
* **[Escapists 2](https://www.youtube.com/watch?v=qMj-bAyHqq4)** Escape RPG port to iOS, Android (Codeglue)
* **[SpeedRunners](https://www.youtube.com/watch?v=BDGzN0fRQI0)** Racing Platformer port to XBoxOne, Fuze (DoubleDutch Games)
* **[iO](https://store.steampowered.com/app/324070/iO/)** Physics Puzzle Platformer. Published by Gamious. My very first professionally released game.

## Interests

I like to experiment to learn new techniques, technologies or skills, though finding time to do so can often be difficult when there are so many fun video games to play and books to read. Other hobbies include reading Fantasy and Science-Fiction novels, and pen & paper roleplaying games.

## Skills and Experience

### Languages

* C# (expert)
* C++ (proficient)
* Rust (proficient)
* Python, Java, Haskell, SQL, etc. (prior experience)

### Game Engines

* Unity3D (expert)
* **Bevy** (current engine, building my own game in Rust)
* Unreal Engine, Godot (prior experience)

### Domain Experience

* **Game AI:** pathfinding, object avoidance, behaviour trees, flocking
* **Editor tools and procedural generation:** meshes, terrain, fractal noise, splines
* **Graphics:** shaders, shader graphs, post-processing, ray marching and other rendering techniques
* **Platform services:** Steam, Xbox, PSN, PlayFab, Twitch
* **Technical writing:** documentation, code and asset guidelines, proposals

### Agentic Engineering

* **Development with AI agents:** code, assets, tooling and workflows, with Claude, Hermes and various other LLMs
* **[Agent-friendly Bevy engine](https://github.com/sanderman01/game-bevy):** MCP tools I added let AI agents build, run, inspect and control the game
* **[Topography](https://github.com/sanderman01/topography):** terrain generator for my game, with diffusion models trained on real elevation data
* **odd-ossicle:** tool that lets AI agents listen to audio clips, to help with work on game audio

## Employment History

### Senior Gameplay Programmer at 10 Chambers, 2021 - 2026

Designed and built gameplay systems in Unity and C# for the co-op shooters GTFO and Den of Wolves. Also worked on the Core Tech, Player Journey and Backend teams.

* **Architecture:** Set up the Den of Wolves project with one other programmer. Client-server architecture on Unity DOTS (ECS, Jobs, Burst), with strictly separated client and server worlds that can be tested together in one editor.
* **AI and pathfinding:** Designed and built 3D pathfinding for flying enemies of various sizes in GTFO. Hierarchical A* over sparse grids with bit-packed distance fields, for high performance and low memory use.
* **Tools and networking:** Created a destruction system that lets tech artists make their own destructible objects, with a lightweight custom network sync to limit load on dedicated servers.
* **Gameplay:** Player stamina, weapon recoil, interactions, and boss abilities made together with the game designers.
* **Performance and debugging:** Profiling, optimization and crash dump analysis. Built tools to record and visualize profiling and playtest data.
* **Backend:** Integrated game services through gRPC and PlayFab, and logging for dedicated servers on Kubernetes.

### Programmer at Codeglue, Rotterdam, 2017 - 2021

Ported PC games to console and mobile as part of a team.

* **Console porting:** Shadowrun Trilogy for Xbox, PlayStation and Switch. UI overhaul for gamepads, platform integration, optimization and certification requirements.
* **Optimization and networking:** Escapists 2 for iOS and Android. Major memory and performance savings for older phones, offline LAN multiplayer and touch controls.
* **Other work:** Castaway Paradise, Corpse Party: Blood Drive, Descenders, in-house games and game jams.

### Programmer at DoubleDutch Games, Hilversum, 2016

Ported SpeedRunners to Xbox One and Fuze.

* **Platform integration:** Networking, matchmaking, voice chat, achievements, cloud saves, user management and application lifecycle.
* **Certification:** Implemented and tested the technical requirements of the platform holders.

### Programmer at Righteous Games, Eindhoven, 2015

* **VR:** Built and optimized the Willem II Passage simulation for Oculus Rift, controlled by a bike with Arduino sensors.
* **Gameplay:** Designed and built logic and spatial puzzles for a detective game prototype on tablets.

### Independent Developer, iO, 2012 - 2014

Co-created iO, a physics puzzle platformer for PC, mobile and Ouya, published by Gamious.

* **Tools:** Built a level editor in Unity with procedural mesh generation, usable by non-programmers.
* **Gameplay:** Game mechanics, level design, UI, and gamepad and touch controls.

### Internships

* Little Chicken, Amsterdam, 2012
* Blewscreen, Tilburg, 2010

## Education

Bachelor in ICT (HBO-ICT), minor in Game Design and Technology. Fontys University of Applied Sciences, Eindhoven.
