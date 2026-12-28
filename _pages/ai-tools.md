---
layout: page
title: AI & Tools
permalink: /ai-tools/
description: How I work with AI coding agents, and the tools I have built with them.
nav: true
nav_order: 5
---

<link rel="stylesheet" href="{{ '/assets/css/portfolio.css' | relative_url }}?v={{ site.time | date: '%s' }}">

<p class="pf-lead">AI coding agents forget instructions, lose context and report work as finished when it is not. I built a system that makes Claude Code and Codex follow one shared set of rules and leave evidence of what they did.</p>

<ol class="pf-flow">
  <li>Specification and tests</li>
  <li>Lead agent</li>
  <li>Worker agents</li>
  <li>Automatic checks</li>
  <li>My review</li>
</ol>

<p class="pf-loop">Repeated mistakes become new rules or checks, and the cycle starts again.</p>

<div class="pf-cards pf-cards--two">
  <div class="pf-card">
    <h3>How it works</h3>
    <ul>
      <li>Rules are loaded by task instead of all at once.</li>
      <li>Automatic checks run before commits and at the end of a session.</li>
      <li>Written handoffs carry the work from one session to the next.</li>
      <li>A lead agent assigns work and verifies it.</li>
      <li>A log turns repeated mistakes into rules or checks.</li>
    </ul>
  </div>
  <div class="pf-card">
    <h3>Measured result and limits</h3>
    <p>Context used at the start of a session fell from 48,899 to 30,284 tokens in December 2026, mainly by turning off unused plugins and connectors.</p>
    <p class="pf-label">The system reduces manual supervision; it does not remove it. Some mistakes have recurred.</p>
  </div>
</div>

[Read the AI-agent engineering case]({% link _projects/ai-agent-engineering.md %})

## Zonepad

<p class="pf-meta">Public v0.9.0 · Free for personal use, source viewable</p>

A macOS app that places windows with the keyboard alone: choose a monitor, a split, then a zone. [Read the Zonepad case]({% link _projects/zonepad.md %}) · [Source code](https://github.com/Bruce-BC/zonepad) · [v0.9.0 release](https://github.com/Bruce-BC/zonepad/releases/tag/v0.9.0)

<figure class="pf-demo">
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="{{ '/assets/img/projects/zonepad-place-still.png' | relative_url }}">
    <img src="{{ '/assets/img/projects/zonepad-place.gif' | relative_url }}" width="800" height="314" alt="Zonepad placing an editor window by keyboard: the second monitor, a four-way split, then the bottom-left zone">
  </picture>
  <figcaption>Choosing a monitor, a split and a zone from the keyboard. Drawn from the app's own overlay with placeholder windows.</figcaption>
</figure>

## Pointype

<p class="pf-meta">Built for my own use · Private source</p>

Type some text, and Pointype searches your open windows for it, lists each match with its app, window and position, and takes you to the one you choose. It can also click a button or link in the front window when you type its text. [Read the Pointype case]({% link _projects/pointype.md %})

## Literature Atlas

<p class="pf-meta">Public · MIT</p>

[Literature Atlas](https://github.com/Bruce-BC/literature-atlas) maps a Zotero library for reading and search.

## herdr-blink

<p class="pf-meta">Extensions to an open-source tool</p>

My extensions to [dartyuhov's open-source agent switcher](https://github.com/dartyuhov/herdr-blink).

The [Code page]({% link _pages/repositories.md %}) lists my public workflow and portfolio repositories.
