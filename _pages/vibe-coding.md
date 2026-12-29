---
layout: page
title: Vibe Coding
permalink: /vibe-coding/
description: How I work with Claude Code and Codex, and what I have built with them.
nav: true
nav_order: 5
overview_groups:
  - { name: Session operations, files: 30 }
  - { name: Research and analysis, files: 57 }
  - { name: Field rules, files: 33 }
  - { name: Product and development, files: 15 }
  - { name: Skills and automation, files: 12 }
  - { name: Roles, files: 7 }
---

I build software with two AI agents, Claude Code and Codex, and I give them different work. Claude Code does the long builds: it wrote most of the code in my two Mac apps and in my herdr-blink fork. Codex takes jobs I can hand over whole, and part of the upkeep of the rules both agents follow.

My own field is bioinformatics, and that is still my day job. What changed is how far I can go outside it. This year that meant a public Mac app, a genome database and a terminal tool. On my own, I could be a whole team.

<ul class="pf-links">
  <li><a href="#zonepad">Zonepad</a></li>
  <li><a href="#herdr-blink">herdr-blink</a></li>
  <li><a href="#pointype">Pointype</a></li>
  <li><a href="#literature-atlas">Literature Atlas</a></li>
  <li><a href="#genome-database">Genome database</a></li>
</ul>

## Keeping track of all of it

With this many sessions open, I stopped asking which one was running and started asking how far along each project was. So I added a view for that.

{% capture blink_link %}<a href="{% link _projects/herdr-blink.md %}">What I changed in the fork</a>{% endcapture %}
{% capture cap %}herdr-blink running on sample data. {{ blink_link }}{% endcapture %}
{% capture cap_phone %}herdr-blink sample data, redrawn for a phone. {{ blink_link }}{% endcapture %}
{% include project-view.liquid caption=cap caption_phone=cap_phone %}

## How the agents are kept in line

I wrote one rulebook for both agents and the tools that enforce it. The figures are simplified from my own; names inside them are placeholders.

### A job goes out with a brief and comes back checked

{% include workflow.liquid id="agent_handoff" %}

### Some mistakes are stopped before they happen

<dl class="vc-stops">
  <div><dt>A password is pasted into chat</dt><dd>blocked before it is stored</dd></div>
  <div><dt>A push still has unverified items</dt><dd>stopped</dd></div>
  <div><dt>Two sessions edit one shared file</dt><dd>the second one waits</dd></div>
  <div><dt>A session stops with work left</dt><dd>sent back once</dd></div>
</dl>

### A correction does not stay a comment

<figure class="vc-stairs">
  <ol>
    <li>note</li>
    <li>rule</li>
    <li>test</li>
    <li>automatic block</li>
    <li>cause removed</li>
  </ol>
  <figcaption>When the same mistake comes back, the fix moves one step right. 127 corrections logged; 21 were repeats.</figcaption>
</figure>

### I can see the whole rulebook at once

<figure class="vc-map">
  <ul>
    {%- for g in page.overview_groups -%}
      <li>
        <small>{{ g.files }} files</small>
        <b>{{ g.name }}</b>
        <span class="vc-dots" aria-hidden="true">{% for i in (1..g.files) %}<i></i>{% endfor %}</span>
      </li>
    {%- endfor -%}
  </ul>
  <figcaption>158 files and 1,020 rules on 18 December 2026, one dot per file. The other four are required reading for every session.</figcaption>
</figure>

## What I have built this way

<div class="vc-built" id="zonepad">
  <div class="vc-built__text">
    <h3>Zonepad</h3>
    <p>A Mac app that places windows with the keyboard alone. Public, v0.9.0, more than 1,100 automated tests.</p>
    <p class="vc-built__links"><a href="{% link _projects/zonepad.md %}">Case</a> <a href="https://github.com/Bruce-BC/zonepad">Source</a></p>
  </div>
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="{{ '/assets/img/projects/zonepad-place-still.png' | relative_url }}">
    <img src="{{ '/assets/img/projects/zonepad-place.gif' | relative_url }}" width="800" height="314" alt="Zonepad placing an editor window by keyboard: the second monitor, a four-way split, then the bottom-left zone">
  </picture>
</div>
<div class="vc-built" id="herdr-blink">
  <div class="vc-built__text">
    <h3>herdr-blink, extended</h3>
    <p>A session switcher by dartyuhov (MIT) that I forked. 40 commits in three days; test functions from 47 to 203.</p>
    <p class="vc-built__links"><a href="{% link _projects/herdr-blink.md %}">Case</a></p>
  </div>
  <div class="vc-built__wide-only">
    <img src="{{ '/assets/img/projects/herdr-blink-detail.png' | relative_url }}" width="928" height="427" alt="herdr-blink with one sample project opened: its units, their states and the agent working on each">
    <p class="pf-small">One sample project opened: its units, their state and the agent on each.</p>
  </div>
</div>
<ul class="pf-lines">
  <li id="pointype"><b>Pointype</b><span>Type some text, see it in every open window it can read, and jump there. For my own use.</span><a href="{% link _projects/pointype.md %}">Case</a></li>
  <li id="literature-atlas"><b>Literature Atlas</b><span>Maps a Zotero library for reading and search.</span><a href="https://github.com/Bruce-BC/literature-atlas">Source</a></li>
  <li id="genome-database"><b>Genome database</b><span>Built for MicrobiotiX; still in development.</span><a href="{% link _projects/genome-database.md %}">Case</a></li>
</ul>

The agents write most of the code. I decide what gets built, write the acceptance tests, and make the last check myself.

<p class="pf-small">In the 30 days to 7 December 2026: 744 Claude Code and 356 Codex sessions.</p>
