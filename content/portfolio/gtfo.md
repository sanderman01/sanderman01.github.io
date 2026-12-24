---
title: "GTFO"
description: "Hardcore co-op horror FPS"
studio: "10 Chambers"
youtube: "dhMw5Zb6hZs"
image: images/video/dhMw5Zb6hZs.jpg
weight: 20
---
GTFO is a hardcore cooperative horror shooter that throws you from gripping suspense to explosive action in a heartbeat. Stealth, strategy, and teamwork are necessary to survive in your deadly, underground prison. Work together or die together.

I was recruited to 10 Chambers in April 2021 to help develop GTFO to its 1.0 release in December that year, and beyond. I worked on the following areas:
* Various gameplay bugfixes and diagnosing crash dumps
* Improvements and fixes for the Glue Gun
* Designed and implementated a player stamina system  (Goal was to disincentivise kiting enemies during combat, but also not to hinder non-combat exploration of the complex outside of combat)
* Collaboration with Gameplay Designers to implement functionality for the abilities of the end boss of Rundown 6.0, an enemy commonly known as the Kraken or Nemesis.
* Designed and implementated a pathfinding system through 3D volumes to be used by flying enemies of varying sizes.  
I started out using a oct-tree approach, but then replaced that with a simpler system where each room has its own corresponding regular grid and each cell has a distance value to the nearest wall or other solid obstacle.  Using multiple regular grids covering rooms rather than one big grid covering the entire level resulted in something resembling a sparse data structure, while retaining simplicity, performance, and limiting memory usage. For pathfinding I used a hierarchical approach, calculating high-level paths from room to room, and lower level paths only within the room and to the players or to the door/passage into the next room, both using a variant of A-Star.

We released GTFO 1.0 on Steam in December 2021.

