---
layout: page
title: Zonepad
description: A macOS app that places windows with the keyboard alone.
img:
importance: 2
featured: 6
category: software
related_publications: false
mermaid:
  enabled: true
  zoomable: true
---

<link rel="stylesheet" href="{{ '/assets/css/portfolio.css' | relative_url }}?v={{ site.time | date: '%s' }}">

<p class="pf-meta">Independent · 2026 · Public v0.9.0</p>

<p class="pf-lead">A macOS app that places windows with the keyboard alone: choose a monitor, a split, then a zone.</p>

<div class="pf-facts">
  <div>
    <h2>My role</h2>
    <p>I wrote numbered requirements and reviewed each round; AI agents wrote most of the code.</p>
  </div>
  <div>
    <h2>What I built</h2>
    <p>A Swift 6 app for macOS 14 and later, in English and Korean, with more than 1,100 automated tests.</p>
  </div>
  <div>
    <h2>Status</h2>
    <p>Public v0.9.0. Free for personal use, source viewable.</p>
    <p><a href="https://github.com/Bruce-BC/zonepad">Source code</a> · <a href="https://github.com/Bruce-BC/zonepad/releases/tag/v0.9.0">v0.9.0 release</a></p>
  </div>
</div>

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

<div class="project-tool-workflow" data-workflow-id="zonepad_development" markdown="1">

```mermaid
flowchart LR
    numbered_requirements[Numbered requirements] --> agent_implementation[Agent implementation]
    agent_implementation --> automated_tests[Automated tests]
    automated_tests --> round_review[My review of each round]
    round_review -->|Next round| numbered_requirements
    class numbered_requirements,agent_implementation,automated_tests,round_review project-tool-node
```

{% include project_tool_explorer.liquid project=page.slug workflow="zonepad_development" %}

</div>

## Limits

Zonepad runs on macOS only. The licence covers free personal use; it is not an open licence.
