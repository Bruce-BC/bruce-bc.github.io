---
layout: page
title: Pointype
description: A macOS app that searches the text in open windows and takes you to the match.
img:
importance: 3
category: software
related_publications: false
mermaid:
  enabled: true
  zoomable: true
---

<link rel="stylesheet" href="{{ '/assets/css/portfolio.css' | relative_url }}?v={{ site.time | date: '%s' }}">

<p class="pf-meta">Independent · 2026 · Source release in preparation</p>

<p class="pf-lead">Type some text, and Pointype searches your open windows for it, lists each match with its app, window and position, and takes you to the one you choose.</p>

<div class="pf-facts">
  <div>
    <h2>My role</h2>
    <p>I set the requirements and review the app against them.</p>
  </div>
  <div>
    <h2>What I built</h2>
    <p>A global text search for macOS, available from a shortcut panel and from the command line.</p>
  </div>
  <div>
    <h2>Status</h2>
    <p>Source release in preparation. 70 of 75 requirements pass.</p>
  </div>
</div>

## Global search

- Finds text in covered windows, minimized windows and hidden apps.
- Skips password fields.
- Gives the same results in the search panel and in the `pointype find <text>` command.

<div class="project-tool-workflow" data-workflow-id="pointype_flow" markdown="1">

```mermaid
flowchart LR
    typed_text[Typed text] --> window_search[Search open windows]
    window_search --> match_list[List app, window and position]
    match_list --> go_to_match[Go to the chosen match]
    class window_search,match_list,go_to_match project-tool-node
```

{% include project_tool_explorer.liquid project=page.slug workflow="pointype_flow" %}

</div>

## Click by typing

It can also click a button or link in the front window when you type its text.

## Limits

- Windows in other macOS Spaces cannot be read; Pointype reports how many there are.
- It cannot find text inside images or in apps that provide no accessibility information.
- Moving to a match inside a background tab works only in some cases.

Modelled on the behaviour of an existing commercial app.
