---
layout: post
title: Solar system simulation with Unreal MassEntity
date: 2026-05-23 18:10
author: sanderman0
comments: true
tags: [ecs, game development, mass entity, software development, unreal engine]
---
Over the past several days I studied and played around with the MassEntity framework in Unreal Engine 5.7.

[![Orbits animation scene simulating orbits of inner planets and ten thousand asteroids]({{ site.url }}/assets/images/mass-entity/solar-system.jpg)]({{ site.url }}/assets/images/mass-entity/solar-system.jpg)

MassEntity is Unreal's highly performant, data-oriented framework designed to simulate thousands of agents (like dense crowds or flocks, or traffic, or in this case celestial bodies) in real-time without the heavy CPU cost of traditional actors. Similar to the ECS/DOTS stack in Unity, Bevy, or Flecs and EnTT.

Using MassEntity I implemented a fun little solar system simulation, to experiment, stress-test, and as an educational example.

Check my project repo: <https://github.com/sanderman01/unreal-crowds>

The simulation aims to look fairly realistic with orbital inclination and other angles, but is not aiming to be scientifically accurate in areas such as body size, distance or orbital body positions relative to each other at any specific date. The planets have orbital elements manually specified in their data asset. Asteroids are generated with pseudo-random orbital elements values.

For this sim I adapted some orbital trajectory math from an old project of mine and integrated it into Unreal Engine MassEntity's way of doing things. All orbits are "on-rails" meaning that they are being simulated based on their keplerian orbital elements values and a time value, rather than iteratively based on a body's position, velocity and gravity. This means it is possible to easily pause, fast-forward or rewind the simulation simply by adjusting the time value. (Though I have not created a UI to allow the user to do so yet)

For organisation and performance, fragments related to orbital bodies were split into those that would change rarely, and those that would change frequently. A system that will only read and not modify a specific type of fragment can access that fragment as ReadOnly rather than ReadWrite, allowing for copying and better parallelization. Smaller structs also help with cpu-cache efficiency.

Since most orbital elements are set once and do not change, some math work can be done only once and cached. The orientation matrix basically stores the elliptical 'shape' of the orbit in a way we can easily use for later calculations. That matrix is then re-used on every frame, both to calculate the current position in the orbit based on the current time value, and to calculate the other orbit positions for drawing the orbit trajectory lines.

Unreal MassEntity much like other ECS frameworks runs mostly on the CPU. Calculations like in this orbits example are highly parallelizable and thus could run much more efficiently on the GPU, using compute-, vertex-, or even pixel-shaders. That comes at a cost of reduced flexibility regarding interactions with other actors and game mechanics. For particle systems and other visual effects, this is usually not a problem. But other game mechanics require much more interactivity. For those cases, a highly efficient CPU based framework for simulating large numbers of agents is very valuable.

Want to know more about Data-Oriented Design? Watch the legendary talk by Mike Acton: <https://www.youtube.com/watch?v=rX0ItVEVjHc>

*Migrated from socials: [LinkedIn](https://www.linkedin.com/feed/update/urn:li:activity:7464014955974131712/), [Bluesky](https://bsky.app/profile/averbeek.bsky.social/post/3mmk4gpmhj22e)*
