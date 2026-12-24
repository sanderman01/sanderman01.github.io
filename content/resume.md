---
title: Resume
description: Resume of Alexander "Sander" Verbeek, game developer and software engineer. C#, C++, Unity and Unreal Engine.
layout: resume
date: 2026-07-28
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

Designed and implemented various game systems for Co-Op FPS games GTFO and Den of Wolves, and other duties like backend, tooling, performance profiling, optimization, diagnosing crashdumps etc. During my time here I also worked on the Core Tech, Player Journey, and Backend teams. Den of Wolves was initially intended to be a live service game (eg. Destiny) and architected with those constraints in mind.
Notable work:

#### Den of Wolves Structure

Me and Stanislav Eremeev set up the Den of Wolves project during early pre-production, using Unity's Data Oriented Tech stack. (DOTS)
Gameplay sim ran in ECS worlds, with client world handling local sim and presentation, and authoritative server world handling important stuff. Using ECS worlds allowed us to easily run both server and client worlds within the same Unity Editor process to test client-server networking.
ECS paradigm allowed us to enforce very strict isolation between client and server worlds state, which would otherwise be difficult to achieve in a traditional Object Oriented Unity GameObject paradigm.
This also allowed us to take advantage of Unity's Jobs system and Burst compiler in many game systems.
A side benefit: Quick level load in release builds. Loading entities from flat tabular data (a few memcpy ops) is much faster than deserialising GameObjects and their component objects.
Unity's DOTS stack also created new difficulties.
A lot of Unity systems and APIs were still traditional GameObject style and hard/expensive to access from within ECS or vice versa. Baking assets into Entity Scene format introduced extra complexity.
I am of the opinion that DOTS ECS is good for the future of game development in Unity, but current transition era is problematic.

#### Den of Wolves Destruction System

Goal was to give tech artists tools to create destructible objects, and to allow various effects on trigger, such as object replacement with more detailed destroyed objects, and cheap primitive network syncing. To avoid load on dedicated servers, Destruction was to use custom sync rather than our standard NetEntity sync.
Achieved with a client-only destruction sim approach. Client sim sends messages to server and other clients indicating destroyed objects. Server acts as message broker and bookkeeper. This partial syncing was fine as long as destruction did not significantly affect bullet hits, player collisions or health. Ironically it was later decided to pivot to Peer-to-Peer networking.

#### GTFO Flyer pathfinding

Goal was to enable free movement throughout the entire volume of the rooms of the complex.
Achieved efficient pathfinding through volumes by dividing the level into multiple regular grids based on rooms, creating a sparse data structure. I used hierarchical pathfinding.Combined with clustering cells and bitpacking this allowed low memory usage, high data locality, and high performance. Each gridcell had a 4bit distance value, creating a distance field, to allow pathing for various size flyers.

### Programmer at Codeglue, Rotterdam, 2017 - 2021

Various porting projects and in-house projects: Most challenging was Escapists2 to mobile as it required extensive networking changes and extreme optimization efforts.
The Shadowrun port was another large project requiring extensive UI changes.
Various other in-house ip projects and gamejams.

### Programmer at DoubleDutch Games, Hilversum, 2016

Porting SpeedRunners to XboxOne and Fuze.
Integrating platform systems such as: networking, matchmaking, application lifecycle management, cloud saves, achievements, voice chat, etc.
Technical Requirements (TRC) implementation, testing and bugfixes.

### Programmer at Righteous Games, Eindhoven, 2015

Implementation and optimization of the Willem II Passage Occulus Rift VR sim and attached Arduino bike sensor system.
Designing and implementing gameplay for various logic and spatial awareness puzzles for an in-house ip puzzle-detective exploration game prototype targeted to tablets.

### Indie. iO, 2012 - 2014

Collaboration with Gamious, Amsterdam. Developing level editing tools, UI, and other game systems. Drafting and implementing levels. Conceptualizing novel ways to combine existing game mechanics. Developing control schemes for gamepad and touchscreen. For PC, Mobile and Ouya.

### Internships

Little Chicken, Amsterdam 2012  
Blewscreen, Tilburg 2010

### Education

HBO Bachelor HBO-ICT major + Game Design and Technology minor at Fontys University of Applied Sciences in Eindhoven
