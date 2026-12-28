#import "theme.typ": *
#show: setup.with(title: "Byung-cheol Kang · Bioinformatics Portfolio", body-size: 11pt)

#kicker("Bioinformatics portfolio · 2026")
#v(1mm)
#text(size: 28pt, weight: "bold", fill: navy)[Byung-cheol Kang]
#v(1mm)
#text(size: 12pt, fill: teal)[Bioinformatics Scientist · Phage Genomics · Protein Analysis · AI-Agent Engineering]
#v(3mm)

I am a bioinformatics scientist with more than six years of experience in applied genomics. I trained in biotechnology and medical science, studied allergic inflammation at the bench, and went on to lead a bioinformatics team delivering NGS analysis. At MicrobiotiX I now work on bacteriophages: I analyze their genomes, compare receptor-binding proteins by sequence and structure, and build the databases that support both.

My work covers microbial genomes, microbiomes, transcriptomes and human single-cell data. Because I have worked as an experimentalist, an analyst, a team lead and a developer, I can take a project from the biological question to software that other researchers can use.

I also engineer the AI agents I work with. I write the specification and the acceptance tests, agents carry out much of the implementation, and I check the results against independent evidence before I rely on them.

#section("STRENGTHS")
#grid(columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 9pt,
  [*Phage genomics and protein analysis* \ Genome assessment, receptor-binding protein comparison by sequence and structure, and reference databases.],
  [*Research databases and pipelines* \ A genome database for bacteria and phages, and shared workflows for 16S, ITS, WGS and hybrid assembly.],
  [*AI-agent engineering* \ Shared rules, automated checks and session handoffs for Claude Code and Codex, in daily use.],
  [*Team and service leadership* \ Nearly six years at Sanigen, leading the bioinformatics team and its NGS analysis service.],
)

#section("CURRENT AND RECENT ROLES")
#role("MicrobiotiX", "Senior Researcher · Bioinformatics", "2026.07 - PRESENT", [
  - Analyze bacterial and phage genomes; compare receptor-binding proteins by sequence and structure.
  - Designed and built a genome database with a web interface, access control and links from analysis results to their source files.
  - Built a receptor-binding protein reference database and prediction tools; contribute to cocktail selection software and provide technical support.
])

#role("Wittgenbio", "Computational Biology Research", "2026.07 - 2026.10", [
  #text(size: 8pt, fill: muted)[Concurrent role alongside employment at MicrobiotiX (approximately three months).]

  - Built a CRC single-cell atlas, annotated cell types and analyzed expression of target candidates.
])

#role("Sanigen", "Bioinformatics Team Lead · Senior Researcher", "2020.03 - 2025.11", [
  Responsibilities and results are described in projects 06-08.
])

#role("Independent macOS apps", "Personal projects, not company employment", "2026.12 - PRESENT", [
  - *Zonepad*: A macOS app that places windows with the keyboard alone. Public v0.9.0, free for personal use, source viewable. #link("https://github.com/Bruce-BC/zonepad")[Source code] · #link("https://github.com/Bruce-BC/zonepad/releases/tag/v0.9.0")[v0.9.0 release]
  - *Pointype*: A macOS app for global text search: type some text, see where it appears across open windows, and go to the match you choose. Source release in preparation.
])

#pagebreak()
#kicker("Project 01 · MicrobiotiX · In development")
#linebreak()
#text(size: 21pt, weight: "bold", fill: navy)[Genome Database for Bacteria and Phages]

#section("PROBLEM AND SOLUTION")
Genome files collected over years are hard to search, compare or trust. I designed and built a database that links genome files to their samples, quality checks and analysis history.

#section("WORKFLOW")
#grid(columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*Incoming files*], [→],
  note[*Checks* #linebreak() before registration], [→],
  note[*Sample link*], [→],
  note[*History* #linebreak() quality + analysis], [→],
  note[*Search* #linebreak() and compare],
)

#section("WHAT IT IS DESIGNED TO DO")
- Keep genome files and their records in one place.
- Check incoming files before they are registered.
- Search and compare genomes from a web interface.
- Control who can see and change data.
- Keep the original files unchanged.

#section("MY ROLE")
I set the requirements, data rules and review criteria and built it with AI coding agents.

#section("STATUS")
Core functions are implemented; development continues.

#section("LIMITS")
#note[This page describes the purpose of the system and what has been implemented. Internal data and design details are not public.]

#pagebreak()
#kicker("Project 02 · MicrobiotiX · Computational")
#linebreak()
#text(size: 21pt, weight: "bold", fill: navy)[In Silico RBP Analysis]

#v(4mm)
I extract receptor-binding protein sequences from phage genomes, compare them by sequence and structure, and organize the results in a searchable reference database.

#v(8mm)
#image("rbp-workflow.svg", width: 100%, alt: "Phage genomes to RBP sequences, compared by sequence homology and structural similarity, combined and stored in an RBP reference database")

#pagebreak()
#kicker("Project 03 · MicrobiotiX")
#linebreak()
#text(size: 21pt, weight: "bold", fill: navy)[Klebsiella Phage Genomics and RBP Reference Database]

#note[Reference sizes and benchmark rates on this case-study page document its input and evaluation context.]

#section("GENOME EVIDENCE WORKFLOW")
#grid(columns: (1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*Host + phage genomes* #linebreak() QC + annotation], [→],
  note[*Independent evidence* #linebreak() taxonomy + lifestyle + termini], [→],
  note[*Tail interpretation* #linebreak() KL target + structure],
)

#section("ANALYSIS DELIVERY")
- Analyzed bacterial and phage genome quality, taxonomy, lifestyle and gene content; prepared phage candidate-assessment reports.
- Compared related phage genomes and organized references accounting for genome start positions and sequence orientation.
- Compared receptor-binding proteins by sequence and protein structure.

#section("SOFTWARE AND DATABASE DEVELOPMENT")
- Built an RBP reference database from literature and public sequences and implemented searches by capsule type.
- Developed a capsule-type prediction library and trained and cross-validated ML classifiers for enzyme–target pairs.
- Contributed to phage cocktail selection software based on measured host-range tables; verified target-strain and required-phage calculations for candidate combinations.

#section("TECHNICAL SUPPORT")
- Provided technical support for input, calculation and result-output issues in host-range, clustering and gene-analysis software.
- Prepared analysis specifications and reproduction records for external developer integration; compared execution results from source and installed packages.

#section("TECHNICAL CASE EVIDENCE")
The checked reference snapshot has 7,759 sequences in 5,467 clusters; K labels cover 442 rows and 62 labels, including 107 literature-backed rows. Host-range input covers 221 strains and 74 phages. Saved 110-query-per-mode label inclusion was 85/110 (77.3%) excluding the query and 48/110 (43.6%) excluding its cluster.

#section("ANONYMIZED REPORT CASE")
- Four genomes were consistent with lytic *Przondovirus* calls and short DTR packaging with 180-183 bp repeats; three capsule targets matched supported references at 95.4-98.8% identity.

#section("INTERPRETATION BOUNDARY")
The saved benchmark has 110 queries per mode and measures inclusion of at least one true target label, not complete label-set agreement or external validity. Its record correspondence to the current 107 literature-backed K-label rows is not established. Predicted capsule targets require experimental validation.

#pagebreak()
#kicker("Project 04 · Independent · In daily use")
#linebreak()
#text(size: 21pt, weight: "bold", fill: navy)[AI-Agent Engineering]

#section("PROBLEM AND SOLUTION")
AI coding agents forget instructions, lose context and report work as finished when it is not. I built a system that makes Claude Code and Codex follow one shared set of rules and leave evidence of what they did.

#section("WORKFLOW")
#grid(columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*Specification* #linebreak() + tests], [→],
  note[*Lead agent*], [→],
  note[*Worker agents*], [→],
  note[*Automatic checks*], [→],
  note[*My review*],
)

Repeated mistakes become new rules or checks, and the cycle starts again.

#section("HOW IT WORKS")
- Rules are loaded by task instead of all at once.
- Automatic checks run before commits and at the end of a session.
- Written handoffs carry the work from one session to the next.
- A lead agent assigns work and verifies it.
- A log turns repeated mistakes into rules or checks.

#section("MEASURED RESULT")
Context used at the start of a session fell from 48,899 to 30,284 tokens in December 2026, mainly by turning off unused plugins and connectors.

#section("LIMITS")
#note[The system reduces manual supervision; it does not remove it. Some mistakes have recurred.]

#section("RELATED TOOLS")
- *Literature Atlas* (public, MIT) maps a Zotero library for reading and search.
- *herdr-blink*: my extensions to dartyuhov's open-source agent switcher.

#pagebreak()
#kicker("Project 05 · Independent software")
#linebreak()
#text(size: 21pt, weight: "bold", fill: navy)[Zonepad and Pointype]

#section("ZONEPAD · PUBLIC V0.9.0")
A macOS app that places windows with the keyboard alone: choose a monitor, a split, then a zone.

#image("../../assets/img/projects/zonepad-place-still.png", width: 100%, alt: "Zonepad overlay with the bottom-left zone of a four-way split selected on the second monitor")
#text(size: 8.5pt, fill: muted)[Choosing the bottom-left zone of a four-way split on the second monitor. Drawn from the app's own overlay with placeholder windows.]

- Places several windows in one pass.
- Finds a window with the window picker.
- Saves favourites and custom splits.
- A Swift 6 app for macOS 14 and later, in English and Korean, with more than 1,100 automated tests.

*How.* I wrote numbered requirements and reviewed each round; AI agents wrote most of the code.

*Licence.* Free for personal use, source viewable. #link("https://github.com/Bruce-BC/zonepad")[Source code] · #link("https://github.com/Bruce-BC/zonepad/releases/tag/v0.9.0")[v0.9.0 release]

#section("POINTYPE · GLOBAL TEXT SEARCH")
Type some text, and Pointype searches your open windows for it, lists each match with its app, window and position, and takes you to the one you choose.

- Finds text in covered windows, minimized windows and hidden apps.
- Skips password fields.
- Gives the same results in the search panel and in the `pointype find <text>` command.
- It can also click a button or link in the front window when you type its text.
- 70 of 75 requirements pass.

*Limits.* Windows in other macOS Spaces cannot be read; Pointype reports how many there are. It cannot find text inside images or in apps that provide no accessibility information. Moving to a match inside a background tab works only in some cases.

#note[Source release in preparation. Modelled on the behaviour of an existing commercial app.]

#pagebreak()
#kicker("Project 06 · Sanigen · Platform")
#linebreak()
#text(size: 21pt, weight: "bold", fill: navy)[Integrated Microbial Genomics Platform]

#text(size: 9pt, fill: muted)[Projects 06-08 describe work performed at Sanigen (2020.03 - 2025.11).]

#section("PROBLEM")
Separate assay scripts, environments, quality checks, server paths, and reporting conventions made analysis difficult to reproduce and review consistently.

#section("SYSTEM DESIGN")
#grid(columns: (30mm, 1fr), row-gutter: 5pt,
  [*Entry point*], [One Snakemake dispatcher selects 16S, ITS, WGS, or Hybrid profiles.],
  [*Execution*], [Server-specific YAML configuration with Conda, Docker, or Apptainer and pinned BioContainers.],
  [*Quality*], [Input validation, raw-read QC, assembly/analysis checks, review gates, and retained logs.],
  [*Delivery*], [Custom Python/R processing, visualizations, HTML reports, and packaged outputs.],
)

#section("ACTIVE TOOL CHAINS")
#table(
  columns: (24mm, 1fr, 1fr),
  inset: 5pt,
  stroke: 0.5pt + rule,
  fill: (x, y) => if y == 0 { pale } else { none },
  [*Profile*], [*Core processing*], [*QC / interpretation*],
  [16S / ITS], [QIIME 2, DADA2, SILVA classifier, MAFFT, FastTree], [FastQC, MultiQC, diversity metrics, custom R/Python reports],
  [WGS], [Trimmomatic, SPAdes, Bowtie2, samtools, Prokka], [QUAST, BUSCO, Kraken2, Abricate/CARD/VFDB, eggNOG-mapper],
  [Hybrid], [NanoFilt, NanoPlot, Flye or Unicycler, BWA, Pilon, minimap2], [QUAST, BUSCO, Prokka, CGView, BLASTn, Abricate, eggNOG-mapper],
)

#section("IMPLEMENTATION AND TECHNICAL REVIEW")
- Connected shared analysis, container and server settings with QC, logs and HTML report outputs across the four execution profiles.
- Delivered WGS/hybrid assemblies under research-specific read-selection and trimming conditions, with reviewed contigs and reports.
- Performed assembly/Prokka annotation and manual contig review, with circular-genome, assembly-graph and BUSCO checks.

#section("EVIDENCE BOUNDARY")
Only tools connected to active Snakemake includes and rules are listed as active. Configured or documented but inactive components are not represented as production use.

#pagebreak()
#kicker("Project 07 · Sanigen · Operations")
#linebreak()
#text(size: 21pt, weight: "bold", fill: navy)[Analysis Operations and Quality Assurance]

#section("OPERATING MODEL")
#grid(columns: (1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*Question* #linebreak() biological scope], [→],
  note[*Execution* #linebreak() workflow + QC], [→],
  note[*Delivery* #linebreak() interpretation + provenance],
)

#section("RESPONSIBILITIES AT SANIGEN")
- Managed NGS analysis services and the bioinformatics team; performed genomics, microbiome and transcriptome analyses.
- Automated analysis workflows and reports and contributed to marker and panel research.
- Provided technical support to clients and internal researchers and operated analysis infrastructure.
- Contributed to the technology-special listing task force and prepared technical-evaluation and listing-review materials.

#section("ANALYSIS DELIVERY AND AUTOMATION")
- Delivered genome assemblies, annotations, strain comparisons, microbiome reports and transcriptome count/coverage outputs for research questions.
- Developed shared analysis configurations, QC and HTML reporting; automated result conversion and functional-annotation outputs and maintained phylogenetic/visual reports.

#section("INTERNAL SERVICE OPERATIONS AND MANAGEMENT")
- Managed analysis assignments, schedules, result review, SOPs, turnaround and quality.
- Handled client and internal-researcher inquiries about interpretation, additional analyses and reanalysis; coordinated the work schedules.
- Investigated and addressed analysis-environment, calculation and reporting issues; redelivered results.
- Reviewed NCBI chromosome/contig submissions and prepared analysis/panX training and handover materials.

#section("ADDITIONAL CUSTOM ANALYSES")
- Filtered vector/mixed-virus reads, assembled viral reads with metaSPAdes and identified assemblies by BLAST; delivered predicted prophage intervals and mobility evidence.
- Delivered OTU/sequence-match tables and hybrid-contig VCF/IGV comparisons with NCBI submission-related technical support.
- Verified allergen/accession mappings and custom BLAST target/toxin searches; reconciled NCBI/SILVA/species-label discrepancies with sequence/ANI evidence and documented marker limits.

#section("TRACEABILITY AND INTERPRETATION")
#note[
  Retained communications and analysis outputs support these examples, without a complete workload total. Gene-count delivery is separate from completed differential-expression or enrichment analysis. Platform evaluation and RNA QC do not establish regulatory qualification or therapeutic efficacy.
]

#pagebreak()
#kicker("Project 08 · Sanigen · Comparative genomics and panels")
#linebreak()
#text(size: 21pt, weight: "bold", fill: navy)[From Genome Differences to Assay Candidates]

#section("COMPARATIVE-GENOMICS MARKER DISCOVERY")
*Objective.* Identify a region that distinguishes a target group while remaining practical for downstream marker or assay development.

*Approach.* Curate complete genomes, compare whole-genome and pan-genome context, narrow candidate intervals, and review conservation, specificity, and downstream constraints.

*Outcome.* Prioritized an approximately *17 kb candidate region* for follow-up, with traceable reasoning from genome selection to practical assay constraints.

#section("FOODBORNE-PATHOGEN NGS PANEL")
- Automated k-mer and comparative-genomics searches for marker and primer candidates; prepared candidate sequences and comparison tables. Reviewed panel-analysis code and QA/QC.
- Contributed NGS data analysis and interpretation to collaborative panel development and evaluation.
- Supported interpretation of NGS outputs across food and environmental sample contexts.
- Collaborative outcomes included two peer-reviewed papers in 2023 and one joint patent contribution in 2022.

#section("TECHNICAL-LISTING DOCUMENT CONTRIBUTIONS")
- Reviewed diagnostic marker-search/panel functions, panX applicability and algorithm differentiation for technical and patent-review materials.
- Authored, revised and submitted technical-evaluation explanations, figures and tables; wrote the assigned preliminary-listing application section.

#section("BOUNDARIES")
#note[
  Computational prioritization does not establish diagnostic sensitivity or specificity. Publication and patent records document collaborative outcomes, not sole authorship or universal performance across unevaluated matrices.
]

#section("SELECTED EVIDENCE")
- *Frontiers in Microbiology* 14 (2023): agricultural wastewater pathogen panel.
- *Journal of Microbiology and Biotechnology* 33(1) (2023): fermented-food pathogen panel.
- Joint patent contribution (2022): NGS-based primer set and foodborne-bacteria detection method.

#pagebreak()
#kicker("Project 09 · Wittgenbio research")
#linebreak()
#text(size: 21pt, weight: "bold", fill: navy)[CRC Atlas and Cell-Type Annotation]

#section("CRC SINGLE-CELL ATLAS WORKFLOW")
#grid(columns: (1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*Single-cell datasets* #linebreak() QC + metadata], [→],
  note[*Integrated CRC atlas* #linebreak() harmonization + clustering], [→],
  note[*Cell-type annotation* #linebreak() cell labels + marker summaries],
)

#section("PUBLIC-STUDY INTEGRATION AND CELL-TYPE ANNOTATION")
- Standardized expression matrices and metadata from public studies; performed QC, cross-study integration and clustering and prepared H5AD data.
- Assigned cell-type labels using cluster-marker expression and author annotations; produced cell-level annotations and marker summaries.

#section("TUMOR AND NORMAL-TISSUE EXPRESSION ANALYSIS")
#grid(columns: (1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*CRC atlas* #linebreak() tumor expression], [→],
  note[*CRC candidate analysis* #linebreak() patient / specimen comparison], [←],
  note[*External normal atlas* #linebreak() tissue expression filters],
)
- Annotated cell types and analyzed expression in an externally supplied normal-tissue atlas; compared tumor and patient/specimen expression and prepared CRC candidate tables using normal-tissue expression filters.
- Produced expression comparisons by cell type, tissue and patient/specimen, with CRC candidate analysis tables.

#section("PUBLIC EVIDENCE BOUNDARY")
#note[
  These analyses support RNA-level candidate prioritization. Transcript expression does not establish cell-surface protein abundance, clinical safety, or treatment response. Private datasets and internal identifiers are not disclosed.
]

#section("CONTACT")
#link("mailto:sentim2@gmail.com")[#raw("sentim2@gmail.com")] #h(12pt) #link("https://bruce-bc.github.io")[bruce-bc.github.io]
