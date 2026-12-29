---
layout: page
title: Experience
permalink: /experience/
description: What I did at each company, newest first. My own projects are at the end.
nav: true
nav_order: 3
head_links:
  - { label: Resume (PDF), url: /assets/pdf/Byungcheol_Kang_Bioinformatics_Resume.pdf }
  - { label: CV, url: /cv/ }
---

<div class="xp-head"><h2>MicrobiotiX</h2><span>Jul 2026 – present</span><p>Senior Researcher, Bioinformatics</p></div>

Can genome analysis find a phage usable as a therapy? I cut that question into four steps that can each be checked — genome completeness, a lytic-or-lysogenic safety call, host range from receptor-binding proteins, and a check against published Tn-seq data — and I build the databases and tools behind them.

<figure class="project-result-figure">
  <img src="{{ '/assets/img/projects/microbiotix-rbp-workflow.svg' | relative_url }}" alt="Phage genomes to receptor-binding protein sequences, compared by sequence homology and structural similarity, then combined into a reference database">
  <figcaption>How the work fits together: receptor-binding proteins are pulled out of phage genomes, compared by sequence and by predicted structure, and kept in a reference database that the other analyses query.</figcaption>
</figure>

- Analyze genome quality, taxonomy, lifestyle and gene content, and prepare phage candidate-assessment reports.
- Compare related phage genomes and organize references by genome start position and sequence orientation.
- Compare receptor-binding proteins by sequence and structure, and built a reference database from literature and public sequences.
- Designed and built a genome database with a web interface and access control.
- Built a phage Tn-seq pipeline and tested it on published datasets; across 12 comparisons with the authors' tables, 91.2-100% of genes received the same call.
- Contribute to phage cocktail selection software and support its users.
- Prepare analysis specifications and reproduction records for outside developers.

<ul class="pf-links">
  <li><a href="{% link _projects/genome-database.md %}">Genome database</a></li>
  <li><a href="{% link _projects/in-silico-rbp-analysis.md %}">RBP analysis</a></li>
  <li><a href="{% link _projects/klebsiella-phage-genomics-and-tail-design.md %}">Klebsiella</a></li>
  <li><a href="{% link _projects/phage-assembly-and-annotation.md %}">Phage assembly</a></li>
</ul>

<div class="xp-head"><h2>Wittgenbio</h2><span>Jul – Oct 2026</span><p>Computational Biology Research, alongside MicrobiotiX</p></div>

I built a colorectal cancer single-cell atlas and used it to look for markers.

- Standardized expression matrices and metadata from public studies, then ran QC, cross-study integration and clustering and prepared H5AD data.
- Assigned cell-type labels using cluster-marker expression and author annotations; produced cell-level annotations and marker summaries.
- Annotated cell types and analyzed expression in an externally supplied normal-tissue atlas.
- Compared tumor and patient/specimen expression and prepared a table of CRC marker candidates using normal-tissue expression filters.

<ul class="pf-links">
  <li><a href="{% link _projects/bulk-to-single-cell-and-virtual-cell.md %}">CRC marker discovery and atlas</a></li>
</ul>

<div class="xp-head"><h2>Sanigen</h2><span>Mar 2020 – Nov 2025</span><p>Bioinformatics Team Lead, Senior Researcher</p></div>

Marker discovery by pan-genome comparison, primer design with in silico dimer and hairpin checks, then an NGS pipeline that calls each marker from raw reads: that is the flow behind the pathogen panel. I led the team that delivered more than 300 analyses a year, from request to reviewed report, and built the pipelines behind them.

### Genome, microbiome and transcriptome analysis

- Performed WGS and hybrid assembly, gene annotation and functional analysis; manually reviewed and curated contigs and checked circular genomes.
- Compared strain characteristics using ANI, AMR, virulence factors, MLST, pan-genome and phylogenomic analyses.
- Analyzed SNPs, INDELs, plasmids, prophages and specified gene regions; delivered result tables and VCF/GFF/GBK files.
- Selected target reads from vector-reference and mixed-sample data; assembled and identified viral genomes.
- Performed 16S, ITS and shotgun microbiome analyses; compared communities, functions and LEfSe results under study-specific conditions and prepared reports.
- Produced gene-level read counts, TSS-position depth and TEX-group comparisons; analyzed target-RNA alignments and coverage.
- Compared Nanopore Dorado modes and duplex-read QC; evaluated pathogen-panel detection results under different input conditions.

### Pipelines and automation

- Developed common 16S, ITS, WGS and hybrid analysis workflows and automated QC/HTML reporting.
- Automated analysis-result conversion and functional-annotation outputs; maintained phylogenetic and visualization reports.

### Markers, panels and technical listing

- Automated k-mer and comparative-genomics searches for marker and primer candidates; prepared candidate sequences and comparison tables.
- Built custom references and BLAST databases for related species, allergens and toxin genes; cross-checked target-discrimination criteria and taxonomy.
- Contributed analysis code, QA/QC and interpretation to NGS pathogen-panel research, two collaborative papers and joint patents granted in Korea, Japan and Europe.
- Reviewed diagnostic marker-search and panel-result functions and panX applicability; prepared algorithm and patent-review materials.
- The panel earned a government new-technology certification naming it (2022.12). As one of three team leads I wrote the technical-evaluation material for the technology-special listing, including the marker-search and panel sections, answered the evaluators' questions and submitted the assigned section of the preliminary-listing application; the evaluation of 2023.01 covered the company's technology as a whole.

### Running the service: clients, training, servers

- Managed analysis assignments, schedules, result review, SOPs, turnaround and quality control.
- Handled client and internal-researcher inquiries about interpretation, additional analyses and reanalysis; coordinated the work schedules.
- Investigated and addressed analysis-environment, calculation and reporting issues; redelivered results.
- Reviewed chromosome, contig and unplaced-sequence records for NCBI registration and provided submission-related technical support.
- Prepared analysis and panX training/practical manuals and handover materials; trained new team members.
- Operated HPC/Linux analysis environments, NAS and data-transfer infrastructure; reviewed capacity, backups and server configurations.

<ul class="pf-links">
  <li><a href="{% link _projects/integrated-microbial-genomics-platform.md %}">Platform</a></li>
  <li><a href="{% link _projects/foodborne-pathogen-ngs-panel.md %}">Pathogen panel</a></li>
  <li><a href="{% link _projects/comparative-genomics-marker-discovery.md %}">Marker discovery</a></li>
  <li><a href="{% link _projects/analysis-operations-and-qa.md %}">Operations</a></li>
</ul>

<div class="xp-head"><h2>My own projects</h2></div>

<ul class="pf-links">
  <li><a href="{% link _projects/zonepad.md %}">Zonepad</a></li>
  <li><a href="{% link _projects/pointype.md %}">Pointype</a></li>
  <li><a href="{% link _projects/herdr-blink.md %}">herdr-blink</a></li>
  <li><a href="https://github.com/Bruce-BC/literature-atlas">Literature Atlas</a></li>
  <li><a href="{% link _pages/vibe-coding.md %}">Vibe Coding</a></li>
</ul>
