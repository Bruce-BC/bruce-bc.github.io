---
layout: page
title: CRC Marker Discovery and Single-Cell Atlas
description: A CRC single-cell atlas built from public studies, and marker candidates from tumor and normal-tissue comparison.
img:
importance: 2
featured: 3
category: genomics
related_publications: false
mermaid:
  enabled: true
  zoomable: true
---

**Wittgenbio · Computational Biology Research · July–October 2026**

Concurrent role alongside employment at MicrobiotiX (approximately three months).

I built a **colorectal cancer (CRC) single-cell atlas** from public studies and used it for **marker discovery**, comparing tumor with normal-tissue expression to prepare a table of marker candidates.

## Workflow

<div class="project-tool-workflow" data-workflow-id="single_cell_rnaseq_workflow" markdown="1">

```mermaid
flowchart LR
    single_cell_datasets[Single-cell RNA-seq datasets] --> metadata_standardization[H5AD and metadata standardization]
    metadata_standardization --> cell_quality_control[Cell-level quality control]
    cell_quality_control --> study_integration[Normalization and multi-study integration]
    study_integration --> clustering_annotation[Clustering and cell-type annotation]
    clustering_annotation --> tumor_normal_evidence[Tumor and normal-tissue evidence]
    tumor_normal_evidence --> provenance_review[CRC marker candidate table]
    class metadata_standardization,cell_quality_control,study_integration,clustering_annotation,tumor_normal_evidence,provenance_review project-tool-node
```

{% include project_tool_explorer.liquid project=page.slug workflow="single_cell_rnaseq_workflow" %}

</div>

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
