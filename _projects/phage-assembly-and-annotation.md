---
layout: page
title: Phage assembly and annotation
description: From sequencing reads to an annotated one-contig phage genome, and a Tn-seq pipeline tested on published datasets.
byline: MicrobiotiX, 2026
category: phage
---

A phage genome should come out of assembly as one piece, and its genes should be named from more than one source. I compare several assemblies before choosing one, then annotate it twice.

{% include workflow.liquid id="phage_assembly" %}

## What I did

- Compared assembly candidates by contiguity, read support and expected genome size.
- Checked Prokka annotation against RAST-tk instead of relying on one tool.
- Tried Nanopore reads as part of a more portable workflow.

## Tn-seq pipeline

I also built a phage Tn-seq (transposon insertion sequencing) pipeline and tested it on published datasets: 73 public sequencing runs and 672 million reads, and across 12 comparisons with the authors' tables 91.2-100% of genes received the same call.

One contig does not prove a complete genome; that still needs a look at read support and the genome ends.
