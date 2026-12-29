---
layout: page
title: Foodborne pathogen NGS panel
description: A sequencing panel that detects several foodborne pathogens at once, with two papers and two granted patents.
byline: Sanigen, two papers (2023) and two granted patents (2025)
category: genomics
---

Testing food for one pathogen at a time is slow. The panel targets several at once and reads them out by sequencing. I worked on the bioinformatics: marker comparison, analysis code, quality control and interpretation.

{% include workflow.liquid id="panel_development" %}

## What I did

- Compared genomes to support marker and primer selection.
- Contributed analysis code and quality control for the sequencing output.
- Credited in the wastewater paper for software, investigation and data curation.

## Papers and patents

<div class="publications">
{% bibliography --group_by none --query @*[key=park2023wastewater || key=park2023fermented] %}
</div>

Primer set and detection method for 16 foodborne pathogens: granted 2025.02 in Korea, Japan and Europe. Biomarkers and detection method for 17 foodborne pathogens: granted 2025.11 in Korea. Two further applications were not granted. I am a joint inventor on all four.

This was team work, and performance was tested only in the sample types the papers describe.
