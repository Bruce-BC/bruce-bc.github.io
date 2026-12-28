---
layout: page
title: Vibe Coding
permalink: /vibe-coding/
description: How I work with Claude Code and Codex, and what I have built with them.
nav: true
nav_order: 5
overview_groups:
  - { name: Session operations, files: 30, rules: 490 }
  - { name: Research and analysis, files: 57, rules: 219 }
  - { name: Field rules, files: 33, rules: 107 }
  - { name: Product and development, files: 15, rules: 153 }
  - { name: Skills and automation, files: 12, rules: 25 }
  - { name: Roles, files: 7, rules: 26 }
---

I write code every day with two AI agents, Claude Code and Codex, and the rulebook they both read decides which one does what. Claude Code keeps the jobs that need it: changes to the agent system's own code and settings, and anything that goes into my research notes. Codex is the general builder, and its model is matched to the job, from a light one for fixed lookups to the strongest for reworking rules that depend on each other. Remaining usage only decides between them when either could take a job. A lead session plans the work and checks what comes back.

For six years my work was bioinformatics: genomes, microbiomes, single-cell data. The habits that work came with me: write down the question first, decide what counts as done, and check the result against something independent. With the agents, those habits now reach well past analysis. This year I have shipped a macOS app, built a second one for my own use, reworked an open-source terminal tool and designed a genome database for my company.

On most days I work less like one analyst and more like a small team. I set the goals and the acceptance tests, the sessions do the building, and I review what comes back. In effect, I can work as a team of one.

<p class="pf-aside">Over 30 days to 7 December 2026 I ran 744 Claude Code sessions and 356 Codex sessions. The rulebook behind them has about 2,500 commits since 25 November 2026, more than 1,000 numbered rules and 213 test files.</p>

## How the work is organized

The pictures below are redrawn from the diagrams I keep for my own rulebook. Internal file names, rule IDs and project names are replaced with plain labels.

### 1. One rulebook, two agents, one lead

<figure class="pf-fig">
  <div class="vc-split" role="img" aria-label="One shared rulebook feeds both Claude Code and Codex">
    <div class="vc-split__top">Shared rulebook<span>rules looked up by ID, same text for both agents</span></div>
    <div class="vc-split__pair">
      <div>Claude Code<span>own loader and hooks</span></div>
      <div>Codex<span>own loader and hooks</span></div>
    </div>
  </div>
  {% include workflow.liquid id="lead_worker_handoff" %}
  <figcaption>Redrawn. A session is a lead or a worker by its job, not by which agent it runs on. Workers do not stop to ask mid-way; open questions go into the report.</figcaption>
</figure>

### 2. Each task loads only the rules it needs

<figure class="pf-fig">
  <ol class="vc-layers" aria-label="Rule layers from always-read to rarely-read">
    <li class="is-read"><b>Entry</b> Principles, permissions and task routing. Always read.</li>
    <li class="is-read"><b>Task family</b> Role lookup, common tasks or new work. One branch is read.</li>
    <li class="is-read"><b>Mid-scope</b> Rules for the task, its tools and its output.</li>
    <li><b>Narrow</b> Detailed procedures, read when a step reaches them.</li>
    <li><b>Special</b> Conditions that only some tasks meet.</li>
  </ol>
  <div class="vc-bars" role="img" aria-label="Context used at session start fell from 48,899 to 30,284 tokens">
    <p>Context used when a session starts</p>
    <div class="vc-bar" style="--v: 100%"><span>Before</span><b>48,899 tokens</b></div>
    <div class="vc-bar vc-bar--after" style="--v: 62%"><span>December 2026</span><b>30,284 tokens</b></div>
  </div>
  <figcaption>Redrawn. A check fails the rulebook if any path from the entry needs more than four steps. Most of the token saving came from turning off unused plugins and connectors.</figcaption>
</figure>

### 3. Checks that run without me

<figure class="pf-fig">
  <table class="vc-checks">
    <thead><tr><th>When a session…</th><th>the check…</th></tr></thead>
    <tbody>
      <tr><td>receives a password or token in chat</td><td>blocks it before it is stored</td></tr>
      <tr><td>gets a one-line order with no goal</td><td>asks for the goal and done criteria first</td></tr>
      <tr><td>starts an analysis</td><td>requires a written plan</td></tr>
      <tr><td>tries to push with unverified items</td><td>stops the push</td></tr>
      <tr><td>edits a shared file another session holds</td><td>holds it until the other session is done</td></tr>
      <tr><td>ends its turn with work left and no wait line</td><td>sends it back once</td></tr>
    </tbody>
  </table>
  <figcaption>Redrawn from my session hooks, with generic wording. I set each check from patterns in my own session logs.</figcaption>
</figure>

### 4. A correction becomes a rule, then a test

<figure class="pf-fig">
  {% include workflow.liquid id="correction_ladder" %}
  <figcaption>Redrawn. Every correction I make gets an ID and a cause. 127 corrections are logged so far; 21 of them were repeats, and repeats are what move a fix up the ladder.</figcaption>
</figure>

### 5. Seeing the whole rulebook

<figure class="pf-fig">
  <div class="vc-screen" role="img" aria-label="Policy Overview screen: totals and rule groups, one dot per file">
    <div class="vc-screen__bar"><span></span><span></span><span></span> Policy Overview</div>
    <div class="vc-screen__body">
      <ul class="vc-kpi">
        <li><b>158</b> active files</li>
        <li><b>1,020</b> numbered rules</li>
        <li><b>255</b> task defaults</li>
        <li><b>56</b> paths to confirm</li>
      </ul>
      <ul class="vc-groups">
        {%- for g in page.overview_groups -%}
          <li>
            <span class="vc-groups__name">{{ g.name }}</span>
            <span class="vc-dots" aria-hidden="true">{% for i in (1..g.files) %}<i></i>{% endfor %}</span>
            <span class="vc-groups__n">{{ g.files }} files · {{ g.rules }} rules</span>
          </li>
        {%- endfor -%}
      </ul>
    </div>
  </div>
  <figcaption>Redrawn with the real totals from 18 December 2026 and generic group names. The working version is a browser app with a network view, a change-impact view and a rule explorer; one dot is one file.</figcaption>
</figure>

### 6. One screen for every project

With many sessions open, the question I ask most is not "which session" but "how far along is each project". The session switcher I use, herdr-blink, could not answer that, so I forked it and added a project view: one line per project with its progress, state, live sessions and who is working on it.

<figure class="pf-fig">
{% include project-view.liquid %}
<figcaption>Redrawn with fictional project names. The progress comes from the same rulebook tools that track each piece of work. <a href="{% link _projects/herdr-blink.md %}">The herdr-blink case</a> separates what I added from the original project.</figcaption>
</figure>

## What came out of it

### Zonepad, a macOS app

<p class="pf-meta">Public v0.9.0 · Swift 6, macOS 14 and later · more than 1,100 automated tests</p>

Places windows with the keyboard alone: pick a monitor, a split, then a zone. I wrote the numbered requirements and reviewed every round; the agents wrote most of the code. [The Zonepad case]({% link _projects/zonepad.md %}) · [Source](https://github.com/Bruce-BC/zonepad)

<figure class="pf-demo">
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="{{ '/assets/img/projects/zonepad-place-still.png' | relative_url }}">
    <img src="{{ '/assets/img/projects/zonepad-place.gif' | relative_url }}" width="800" height="314" alt="Zonepad placing an editor window by keyboard: the second monitor, a four-way split, then the bottom-left zone">
  </picture>
  <figcaption>Choosing a monitor, a split and a zone from the keyboard. Drawn from the app's own overlay with placeholder windows.</figcaption>
</figure>

### Also built this way

<dl class="pf-list">
  <dt><a href="{% link _projects/herdr-blink.md %}">herdr-blink, extended</a> <span>fork of an MIT project · 40 commits in three days</span></dt>
  <dd>A terminal session switcher I extended with the project view above, safe closing and Korean input support. Its Rust test functions went from 47 to 203.</dd>
  <dt><a href="{% link _projects/pointype.md %}">Pointype</a> <span>macOS app · for my own use</span></dt>
  <dd>Global text search: type some text, see where it appears across open windows, and jump to the match.</dd>
  <dt><a href="https://github.com/Bruce-BC/literature-atlas">Literature Atlas</a> <span>public · MIT</span></dt>
  <dd>Maps a Zotero library for reading and search.</dd>
  <dt><a href="{% link _projects/genome-database.md %}">Genome database</a> <span>MicrobiotiX · in development</span></dt>
  <dd>Links genome files to their samples, quality checks and analysis history. I designed it and built it with these agents.</dd>
</dl>

The agents write most of the code, but the requirements, the acceptance tests and the final review are mine. The rules cut down how much I have to watch; they do not take away the checking.

More detail: [AI-agent engineering]({% link _projects/ai-agent-engineering.md %}) · [herdr-blink case]({% link _projects/herdr-blink.md %})
