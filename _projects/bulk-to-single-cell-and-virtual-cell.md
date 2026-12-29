---
layout: page
title: CRC marker discovery and single-cell atlas
description: A colorectal cancer single-cell atlas built from public studies, and marker candidates from tumor and normal-tissue comparison.
byline: Wittgenbio, July – October 2026, alongside MicrobiotiX
category: genomics
---

Public single-cell studies of colorectal cancer (CRC) label and process their cells in different ways, so they cannot be compared as they are. I joined them into one atlas, then searched it for marker candidates.

{% include workflow.liquid id="crc_atlas" %}

## Building the atlas

- Standardized expression matrices and metadata from public studies.
- Ran cell QC, cross-study integration and clustering, and prepared the data as H5AD.
- Labeled cell types from cluster markers and the original authors' annotations, and summarized the markers for each.

## Looking for markers

- Annotated cell types and analyzed expression in a normal-tissue atlas supplied from outside.
- Compared tumor with normal tissue, and patients and specimens with each other.
- Filtered the results on normal-tissue expression and prepared a table of candidates.

The candidates rest on RNA expression alone; protein levels and clinical use were not tested.
