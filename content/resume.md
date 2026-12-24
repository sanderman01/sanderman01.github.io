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

## Notable Projects

* **[Den of Wolves](https://www.denofwolves.com/en)** Co-Op Heist FPS (10 Chambers)
* **[GTFO](https://gtfothegame.com/)** Hardcore Co-Op Horror FPS (10 Chambers)
* **[Shadowrun Trilogy](https://www.youtube.com/watch?v=IinkPsj5taA)** Dystopian RPG port to Xbox, PlayStation, Switch (Codeglue, now Behaviour Interactive)
* **[Escapists 2](https://www.youtube.com/watch?v=qMj-bAyHqq4)** Escape RPG port to iOS, Android (Codeglue)
* **[SpeedRunners](https://www.youtube.com/watch?v=BDGzN0fRQI0)** Racing Platformer port to XBoxOne, Fuze (DoubleDutch Games)
* **[iO](https://store.steampowered.com/app/324070/iO/)** Physics Puzzle Platformer. Published by Gamious. My very first professionally released game.

## Strengths and Weaknesses

* Jack-of-many-trades code-wise. Experience with many paradigms and technologies. Adaptable
* Persistent, focused problem solver
* Able to perform under pressure
* Deliberate and thorough
* Ability to focus and deep dive an issue or topic helps solve complex problems.
* Desires clearly defined goals, tasks or expectations. Will work to design or request specific requirements.

## Interests

I like to experiment to learn new techniques, technologies or skills, though finding time to do so can often be difficult when there are so many fun video games to play and books to read. Other hobbies include reading Fantasy and Science-Fiction novels, and pen & paper roleplaying games.

## Skills and Experience

### Languages

* C# (expert)
* C++ (proficient)
* Cg\HLSL shaders, Shader Graph (proficient)
* Rust, Python, Java, Haskell, SQL, etc. (prior experience)

### Game Engines

* Unity3D (expert)
* Unreal Engine, Godot, Bevy (prior experience)

### Domain Experience

* Gameplay Systems: interactions, stamina, gun behaviours and recoil, networking, etc.
* Game AI: Pathfinding and object avoidance, (see e.g. Flyers in GTFO) behaviour trees, flocking, etc.
* Destruction Systems: Applying physics forces on hit or collision, swapping out entities and other effects on trigger.
* UI design and implementation
* Editors and procedural generation: mesh topology, terrain, fractal noise, splines, scene optimization tools, etc.
* 3D Dot plots and 2D heatmap visualizations of playtest data for analysis e.g: Which areas in the scene do players frequent? Where do players or npcs get downed frequently?
* Graphics: vertex, fragment, geometry and compute shaders, post processing effects, ray marching, etc.
* Runtime profiling for performance and memory usage, and custom tools for capturing profiling data at the right moments and plotting/visualizing to gain insights.
* Backend services communication and integrating with systems such as Steam, Xbox, PSN, PlayFab, Twitch, etc.
* Tech Writing: Documentation, code guidelines, asset production guidelines, proposals, diagrams.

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

Bachelor in ICT (HBO-ICT), with a minor in Game Design and Technology. Fontys University of Applied Sciences, Eindhoven.
