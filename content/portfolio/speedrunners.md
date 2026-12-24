---
title: "SpeedRunners"
description: "Racing platformer port to Xbox One and Fuze"
studio: "DoubleDutch Games"
youtube: "BDGzN0fRQI0"
image: images/video/BDGzN0fRQI0.jpg
weight: 50
---
Speedrunners is a multiplayer side-scrolling game where you try to run faster than the other guys until they drop off-screen and they explode. It is great fun. It is huge! Trust me. You'll love it!

My contract at DoubleDutch Games was to help them port their game SpeedRunners to the consoles. There are a lot of issues to tackle when porting to these platforms, even when using a reasonably portable game engine like Unity3D. The game has a rather large legacy codebase, being originally created in XNA and later ported to MonoGame and then to Unity.

Personally, I worked on the Fuze and Xbox One ports, adapting existing code or writing new code to integrate with various systems on these platforms. Platform holders are strict about their Technical Requirements Checklists. They require a lot of changes to the game to ensure it interacts with existing systems on the platform and to ensure the game behaves as expected. This involved such things as:

* Application Lifecycle Management  
  *eg. constrain/suspend/resume*
* Active User Management and User Privileges handling  
  *eg. ensure that game state, local game saves, cloud saves and other user data is handled correctly, at all times. This includes many unpredictable situations such as system users being switched out mid-game or a user being forcefully logged out due to remote events, among others.*
* Peer to Peer networking
* Matchmaking
* Voice Chat
* Friends Lists and Presence Management
* Events and Achievements systems within the game, and configuration in the back-end
* Ensuring correct platform and language dependent terms and imagery within the game  
  *eg. for popup notifications or to refer to things like controller buttons*
* Reading messy documentation about above mentioned platform APIs and conventions.
* A huge amount of time bughunting and fixing
  
Sometimes this involved writing translation wrappers around platform specific systems, so that the base game could access them in using a platform independent interface. In many other situations, we were not so lucky and invasive changes in the core of the game were required. From new UI screens to large changes of existing systems.

Porting an existing PC game to consoles can be a huge amount of work. Working on this project has definitely give me more perspective on games ported to/from console not only as developer but also as a gamer.

[SpeedRunners is developed by DoubleDutch Games and published by tinyBuild.](http://www.tinybuild.com/speedrunners)
