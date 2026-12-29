// Superseded on 2026-12-29. The published portfolio at assets/pdf/Byungcheol_Kang_Bioinformatics_Portfolio.pdf
// is the 14-page edition and is built from private sources that hold unpublished candidate names.
// This file is the source of the earlier 10-page edition and is kept for history only.
#import "theme.typ": *

#let case(company, position, dates, title, tag) = [
  #grid(
    columns: (1fr, auto),
    kicker(company + " · " + position), text(size: 8pt, weight: "medium", fill: teal, dates),
  )
  #v(-4pt)
  #text(size: 21pt, weight: "bold", fill: navy)[#title#metadata(none)#tag]
]
#let microbiotix = ("MicrobiotiX", "Senior Researcher · Bioinformatics", "2026.07 - PRESENT")
#let wittgenbio = ("Wittgenbio", "Computational Biology Research", "2026.07 - 2026.10")
#let sanigen = ("Sanigen", "Bioinformatics Team Lead · Senior Researcher", "2020.03 - 2025.11")
#let independent = ("Personal projects", "Not company employment", "2026 - PRESENT")
#let limit(body) = text(size: 9pt, fill: muted, body)
#let entry(target, title, body) = (
  link(target, text(weight: "bold", title)),
  body,
  align(right, text(fill: teal, context counter(page).at(target).first())),
)
#let contents(company, dates, ..entries) = block(breakable: false, above: 12pt, below: 0pt)[
  #grid(columns: (1fr, auto), text(weight: "bold", fill: navy, company), text(size: 8pt, weight: "medium", fill: teal, dates))
  #v(-5pt)
  #line(length: 100%, stroke: 0.5pt + rule)
  #v(-5pt)
  #grid(columns: (46mm, 1fr, 7mm), column-gutter: 8pt, row-gutter: 7pt, ..entries.pos().flatten())
]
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
  [*Team and service leadership* \ Nearly six years at Sanigen, leading the bioinformatics team and its NGS analysis service.],
  [*AI-agent engineering* \ Shared rules, automated checks and session handoffs for Claude Code and Codex, in daily use.],
)

#section("WORK BY COMPANY")
#contents("MicrobiotiX · Senior Researcher · Bioinformatics", "2026.07 - PRESENT",
  entry(<genome-db>, "Genome database", [Genome files linked to samples, quality checks and history.]),
  entry(<tnseq>, "Phage Tn-seq pipeline", [Reproduced published results from 73 public sequencing runs.]),
  entry(<rbp>, "RBP analysis", [Proteins compared by sequence and by structure.]),
)
#contents("Wittgenbio · Computational Biology Research", "2026.07 - 2026.10",
  entry(<crc>, "CRC markers and atlas", [A single-cell atlas and a table of marker candidates.]),
)
#contents("Sanigen · Bioinformatics Team Lead · Senior Researcher", "2020.03 - 2025.11",
  entry(<panel>, "Pathogen NGS panel", [Analysis contribution to two 2023 papers and a 2022 joint patent.]),
  entry(<marker>, "Marker discovery", [Genome differences narrowed to a candidate region of about 17 kb.]),
  entry(<platform>, "Genomics platform", [One Snakemake platform for 16S, ITS, WGS and hybrid assembly.]),
  entry(<service>, "Team and service", [Led the bioinformatics team and its NGS analysis service.]),
)
#section("PERSONAL PROJECTS")
#contents("My own work, not company employment", "2026 - PRESENT",
  entry(<agents>, "AI-agent engineering", [One shared set of rules, checks and handoffs, in daily use.]),
  entry(<apps>, "Zonepad and Pointype", [Two macOS apps: window placement and global text search.]),
)

#pagebreak()
#set text(size: 11.5pt)
#set par(leading: 0.72em)
#set list(spacing: 1.05em)
#case(..microbiotix, "Genome Database for Bacteria and Phages", <genome-db>)

#section("PROBLEM")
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

#section("WHAT I DID")
I set the requirements, data rules and review criteria and built it with AI coding agents.

#section("RESULT")
Core functions are implemented; development continues. #limit[Internal data and design details are not public.]

#v(6mm)
#text(size: 17pt, weight: "bold", fill: navy)[Phage Tn-seq Pipeline#metadata(none)<tnseq>]

#section("PROBLEM")
A new analysis pipeline needs a check against results that are already known.

#section("WHAT I DID")
I built a phage Tn-seq (transposon insertion sequencing) pipeline and tested it on published datasets. All data in this test are public.

#section("RESULT")
Processed *73 public sequencing runs* and reproduced the published results in every comparison made with the authors' tables.

#pagebreak()
#case(..microbiotix, "In Silico RBP Analysis", <rbp>)

#v(2mm)
I extract receptor-binding protein sequences from phage genomes, compare them by sequence and structure, and organize the results in a searchable reference database.

#v(8mm)
#image("rbp-workflow.svg", width: 100%, alt: "Phage genomes to RBP sequences, compared by sequence homology and structural similarity, combined and stored in an RBP reference database")

#v(10mm)
#section("KLEBSIELLA PHAGE GENOMICS")
I check and annotate bacterial and phage genomes, compare the evidence, and organize it in a reference database.

#v(4mm)
#align(center, image("phage-genomics.svg", width: 82%, alt: "Bacterial and phage genomes to quality checks and annotation, evidence comparison and a reference database"))

#pagebreak()
#case(..wittgenbio, "CRC Marker Discovery and Single-Cell Atlas", <crc>)

#text(size: 9pt, fill: muted)[Concurrent role alongside employment at MicrobiotiX (approximately three months).]

#section("PROBLEM")
Public single-cell studies of colorectal cancer (CRC) differ in format and metadata. They have to be combined before tumor expression can be compared across patients and with normal tissue.

#section("1 · ATLAS CONSTRUCTION")
#grid(columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*Public studies* #linebreak() matrices + metadata], [→],
  note[*Quality control* #linebreak() cell level], [→],
  note[*Integration* #linebreak() across studies], [→],
  note[*Annotation* #linebreak() clusters + cell types],
)
- Standardized expression matrices and metadata from public studies.
- Performed QC, cross-study integration and clustering.
- Assigned cell-type labels using cluster-marker expression and author annotations.

*Result.* An integrated CRC atlas in H5AD format, with cell-level annotations and marker summaries.

#section("2 · MARKER DISCOVERY")
#grid(columns: (1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*CRC atlas* #linebreak() tumor expression], [→],
  note[*Comparison* #linebreak() patient / specimen / tissue], [←],
  note[*Normal-tissue atlas* #linebreak() supplied externally],
)
- Annotated cell types and analyzed expression in an externally supplied normal-tissue atlas.
- Compared tumor with normal-tissue expression, and expression between patients and specimens.
- Applied normal-tissue expression filters to narrow the candidates.

*Result.* A table of CRC marker candidates, with expression comparisons by cell type, tissue and patient/specimen.

#limit[These are RNA-level candidates; protein abundance, clinical safety and treatment response are not established.]

#pagebreak()
#case(..sanigen, "Pathogen NGS Panel and Marker Discovery", <panel>)

#section("FOODBORNE-PATHOGEN NGS PANEL")
*Problem.* Several foodborne pathogens have to be detected and identified at once in complex food and environmental samples.

#grid(columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*Marker and primer* #linebreak() candidate search], [→],
  note[*Panel* #linebreak() construction], [→],
  note[*Evaluation* #linebreak() food + environment], [→],
  note[*Sequence analysis* #linebreak() interpretation],
)

*What I did.* I contributed the bioinformatics analysis to a collaborative project.
- Automated k-mer and comparative-genomics searches for marker and primer candidates; prepared candidate sequences and comparison tables.
- Contributed NGS data analysis and interpretation to panel development and evaluation.
- Reviewed panel-analysis code and QA/QC.

*Result.* Two peer-reviewed papers and one joint patent.
- *Frontiers in Microbiology* 14 (2023): agricultural wastewater pathogen panel.
- *Journal of Microbiology and Biotechnology* 33(1) (2023): fermented-food pathogen panel.
- Joint patent contribution (2022): NGS-based primer set and foodborne-bacteria detection method.

#section("COMPARATIVE-GENOMICS MARKER DISCOVERY")#metadata(none)<marker>
*Problem.* Identify a region that distinguishes a target group while remaining practical for downstream marker or assay development.

#grid(columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center + horizon,
  note[*Complete genomes* #linebreak() curation], [→],
  note[*Comparison* #linebreak() whole + pan-genome], [→],
  note[*Review* #linebreak() conservation + specificity], [→],
  note[*Candidate region* #linebreak() about 17 kb],
)

*What I did.* I curated complete genomes, compared whole-genome and pan-genome context, narrowed candidate intervals, and reviewed conservation, specificity and downstream constraints.

*Result.* Prioritized an approximately *17 kb candidate region* for experimental follow-up.

#limit[Computational prioritization does not establish diagnostic sensitivity or specificity.]

#pagebreak()
#case(..sanigen, "Integrated Microbial Genomics Platform", <platform>)

#section("PROBLEM")
Separate assay scripts, environments, quality checks, server paths, and reporting conventions made analysis difficult to reproduce and review consistently.

#section("WHAT I BUILT")
#grid(columns: (30mm, 1fr), row-gutter: 9pt,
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

#section("RESULTS AND DELIVERY")
- Connected shared analysis, container and server settings with QC, logs and HTML report outputs across the four execution profiles.
- Delivered WGS/hybrid assemblies under research-specific read-selection and trimming conditions, with reviewed contigs and reports.
- Performed assembly/Prokka annotation and manual contig review, with circular-genome, assembly-graph and BUSCO checks.

#pagebreak()
#case(..sanigen, "Team Leadership and Analysis Service", <service>)

#section("PROBLEM")
A recurring analysis service has to turn many different research questions into reviewed results that clients can interpret.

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

#section("HOW I RAN THE SERVICE")
- Managed analysis assignments, schedules, result review, SOPs, turnaround and quality.
- Handled inquiries about interpretation, additional analyses and reanalysis; resolved environment, calculation and reporting issues and redelivered results.
- Prepared analysis and panX training and handover materials and trained new team members.

#section("WHAT WAS DELIVERED")
- Genome assemblies, annotations, strain comparisons, microbiome reports and transcriptome count/coverage outputs.
- Viral-read assemblies, predicted prophage intervals, and OTU and sequence-match tables.
- Reviewed chromosome and contig records for NCBI submission.

#section("TECHNOLOGY-SPECIAL LISTING")
- Authored, revised and submitted technical-evaluation explanations, figures and tables.
- Wrote the assigned section of the preliminary-listing application.
- Reviewed diagnostic marker-search and panel functions for technical and patent-review materials.

#pagebreak()
#case(..independent, "AI-Agent Engineering", <agents>)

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
Context used at the start of a session fell from 48,899 to 30,284 tokens in December 2026, mainly by turning off unused plugins and connectors. #limit[The system reduces manual supervision; it does not remove it.]

#section("RELATED TOOLS")
- *Literature Atlas* (public, MIT) maps a Zotero library for reading and search.
- *herdr-blink*: my extensions to dartyuhov's open-source agent switcher.

#pagebreak()
#case(..independent, "Zonepad and Pointype", <apps>)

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

- Finds text in covered windows, minimized windows and hidden apps; skips password fields.
- Gives the same results in the search panel and in the `pointype find <text>` command.
- It can also click a button or link in the front window when you type its text.

Built for my own use. Source code is private. Modelled on the behaviour of an existing commercial app.

#limit[It cannot read windows in other macOS Spaces, text inside images, or apps that provide no accessibility information.]

#pagebreak()
#kicker("Publications and contact")
#v(-4pt)
#text(size: 21pt, weight: "bold", fill: navy)[Publications and Patent]

#set enum(indent: 0pt, body-indent: 6pt, spacing: 1em)
#section("NGS PATHOGEN DETECTION")
+ Park, D. G., Kwon, J. G., Ha, E. S., *Kang, Byung-cheol*, Choi, I., Kwak, J. E., et al. Novel next generation sequencing panel method for the multiple detection and identification of foodborne pathogens in agricultural wastewater. _Frontiers in Microbiology_ 14 (2023).

+ Park, D. G., Ha, E. S., *Kang, Byung-cheol*, Choi, I., Kwak, J. E., Choi, J., et al. Development and evaluation of a next-generation sequencing panel for the multiple detection and identification of pathogens in fermented foods. _Journal of Microbiology and Biotechnology_ 33(1), 83 (2023).

#section("EXPERIMENTAL BIOMEDICINE")
#set enum(start: 3)
+ Choi, Y. A., Lee, S., Choi, J. K., *Kang, Byung-cheol*, Kim, M. J., Dhakal, H., et al. The suppressive effect of dabrafenib, a therapeutic agent for metastatic melanoma, in IgE-mediated allergic inflammation. _International Immunopharmacology_ 83, 106398 (2020).

+ *Kang, Byung-cheol*, Kim, M. J., Lee, S., Choi, Y. A., Park, P. H., Shin, T. Y., et al. Nothofagin suppresses mast cell-mediated allergic inflammation. _Chemico-Biological Interactions_ 298, 1-7 (2019).

+ Lee, J. K., Lee, S., Choi, Y., Jin, M., Kim, Y. Y., *Kang, Byung-cheol*, et al. Perfluorooctane sulfonate exacerbates mast cell-mediated allergic inflammation by the release of histamine. _Molecular & Cellular Toxicology_ 14(2), 173-181 (2018).

+ Kim, Y. Y., Je, I. G., Kim, M. J., *Kang, Byung-cheol*, Choi, Y., Baek, M. C., et al. 2-Hydroxy-3-methoxybenzoic acid attenuates mast cell-mediated allergic reaction in mice via modulation of the FcεRI signaling pathway. _Acta Pharmacologica Sinica_ 38(1), 90-99 (2017).

+ Kim, Y. Y., Lee, S., Kim, M. J., *Kang, Byung-cheol*, Dhakal, H., Choi, Y. A., et al. Tyrosol attenuates lipopolysaccharide-induced acute lung injury by inhibiting the inflammatory response and maintaining the alveolar capillary barrier. _Food and Chemical Toxicology_ 109, 526-533 (2017).

#section("PATENT")
NGS-based primer set and detection method for foodborne bacteria. Joint patent contribution, 2022.

#section("CONTACT")
#link("mailto:sentim2@gmail.com")[#raw("sentim2@gmail.com")] #h(12pt) #link("https://bruce-bc.github.io")[bruce-bc.github.io]
