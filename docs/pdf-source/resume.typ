#import "theme.typ": *
#show: setup.with(title: "Byung-cheol Kang · Bioinformatics Resume")
#set page(margin: (x: 14mm, top: 11mm, bottom: 11mm))
#set list(spacing: 0.58em)
#set par(leading: 0.53em)
#let proj(k, title, body) = block(breakable: false)[
  #kicker(k)
  #linebreak()
  *#title* \
  #body
]

#grid(
  columns: (1fr, auto),
  column-gutter: 10pt,
  [
    #text(size: 24pt, weight: "bold", fill: navy)[Byung-cheol Kang]
  ],
  [
    #align(right)[
      #text(size: 8pt)[South Korea]
      #linebreak()
      #link("mailto:sentim2@gmail.com")[#raw("sentim2@gmail.com")]
      #linebreak()
      #link("https://github.com/Bruce-BC")[github.com/Bruce-BC] · #link("https://bruce-bc.github.io")[bruce-bc.github.io]
    ]
  ],
)
#text(size: 10.5pt, fill: teal)[Bioinformatics Scientist · Phage Genomics · Protein Analysis · AI-Agent Engineering]

#section("PROFILE")
I am a bioinformatics scientist with more than six years of experience in applied genomics. I trained in biotechnology and medical science, studied allergic inflammation at the bench, and went on to lead a bioinformatics team delivering NGS analysis. At MicrobiotiX I now work on bacteriophages: I analyze their genomes, compare receptor-binding proteins by sequence and structure, and build the databases that support both.

My work covers microbial genomes, microbiomes, transcriptomes and human single-cell data. Because I have worked as an experimentalist, an analyst, a team lead and a developer, I can take a project from the biological question to software that other researchers can use.

I also engineer the AI agents I work with. I write the specification and the acceptance tests, agents carry out much of the implementation, and I check the results against independent evidence before I rely on them.

#section("EXPERIENCE")

#role("MicrobiotiX", "Senior Researcher · Bioinformatics", "2026.07 - PRESENT", [
  - *Can genome analysis find a phage usable as a therapy?* I cut that question into four steps that can each be checked: genome completeness, a lytic-or-lysogenic safety call, host range from receptor-binding proteins, and a check against published Tn-seq data, where my pipeline matched 91.2-100% of the published gene calls.
  - Analyze bacterial and phage genomes; compare receptor-binding proteins by sequence and structure.
  - Designed and built a genome database with a web interface, access control and links from analysis results to their source files.
  - Built a receptor-binding protein reference database and prediction tools; contribute to cocktail selection software and provide technical support.
])

#role("Wittgenbio", "Computational Biology Research", "2026.07 - 2026.10", [
  #text(size: 8pt, fill: muted)[Concurrent role alongside employment at MicrobiotiX (approximately three months).]

  - Built a colorectal cancer (CRC) single-cell atlas from public studies: standardized metadata, integrated the studies and annotated cell types.
  - Carried out CRC marker discovery: compared tumor and normal-tissue expression and prepared a table of marker candidates.
])

#role("Sanigen", "Bioinformatics Team Lead · Senior Researcher", "2020.03 - 2025.11", [
  - *Marker discovery by pan-genome comparison, primer design with in silico dimer and hairpin checks, and an NGS pipeline that calls each marker from raw reads.* The panel led to two papers, patents granted in Korea, Japan and Europe, and a government new-technology certification naming the panel (2022.12).
  - Managed NGS analysis services and the bioinformatics team: more than 300 analyses a year from request to reviewed report, covering genomics, microbiome and transcriptome work.
  - Automated analysis workflows and reports and contributed to marker and panel research.
  - Provided technical support to clients and internal researchers and operated analysis infrastructure.
  - One of three team leads who wrote the technical-evaluation material for the technology-special listing, including the marker-search and panel sections, and answered the evaluators' questions; the evaluation of 2023.01 covered the company's technology as a whole.
])

#section("SELECTED COMPANY PROJECTS")

#grid(columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 12pt,
  proj("Research database", [Genome Database for Bacteria and Phages], [Designed and built a database that links genome files to their samples, quality checks and analysis history. Core functions are implemented; development continues.]),
  proj("Protein analysis", [In Silico RBP Analysis], [I extract receptor-binding protein sequences from phage genomes, compare them by sequence and structure, and organize the results in a searchable reference database.]),
  proj("Phage functional genomics", [Phage Tn-seq Pipeline], [Built a phage Tn-seq (transposon insertion sequencing) pipeline and tested it on published datasets. Processed 73 public sequencing runs and 672 million reads; across 12 comparisons with the authors' tables, 91.2-100% of genes received the same call.]),
  proj("Single-cell and tissue expression", [CRC Marker Discovery and Single-Cell Atlas], [Integrated public CRC studies into an annotated H5AD atlas. Compared tumor with external normal-tissue expression and prepared a table of marker candidates using normal-tissue expression filters.]),
  proj("Reproducible analysis platform", [Sanigen Integrated Microbial Genomics Platform], [Designed and maintained a shared Snakemake platform for 16S, ITS, WGS, and Illumina-ONT hybrid assembly. Standardized inputs, execution environments, QC checkpoints, logs, and report packaging to support reproducible analysis and review.]),
  proj("Marker discovery", [Comparative Genomics-Based Marker Discovery], [Compared complete microbial genomes to identify candidate marker regions and assess their specificity, conservation, and suitability for downstream assays. Prioritized an approximately 17 kb region for experimental follow-up.]),
)

#section("PERSONAL PROJECTS")
- *AI-agent system*: Shared rules, automatic checks and session handoffs for Claude Code and Codex, in daily use.
- *Zonepad*: A macOS app that places windows with the keyboard alone. Public v0.9.0, free for personal use, source viewable. #link("https://github.com/Bruce-BC/zonepad")[Source code] · #link("https://github.com/Bruce-BC/zonepad/releases/tag/v0.9.0")[v0.9.0 release]
- *Pointype*: A macOS app for global text search: type some text, see where it appears across open windows, and go to the match you choose. Built for my own use; source code is private.
- *Literature Atlas*: Maps a Zotero library for reading and search. Public, MIT.

#section("TECHNICAL SKILLS")
#grid(columns: (44mm, 1fr), row-gutter: 6pt,
  [*Genomics*], [Bacterial WGS, phage genomics, assembly, annotation, comparative genomics, KL typing],
  [*Phage and protein*], [Tail/RBP analysis, depolymerase curation, structure comparison (Foldseek), reference databases],
  [*AI-agent engineering*], [Claude Code, Codex, specification and acceptance tests, automatic checks, session handoffs],
  [*Single-cell analysis*], [CRC atlas construction, cell-type annotation, marker discovery],
  [*Workflow engineering*], [Reproducible analysis workflows and execution environments (Snakemake)],
  [*Programming*], [Python, R, Bash, Git],
  [*Phage annotation*], [Pharokka],
)

#section("EDUCATION")
*M.S., Medical Science* · Kyungpook National University School of Medicine · 2016.02 - 2018.08 \
*B.S., Biotechnology; Minor in Psychology* · Kyungpook National University · 2008.03 - 2016.02

#section("SELECTED PUBLICATIONS & IP")
- Park et al. Novel next generation sequencing panel method for multiple detection and identification of foodborne pathogens in agricultural wastewater. *Frontiers in Microbiology* 14 (2023).
- Park et al. Development and evaluation of a next-generation sequencing panel for pathogens in fermented foods. *Journal of Microbiology and Biotechnology* 33(1) (2023).
- Kang et al. Nothofagin suppresses mast cell-mediated allergic inflammation. *Chemico-Biological Interactions* 298 (2019).
- Patent, joint inventor: primer set and detection method for 16 foodborne pathogens. Granted 2025.02 (KR 10-2776539, JP 7457338, EP 4110958).
- Patent, joint inventor: biomarkers and detection method for 17 foodborne pathogens. Granted 2025.11 (KR 10-2893646). Two further applications, filed 2022.12 and 2023.09, were not granted.

#section("LANGUAGE")
Korean - Native #h(12pt) English - IELTS 6.5 (October 2023)
