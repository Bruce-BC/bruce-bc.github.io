---
layout: page
title: Phage lifestyle prototype
description: A research prototype that combines several tools to call phages lytic or lysogenic and keeps their disagreements visible.
byline: Personal project, research prototype
category: phage
---

Tools that predict whether a phage is lytic or lysogenic sometimes disagree, and a single label hides that. This prototype runs several of them, keeps every signal in one table, and sends conflicting cases to me instead of forcing an answer.

{% include workflow.liquid id="lifestyle_evidence" %}

## How it decides

- Each label shows where it came from: sequence quality, lifestyle classifiers, hallmark genes, or their agreement.
- Conflicting cases go to manual review.
- A second part ranks phages that may still work on resistant bacteria, using variation in surface structures such as LPS and outer-membrane genes.

It has not been benchmarked against an external dataset yet, and its rankings are hypotheses for the lab.
