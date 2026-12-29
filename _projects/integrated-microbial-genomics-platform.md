---
layout: page
title: Integrated microbial genomics platform
description: One Snakemake platform for 16S, ITS, WGS and hybrid assembly.
byline: Sanigen, 2020 – 2025
category: genomics
---

Each type of analysis had its own scripts, settings and report format, so two projects were hard to run or review the same way. I designed and maintained one Snakemake platform for all four.

{% include platform-table.liquid %}

## What a report looked like

<figure class="project-result-figure">
  <img class="project-result-figure__desktop" src="{{ '/assets/img/projects/sanigen-16s-analysis-results.svg' | relative_url }}" alt="Two-panel 16S result figure with Shannon rarefaction curves and weighted UniFrac principal coordinates for nine anonymized samples">
  <img class="project-result-figure__mobile" src="{{ '/assets/img/projects/sanigen-16s-analysis-results-mobile.svg' | relative_url }}" alt="Shannon rarefaction curves above weighted UniFrac principal coordinates for nine anonymized samples">
  <figcaption>16S result for nine anonymized samples. The rarefaction curves level off early, so the sequencing depth was enough; in weighted UniFrac, two samples sit apart from the rest.</figcaption>
</figure>

## What I did

- Built the shared checks, logs and reports, so a failed step stops the run.
- Reviewed contigs by hand with Bandage, BLAST, read depth and BUSCO.
- Added functional-annotation reports covering functional categories, orthology and pathways.
- Wrote the manuals and answered follow-up questions from clients.

[A public subset of the pipelines](https://github.com/Bruce-BC/Bioinformatics_pipeline)
