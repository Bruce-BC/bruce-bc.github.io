---
layout: page
title: Pointype
description: A macOS app for finding and clicking anything on screen by typing its text.
img:
importance: 3
category: software
related_publications: false
mermaid:
  enabled: true
  zoomable: true
---

<link rel="stylesheet" href="{{ '/assets/css/portfolio.css' | relative_url }}?v={{ site.time | date: '%s' }}">

<p class="pf-meta">Independent · 2026 · Private v0.1.0</p>

<p class="pf-lead">A macOS app for finding and clicking anything on screen by typing its text, without using the mouse.</p>

<div class="pf-facts">
  <div>
    <h2>My role</h2>
    <p>I set the requirements and review the app against them.</p>
  </div>
  <div>
    <h2>What I built</h2>
    <p>A search across buttons, links and text in open windows.</p>
  </div>
  <div>
    <h2>Status</h2>
    <p>Private prototype. 70 of 75 requirements pass.</p>
  </div>
</div>

## Workflow

<div class="project-tool-workflow" data-workflow-id="pointype_flow" markdown="1">

```mermaid
flowchart LR
    typed_text[Typed text] --> window_search[Search open windows]
    window_search --> matching_items[Matching buttons, links and text]
    matching_items --> keyboard_click[Click from the keyboard]
    class window_search,matching_items,keyboard_click project-tool-node
```

{% include project_tool_explorer.liquid project=page.slug workflow="pointype_flow" %}

</div>

## Limits

Private prototype, modelled on the behaviour of an existing commercial app. Not distributed.
