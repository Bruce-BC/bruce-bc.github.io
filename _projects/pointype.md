---
layout: page
title: Pointype
description: A macOS app that searches the text in open windows and takes you to the match.
img:
importance: 3
category: software
related_publications: false
---


<p class="pf-meta">Personal project · 2026 · private source</p>

<p class="pf-lead">Type some text, and Pointype searches your open windows for it, lists each match with its app, window and position, and takes you to the one you choose.</p>

It is a global text search for macOS that opens from a shortcut panel or the command line. I set the requirements and review the app against them. I built it for my own use, and the source code is private.

## Global search

- Finds text in covered windows, minimized windows and hidden apps.
- Skips password fields.
- Gives the same results in the search panel and in the `pointype find <text>` command.

{% include workflow.liquid id="pointype_flow" %}

## Click by typing

It can also click a button or link in the front window when you type its text.

## Limits

- Windows in other macOS Spaces cannot be read; Pointype reports how many there are.
- It cannot find text inside images or in apps that provide no accessibility information.
- Moving to a match inside a background tab works only in some cases.

Modelled on the behaviour of an existing commercial app.
