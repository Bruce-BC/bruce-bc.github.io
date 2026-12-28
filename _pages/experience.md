---
layout: page
title: Experience
permalink: /experience/
description: Company-by-company summary of responsibilities, contributions, and evidence-backed outcomes.
nav: true
nav_order: 3
---

This page summarizes my work by company. It is intentionally limited to public, non-confidential information: internal identifiers, private datasets, undisclosed targets, and proprietary implementation details are excluded.

## MicrobiotiX

**[Phage]**<br>
**Senior Researcher · Bioinformatics · July 2026–present**

- Analyze bacterial and phage genomes; compare receptor-binding proteins by sequence and structure.
- Designed and built a genome database with a web interface, access control and links from analysis results to their source files.
- Built a receptor-binding protein reference database and prediction tools; contribute to cocktail selection software and provide technical support.

### Analysis delivery

- Analyzed bacterial and phage genome quality, taxonomy, lifestyle and gene content; prepared phage candidate-assessment reports.
- Compared related phage genomes and organized references accounting for genome start positions and sequence orientation.
- Compared receptor-binding proteins by sequence and protein structure.

### Software and database development

- Built an RBP reference database from literature and public sequences and implemented searches by capsule type.
- Developed a capsule-type prediction library and trained and cross-validated ML classifiers for enzyme–target pairs.
- Contributed to phage cocktail selection software based on measured host-range tables; verified target-strain and required-phage calculations for candidate combinations.

### Technical support

- Provided technical support for input, calculation and result-output issues in host-range, clustering and gene-analysis software.
- Prepared analysis specifications and reproduction records for external developer integration; compared execution results from source and installed packages.

Case studies: [genome database]({% link _projects/genome-database.md %}), [in silico RBP analysis]({% link _projects/in-silico-rbp-analysis.md %}) and [Klebsiella phage genomics and reference database]({% link _projects/klebsiella-phage-genomics-and-tail-design.md %}).

## Wittgenbio

**[Single cell]**<br>
**Computational Biology Research · July–October 2026**

Concurrent role alongside employment at MicrobiotiX (approximately three months).

- Standardized expression matrices and metadata from public studies; performed QC, cross-study integration and clustering and prepared H5AD data.
- Assigned cell-type labels using cluster-marker expression and author annotations; produced cell-level annotations and marker summaries.
- Annotated cell types and analyzed expression in an externally supplied normal-tissue atlas; compared tumor and patient/specimen expression and prepared CRC candidate tables using normal-tissue expression filters.

[View the CRC atlas and tissue-expression case study]({% link _projects/bulk-to-single-cell-and-virtual-cell.md %}).

## Sanigen

**[Bacteria / Metagenome / Phage / Transcriptomics]**<br>
**Bioinformatics Team Lead · Senior Researcher · March 2020–November 2025**

### Genome analysis

- Performed WGS and hybrid assembly, gene annotation and functional analysis; manually reviewed and curated contigs and checked circular genomes.
- Compared strain characteristics using ANI, AMR, virulence factors, MLST, pan-genome and phylogenomic analyses.
- Analyzed SNPs, INDELs, plasmids, prophages and specified gene regions; delivered result tables and VCF/GFF/GBK files.
- Selected target reads from vector-reference and mixed-sample data; assembled and identified viral genomes.

### Microbiome and transcriptome analysis

- Performed 16S, ITS and shotgun microbiome analyses; compared communities, functions and LEfSe results under study-specific conditions and prepared reports.
- Produced gene-level read counts, TSS-position depth and TEX-group comparisons; analyzed target-RNA alignments and coverage.
- Compared Nanopore Dorado modes and duplex-read QC; evaluated pathogen-panel detection results under different input conditions.

### Workflow development and automation

- Developed common 16S, ITS, WGS and hybrid analysis workflows and automated QC/HTML reporting.
- Automated analysis-result conversion and functional-annotation outputs; maintained phylogenetic and visualization reports.

### Internal service operations and technical support

- Managed analysis assignments, schedules, result review, SOPs, turnaround and quality control.
- Handled client and internal-researcher inquiries about interpretation, additional analyses and reanalysis; coordinated the work schedules.
- Investigated and addressed analysis-environment, calculation and reporting issues; redelivered results.
- Reviewed chromosome, contig and unplaced-sequence records for NCBI registration and provided submission-related technical support.

### Marker and panel research; technical-listing materials

- Automated k-mer and comparative-genomics searches for marker and primer candidates; prepared candidate sequences and comparison tables.
- Built custom references and BLAST databases for related species, allergens and toxin genes; cross-checked target-discrimination criteria and taxonomy.
- Contributed analysis code, QA/QC and interpretation to NGS pathogen-panel research, two collaborative papers and a joint patent.
- Reviewed diagnostic marker-search and panel-result functions and panX applicability; prepared algorithm and patent-review materials.
- Contributed to the technology-special listing task force; authored and submitted technical-evaluation materials, figures and tables and the assigned section of the preliminary-listing application.

### Training and analysis infrastructure

- Prepared analysis and panX training/practical manuals and handover materials; trained new team members.
- Operated HPC/Linux analysis environments, NAS and data-transfer infrastructure; reviewed capacity, backups and server configurations.

Related [platform]({% link _projects/integrated-microbial-genomics-platform.md %}), [operations]({% link _projects/analysis-operations-and-qa.md %}), [marker-discovery]({% link _projects/comparative-genomics-marker-discovery.md %}) and [panel]({% link _projects/foodborne-pathogen-ngs-panel.md %}) cases provide method and output context.

## Independent macOS apps

**Personal projects, not company employment · December 2026–present**

- **[Zonepad]({% link _projects/zonepad.md %})**: a macOS app that places windows with the keyboard alone. Public v0.9.0, free for personal use, source viewable. [Source code](https://github.com/Bruce-BC/zonepad) · [v0.9.0 release](https://github.com/Bruce-BC/zonepad/releases/tag/v0.9.0)
- **[Pointype]({% link _projects/pointype.md %})**: a macOS app for global text search: type some text, see where it appears across open windows, and go to the match you choose. Source release in preparation.

## Independent AI engineering

This is also personal work, separate from the company roles above.

- **AI-agent system**: shared rules, automatic checks and session handoffs for Claude Code and Codex, in daily use.
- **Literature Atlas**: maps a Zotero library for reading and search. Public, MIT.

[View AI & Tools]({% link _pages/ai-tools.md %}).

## Evidence boundary

Off-target filtering here uses RNA expression to prioritize candidates; clinical safety and efficacy require separate validation. RNA count/alignment delivery is separate from completed differential-expression or enrichment analysis. Computational predictions require experimental validation.

[View the concise responsibility summaries in the CV]({% link _pages/cv.md %}).
