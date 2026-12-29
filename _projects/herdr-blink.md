---
layout: page
title: herdr-blink, extended
description: A fork of an open-source terminal session switcher, extended with a project view, safe closing and Korean input support.
byline: Personal project, December 2026. My changes are not published yet.
category: software
---

I run many agent sessions in a terminal workspace called herdr. herdr-blink, by dartyuhov (MIT), is a quick picker for jumping between them. I wanted to see how the projects were going, not just where the sessions were, so I forked it.

{% capture about_view %}One line per project: progress, finished and total units, state, live sessions and who is on it. Projects in trouble come first. Enter jumps to the session that needs attention.{% endcapture %}
{% capture cap %}herdr-blink running on sample data. {{ about_view }}{% endcapture %}
{% include project-view.liquid caption=cap caption_phone="Redrawn for a phone from the same sample data. One line per project. Projects in trouble come first." %}

<dl class="pf-defs">
  <div><dt>Project view</dt><dd>Projects open into flows and units; one key switches between a short and a detailed line.</dd></div>
  <div><dt>Safe closing</dt><dd>Close one session or many from the picker. Protected sessions are shown first, and the last batch can be reopened.</dd></div>
  <div><dt>Korean input</dt><dd>Shortcuts work while Korean input is on; the input source is switched and put back.</dd></div>
</dl>

Also added: session info and live preview, moving a session to another project with undo, a script for remote machines, and a Korean guide.

## From the original

The fuzzy picker, attention-first order, agent logos and the workspace and repository trees are dartyuhov's work. [Original project](https://github.com/dartyuhov/herdr-blink)

40 commits, about 13,000 added lines. Test functions went from 47 to 203; the last recorded run passed 178 of 178. Sessions on remote machines do not show up in the local picker yet.
