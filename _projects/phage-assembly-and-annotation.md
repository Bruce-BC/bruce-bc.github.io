---
layout: page
title: Bacteriophage Assembly and Annotation
description: Assembly review, one-contig resolution, complementary annotation evidence, and a Tn-seq pipeline checked against public data.
img:
importance: 3
category: phage
related_publications: false
---

<p class="pf-meta">MicrobiotiX · 2026</p>

## Objective

Produce reviewable bacteriophage genome assemblies and annotations while keeping assembly confidence separate from biological interpretation.

## Workflow

{% include workflow.liquid id="phage_assembly_annotation" %}

## Approach

- Compared assembly candidates using contiguity, read support, and genome-scale plausibility.
- Reached single-contig final assemblies across the assessed sample set.
- Supplemented Prokka output with RAST-tk evidence instead of treating one annotation source as definitive.
- Evaluated ONT processing as part of a more portable workflow direction.

## Outcome

The work produced compact, reviewable genome packages and a clearer separation between assembly evidence, annotation evidence, and downstream biological claims.

## Tn-seq pipeline checked against public data

I built a phage Tn-seq (transposon insertion sequencing) pipeline and tested it on published datasets. Processed 73 public sequencing runs and reproduced the published results in every comparison made with the authors' tables.

A one-contig assembly is not automatically a complete, circular, or correctly oriented genome. Completion claims still require read-support and terminal-structure checks appropriate to the phage and sequencing design.
