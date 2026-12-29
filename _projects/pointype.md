---
layout: page
title: Pointype
description: A macOS app that searches the text in open windows and takes you to the match.
byline: Personal project, 2026. For my own use; the source code is private.
category: software
---

Type some text, and Pointype searches your open windows for it, lists each match with its app, window and position, and takes you to the one you choose. It opens from a shortcut panel or the command line.

{% include workflow.liquid id="pointype_flow" %}

## Global search

- Finds text in covered windows, minimized windows and hidden apps.
- Skips password fields.
- Gives the same results in the search panel and in the `pointype find <text>` command.

## Click by typing

It can also click a button or link in the front window when you type its text.

It cannot read windows in other macOS Spaces, text inside images, or apps that provide no accessibility information.

I set the requirements and review the app against them; Claude Code wrote most of the code. Modelled on the behaviour of an existing commercial app.
