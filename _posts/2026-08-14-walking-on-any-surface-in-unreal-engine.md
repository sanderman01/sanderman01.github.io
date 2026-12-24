---
layout: post
title: Walking on any surface in Unreal Engine
date: 2026-08-14 17:58
author: sanderman0
comments: true
tags: [game development, software development, unreal engine]
---
More Unreal Engine.  
This is a project demonstrating how to make a player character walk on any surface. Potential gameplay use cases: parkour on walls, ceilings, spaceship hulls, dreamworlds, MC Esher paintings...

Github repo: <https://github.com/sanderman01/ue5-magboots-parkour>

<video controls style="max-width:100%" title="Video clip showing a first-person view with the player character running on slopes, walls, and a vertical loop-de-loop" src="{{ site.url }}/assets/videos/walk-on-any-surface.mp4"></video>

Here's a TLDR on how I solved this:

1. Shoot a ray from the character's feet in the character's down direction.

2. From the surface hit normal, invert to determine the new gravity direction, and adjust the gravity direction value in the CharacterMovement component. If standing on a surface and jumping, this will make the character fall towards the surface, rather than to the -Z axis.

3. To make our character's body and camera view work behave as desired and point the right way up (or down, or sideways), adjust Control Rotation in the PlayerController, based on the gravity direction. Use cross-product between the Forward vector and the new Up vector to determine the new Right vector. This means character and camera view roll will align to the surface. At this point our Control Rotation is still buggy because the camera manager is messing it up.

4. Liberate the camera view and control inputs from the oppressive Z axis by overriding PlayerCameraManager::ProcessViewRotation. Apply pitch, yaw, roll inputs relative to the current rotation, rather than constructing a new rotation oriented around the Z axis every frame.

*Migrated from socials: [LinkedIn](https://www.linkedin.com/feed/update/urn:li:activity:7494090008262430720/), [Bluesky](https://bsky.app/profile/averbeek.bsky.social/post/3mt74gnqaes2b)*
