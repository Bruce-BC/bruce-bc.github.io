---
layout: page
title: Zonepad
description: A macOS app that places windows with the keyboard alone.
img:
importance: 2
category: software
related_publications: false
---


<p class="pf-meta">Personal project · 2026 · public v0.9.0</p>

<p class="pf-lead">A macOS app that places windows with the keyboard alone: choose a monitor, a split, then a zone.</p>

It is a Swift 6 app for macOS 14 and later, in English and Korean, with more than 1,100 automated tests. I wrote numbered requirements and reviewed each round; AI agents wrote most of the code. Version 0.9.0 is public, free for personal use, and its source can be viewed: [source code](https://github.com/Bruce-BC/zonepad) · [v0.9.0 release](https://github.com/Bruce-BC/zonepad/releases/tag/v0.9.0).

<figure class="pf-demo">
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="{{ '/assets/img/projects/zonepad-place-still.png' | relative_url }}">
    <img src="{{ '/assets/img/projects/zonepad-place.gif' | relative_url }}" width="800" height="314" alt="Zonepad placing an editor window by keyboard: the second monitor, a four-way split, then the bottom-left zone">
  </picture>
  <figcaption>Choosing a monitor, a split and a zone from the keyboard. Drawn from the app's own overlay with placeholder windows.</figcaption>
</figure>

## Features

- Places several windows in one pass.
- Finds a window with the window picker.
- Saves favourites and custom splits.

## How it was developed

{% include workflow.liquid id="zonepad_development" %}

## Limits

Zonepad runs on macOS only. The licence covers free personal use; it is not an open licence.
