---
layout: page
title: herdr-blink, Extended
description: A fork of an open-source terminal session switcher, extended with a project progress view, safe closing and Korean input support.
img:
importance: 4
category: software
related_publications: false
---

<p class="pf-meta">Personal project · December 2026 · Runs on my machine · Source not yet published</p>

I run many AI agent sessions at once inside herdr, a terminal workspace manager. [herdr-blink](https://github.com/dartyuhov/herdr-blink) by dartyuhov is a small MIT-licensed switcher for those sessions: a fuzzy picker that lists the sessions waiting for attention first, with each agent's logo. I forked it and turned it into the place where I manage the sessions, not only jump between them.

## What I added

The original project already had the fuzzy picker, the attention-first ordering, the agent logos and the workspace and repository trees. Everything below is my work, on the fork's `overview` branch.

<dl class="pf-list">
  <dt>Project view</dt>
  <dd>A fourth view with one line per project: a progress bar, percent done, finished and total work units, state, the number of live sessions and who is working on it. Projects open into flows and units, and one key switches between a compact and a detailed line. Projects in trouble sort to the top.</dd>
  <dt>Panel actions</dt>
  <dd>Session info, a live preview, moving a session to another project with undo, a list of unassigned sessions and background refresh.</dd>
  <dt>Safe closing</dt>
  <dd>Close the selected or marked sessions, or every retired idle one, from the picker. A confirmation screen shows protected sessions, closing goes through my own policy tool, and the last batch can be reopened.</dd>
  <dt>Korean input</dt>
  <dd>While the picker is open it switches macOS to an English input source so the shortcut keys work, and restores the previous source when it closes.</dd>
  <dt>Remote hosts</dt>
  <dd>A script that builds and installs the picker on a remote machine reached over SSH.</dd>
  <dt>Korean guide</dt>
  <dd>A user guide in Korean.</dd>
</dl>

## The project view

<figure class="pf-fig">
<pre class="vc-term" aria-label="Project view with fictional project names">
PROJECT          PROGRESS            %  UNITS  STATE     SESS  OWNERS
plate-reader     ▓▓▓▓▓▓▓▓▓▓▒▒░░░░   62%   5/8  active       3  a:opus b:codex
figure-kit       ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓  100%   6/6  done         0  -
window-tool      ▓▓▓▓xx░░░░░░░░░░   25%   2/8  blocked      2  c:sonnet
reading-list     ▓▓▓▓▓▓▓▓░░░░░░░░   50%   3/6  dormant      0  -
</pre>
<figcaption>Redrawn with fictional project names. The view computes nothing itself: it reads a progress file that my policy tools export, refreshes it when it is more than a minute old and marks it stale after fifteen.</figcaption>
</figure>

## Status

<dl class="pf-list">
  <dt>Running</dt>
  <dd>The <code>overview</code> branch is built and installed as the switcher on my machine. All feature branches, including the project panel, are merged into it.</dd>
  <dt>Not yet published</dt>
  <dd>My public fork on GitHub still holds only the original code. My commits are not pushed yet.</dd>
  <dt>Not done</dt>
  <dd>Live sessions on remote machines do not yet appear in the local picker.</dd>
</dl>

## Size of the change

40 commits between 26 and 28 December 2026, about 13,000 added lines across 29 files. The number of Rust test functions went from 47 to 203, and the last recorded test run passed 178 of 178.

## Limits

This is a personal tool shaped around my own way of running sessions. The original author's work is credited above; the license is MIT.
