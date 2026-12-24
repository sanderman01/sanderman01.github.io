---
layout: post
title: Space background shader in Unreal Engine
date: 2026-08-12 16:00
author: sanderman0
comments: true
tags: [game development, hlsl, raymarching, shaders, unreal engine]
---
Been playing around in Unreal Engine. I'm really more of a gameplay and generalist programmer, rather than a rendering programmer or tech-artist, but it's nice to do some shader stuff once in a while just for fun.

This clip shows a space background sky-sphere drawn using a material containing hlsl shader code in a Custom Node.

<video controls style="max-width:100%" title="Video clip showing the space background shader" src="{{ site.url }}/assets/videos/space-background-shader.mp4"></video>

There are several benefits to doing this in a sky-sphere material rather than drawing these using regular objects and materials:

1. Most importantly: Background geometry can be quite large and far away. Drawing these normally can result in problems with the camera far clip range. Doing this in a custom shader we can instead ensure that merely the sky-sphere is within camera clip range, and the actual background objects can be rendered without being affected by camera clip range at all. This means the camera clip range can be set to the optimal value for the playable scene geometry and we can use the same camera for both background and foreground without clipping issues.

2. Having all background objects as part of a sky-sphere material with Is Sky set to true, makes them contribute to the Sky Light system. This eg. allows some light from the sun reflecting off the earth to light scene geometry even in areas normally not lit by the sun directional light.

3. Having the entirety of the background contained in the sky-sphere is nice for scene organisation. Yes.. you can put actors into scene folders in the outliner, but Unreal opens all scene folders when loading the scene.

4. Since you're doing a custom material anyway, you might as well add some cool features like cloud cover and atmospheric scattering.

Remarks:

* This could be done in blueprint nodes... but do you really want to unleash such spaghetti on co-workers or your future self?
* I wrote this for fun and practice in my own time. It is not production ready, nor intended to be. It could probably be improved and optimized a lot more. The colors and lighting could be more correct, physically accurate, etc.
* No LLM or other AI were used in this project.
* Earth texture from <https://science.nasa.gov/earth/earth-observatory/collections/blue-marble/> Levels adjusted with GNU Image Manipulation Program.
* It turns out to be quite hard to make a realistic Earth low-orbit scene, as in this case you need very big detailed textures in memory. 16k is already a big texture size but is not enough. I started at 400km altitude but had to raise it significantly before it looked good. Either cut texture size by only showing one part of Earth, or use some texture LOD mechanism, or mitigate low texture resolution using a more stylized look rather than realistic. Here I already added some stylization in some areas.

Custom Node Gist: <https://gist.github.com/sanderman01/8b1ea1add1f46092ad797e6bf1f173ca>

*Migrated from socials: [LinkedIn](https://www.linkedin.com/feed/update/urn:li:activity:7493335523458109440/), [Bluesky](https://bsky.app/profile/averbeek.bsky.social/post/3msvj7vs2ek2k)*
