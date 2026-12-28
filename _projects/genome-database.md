---
layout: page
title: Genome Database for Bacteria and Phages
description: A database that links genome files to their samples, quality checks and analysis history.
img:
importance: 1
featured: 1
category: genomics
related_publications: false
mermaid:
  enabled: true
  zoomable: true
---

<link rel="stylesheet" href="{{ '/assets/css/portfolio.css' | relative_url }}?v={{ site.time | date: '%s' }}">

<p class="pf-meta">MicrobiotiX · 2026–present · In development</p>

<p class="pf-lead">Genome files collected over years are hard to search, compare or trust. I designed and built a database that links genome files to their samples, quality checks and analysis history.</p>

<div class="pf-facts">
  <div>
    <h2>My role</h2>
    <p>I set the requirements, data rules and review criteria and built it with AI coding agents.</p>
  </div>
  <div>
    <h2>What I built</h2>
    <p>A genome database for bacteria and phages with a web interface and access control.</p>
  </div>
  <div>
    <h2>Status</h2>
    <p>Core functions are implemented; development continues.</p>
  </div>
</div>

## Workflow

<div class="project-tool-workflow" data-workflow-id="genome_registration" markdown="1">

```mermaid
flowchart LR
    incoming_files[Incoming genome files] --> file_checks[Checks before registration]
    file_checks --> sample_link[Link to sample]
    sample_link --> analysis_history[Quality and analysis history]
    analysis_history --> web_search[Search and compare]
    class file_checks,sample_link,analysis_history,web_search project-tool-node
```

{% include project_tool_explorer.liquid project=page.slug workflow="genome_registration" %}

</div>

## What it is designed to do

- Keep genome files and their records in one place.
- Check incoming files before they are registered.
- Search and compare genomes from a web interface.
- Control who can see and change data.
- Keep the original files unchanged.

## Limits

This page describes the purpose of the system and what has been implemented. Internal data and design details are not public.
