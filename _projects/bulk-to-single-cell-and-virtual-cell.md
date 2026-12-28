---
layout: page
title: CRC Marker Discovery and Single-Cell Atlas
description: A CRC single-cell atlas built from public studies, and marker candidates from tumor and normal-tissue comparison.
img:
importance: 2
featured: 3
category: genomics
related_publications: false
---

**Wittgenbio · Computational Biology Research · July–October 2026**

Concurrent role alongside employment at MicrobiotiX (approximately three months).

I built a **colorectal cancer (CRC) single-cell atlas** from public studies and used it for **marker discovery**, comparing tumor with normal-tissue expression to prepare a table of marker candidates.

## Workflow

{% include workflow.liquid id="single_cell_rnaseq_workflow" %}

## Atlas construction

- Standardized expression matrices and metadata from public studies.
- Performed QC, cross-study integration and clustering and prepared H5AD data.
- Assigned cell-type labels using cluster-marker expression and author annotations; produced cell-level annotations and marker summaries.

## Marker discovery

- Annotated cell types and analyzed expression in an externally supplied normal-tissue atlas.
- Compared tumor with normal-tissue expression, and expression between patients and specimens.
- Prepared a table of CRC marker candidates using normal-tissue expression filters, with comparisons by cell type, tissue and patient/specimen.

## Limits

These are RNA-level candidates; protein abundance, clinical safety and treatment response are not established.
