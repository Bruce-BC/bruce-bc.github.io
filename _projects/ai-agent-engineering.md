---
layout: page
title: AI-Agent Engineering
description: Shared rules, automatic checks and written handoffs that keep AI coding agents accountable.
img:
importance: 1
category: software
related_publications: false
---


<p class="pf-meta">Independent · In daily use</p>

<p class="pf-lead">AI coding agents forget instructions, lose context and report work as finished when it is not. I built a system that makes Claude Code and Codex follow one shared set of rules and leave evidence of what they did.</p>

<div class="pf-facts">
  <div>
    <h2>My role</h2>
    <p>I write the rules and acceptance tests, and I review the results.</p>
  </div>
  <div>
    <h2>What I built</h2>
    <p>A shared rule set, automatic checks, session handoffs and a mistake log.</p>
  </div>
  <div>
    <h2>Measured result</h2>
    <p>Context used at the start of a session fell from 48,899 to 30,284 tokens in December 2026, mainly by turning off unused plugins and connectors.</p>
  </div>
</div>

## Workflow

{% include workflow.liquid id="agent_workflow" %}

## How it works

- Rules are loaded by task instead of all at once.
- Automatic checks run before commits and at the end of a session.
- Written handoffs carry the work from one session to the next.
- A lead agent assigns work and verifies it.
- A log turns repeated mistakes into rules or checks.

## Limits

The system reduces manual supervision; it does not remove it. Some mistakes have recurred.

## Related tools

- [Literature Atlas](https://github.com/Bruce-BC/literature-atlas) (public, MIT) maps a Zotero library for reading and search.
- herdr-blink: my extensions to [dartyuhov's open-source agent switcher](https://github.com/dartyuhov/herdr-blink).
