---
layout: page
title: Zonepad
description: A macOS app that places windows with the keyboard alone.
byline: Personal project, 2026. Public, v0.9.0.
category: software
---

Zonepad places Mac windows without the mouse: choose a monitor, a split, then a zone.

<figure class="pf-demo">
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="{{ '/assets/img/projects/zonepad-place-still.png' | relative_url }}">
    <img src="{{ '/assets/img/projects/zonepad-place.gif' | relative_url }}" width="800" height="314" alt="Zonepad placing an editor window by keyboard: the second monitor, a four-way split, then the bottom-left zone">
  </picture>
  <figcaption>Choosing a monitor, a split and a zone from the keyboard. Drawn from the app's own overlay with placeholder windows.</figcaption>
</figure>

<ul class="pf-links">
  <li><a href="https://github.com/Bruce-BC/zonepad">Source code</a></li>
  <li><a href="https://github.com/Bruce-BC/zonepad/releases/tag/v0.9.0">v0.9.0 release</a></li>
</ul>

## What it does

- Places several windows in one pass.
- Finds a window with the window picker.
- Saves favourites and custom splits.

## How it was built

It is a Swift 6 app for macOS 14 and later, in English and Korean, with more than 1,100 automated tests. I wrote numbered requirements, Claude Code wrote most of the code, and each round of my review opened the next set of requirements.

It is free for personal use and the source can be read, but the licence is not an open one.
