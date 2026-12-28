---
layout: page
title: AI-Agent Engineering
description: Shared rules, automatic checks and written handoffs that keep AI coding agents accountable.
img:
importance: 1
category: software
related_publications: false
---


<p class="pf-meta">Personal project · in daily use</p>

<p class="pf-lead">AI coding agents forget instructions, lose context and report work as finished when it is not. I built a system that makes Claude Code and Codex follow one shared set of rules and leave evidence of what they did.</p>

I write the rules and the acceptance tests and review the results; the system around them is a shared rule set, automatic checks, session handoffs and a log of my corrections. One measured effect: the context a session uses when it starts fell from 48,899 to 30,284 tokens in December 2026, mainly because I turned off plugins and connectors it did not use.

## Workflow

{% include workflow.liquid id="agent_workflow" %}

## How it works

- Rules are loaded by task instead of all at once.
- Automatic checks run before commits and at the end of a session.
- Written handoffs carry the work from one session to the next.
- A lead session assigns work and verifies it.
- A log turns repeated mistakes into rules or checks.

Each of these is drawn out on the [Vibe Coding page]({% link _pages/vibe-coding.md %}), with what came out of it. The system reduces how much I have to watch; it does not remove it, and some mistakes have come back after a fix.

## Related tools

- [herdr-blink, extended]({% link _projects/herdr-blink.md %}): my fork of an open-source session switcher, with a per-project progress view.
- [Literature Atlas](https://github.com/Bruce-BC/literature-atlas) (public, MIT) maps a Zotero library for reading and search.
