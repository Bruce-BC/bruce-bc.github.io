---
layout: about
title: About
permalink: /
subtitle: Bioinformatics Scientist · Phage Genomics · Protein Analysis · AI-Agent Engineering

profile:
  align: right
  image: prof_pic.jpg
  image_circular: true
  more_info: >
    <p>MicrobiotiX</p>
    <p>South Korea</p>

selected_papers: true
social: true

announcements:
  enabled: false
  scrollable: false
  limit: 0

latest_posts:
  enabled: false
  scrollable: false
  limit: 0
---

<style>
  @media (max-width: 575.98px) {
    .post-header .desc {
      overflow: visible;
      white-space: normal;
    }

    article .profile.float-right {
      float: none !important;
      width: 100% !important;
      max-width: 220px;
      margin: 0 auto 2rem !important;
    }

    article .profile .more-info {
      text-align: center;
    }

    article .profile + h2 {
      clear: both;
    }
  }
</style>

<link rel="stylesheet" href="{{ '/assets/css/portfolio.css' | relative_url }}?v={{ site.time | date: '%s' }}">

I am a bioinformatics scientist with more than six years of experience in applied genomics. I trained in biotechnology and medical science, studied allergic inflammation at the bench, and went on to lead a bioinformatics team delivering NGS analysis. At MicrobiotiX I now work on bacteriophages: I analyze their genomes, compare receptor-binding proteins by sequence and structure, and build the databases that support both.

My work covers microbial genomes, microbiomes, transcriptomes and human single-cell data. Because I have worked as an experimentalist, an analyst, a team lead and a developer, I can take a project from the biological question to software that other researchers can use.

I also engineer the AI agents I work with. I write the specification and the acceptance tests, agents carry out much of the implementation, and I check the results against independent evidence before I rely on them.

<div class="pf-actions">
  <a class="pf-button pf-button--primary" href="{% link _pages/projects.md %}">View projects</a>
  <a class="pf-button" href="{{ '/assets/pdf/Byungcheol_Kang_Bioinformatics_Portfolio.pdf' | relative_url }}">Portfolio PDF</a>
  <a class="pf-button" href="{{ '/assets/pdf/Byungcheol_Kang_Bioinformatics_Resume.pdf' | relative_url }}">Resume PDF</a>
</div>

<ul class="pf-stats">
  <li><strong>6+ years</strong> in bioinformatics</li>
  <li><strong>7</strong> SCI(E) papers</li>
  <li><strong>1</strong> joint patent</li>
  <li><strong>1</strong> public macOS app</li>
</ul>

## What I do

<div class="pf-cards pf-cards--two">
  <div class="pf-card">
    <h3>Phage genomics and protein analysis</h3>
    <p>Genome assessment, receptor-binding protein comparison by sequence and structure, and reference databases.</p>
  </div>
  <div class="pf-card">
    <h3>Research databases and pipelines</h3>
    <p>A genome database for bacteria and phages, and shared workflows for 16S, ITS, WGS and hybrid assembly.</p>
  </div>
  <div class="pf-card">
    <h3>AI-agent engineering</h3>
    <p>Shared rules, automated checks and session handoffs for Claude Code and Codex, in daily use.</p>
  </div>
  <div class="pf-card">
    <h3>Team and service leadership</h3>
    <p>Nearly six years at Sanigen, leading the bioinformatics team and its NGS analysis service.</p>
  </div>
</div>

## Selected work

<div class="pf-cards">
  <a class="pf-card" href="{% link _projects/genome-database.md %}">
    <h3>Genome database for bacteria and phages</h3>
    <p>Links genome files to their samples, quality checks and analysis history.</p>
    <p class="pf-label">MicrobiotiX · In development</p>
  </a>
  <a class="pf-card" href="{% link _projects/in-silico-rbp-analysis.md %}">
    <h3>In silico RBP analysis</h3>
    <p>Receptor-binding proteins compared by sequence and structure in one reference database.</p>
    <p class="pf-label">MicrobiotiX · Computational</p>
  </a>
  <a class="pf-card" href="{% link _projects/ai-agent-engineering.md %}">
    <h3>AI-agent engineering</h3>
    <p>One shared set of rules, checks and handoffs for Claude Code and Codex.</p>
    <p class="pf-label">Independent · In daily use</p>
  </a>
  <a class="pf-card" href="{% link _projects/integrated-microbial-genomics-platform.md %}">
    <h3>Integrated microbial genomics platform</h3>
    <p>One reproducible execution model for 16S, ITS, WGS and hybrid assembly.</p>
    <p class="pf-label">Sanigen</p>
  </a>
  <a class="pf-card" href="{% link _projects/bulk-to-single-cell-and-virtual-cell.md %}">
    <h3>CRC marker discovery and single-cell atlas</h3>
    <p>An atlas built from public studies, and marker candidates from tumor and normal-tissue comparison.</p>
    <p class="pf-label">Wittgenbio</p>
  </a>
  <a class="pf-card" href="{% link _projects/zonepad.md %}">
    <h3>Zonepad</h3>
    <p>A macOS app that places windows with the keyboard alone.</p>
    <p class="pf-label">Independent · Public v0.9.0</p>
  </a>
</div>

## Career

<ul class="pf-career">
  <li><span class="pf-label">July 2026–present</span><strong>MicrobiotiX</strong>Senior Researcher · Bioinformatics</li>
  <li><span class="pf-label">July–October 2026</span><strong>Wittgenbio</strong>Computational Biology Research, concurrent with MicrobiotiX</li>
  <li><span class="pf-label">March 2020–November 2025</span><strong>Sanigen</strong>Bioinformatics Team Lead · Senior Researcher</li>
  <li><span class="pf-label">2008–2018</span><strong>Kyungpook National University</strong>M.S. Medical Science · B.S. Biotechnology</li>
  <li class="pf-career__independent"><span class="pf-label">December 2026–present · Personal projects, not company employment</span><strong>Independent macOS apps</strong><a href="{% link _projects/zonepad.md %}">Zonepad</a> places windows with the keyboard alone (<a href="https://github.com/Bruce-BC/zonepad">source code</a>, <a href="https://github.com/Bruce-BC/zonepad/releases/tag/v0.9.0">v0.9.0 release</a>). <a href="{% link _projects/pointype.md %}">Pointype</a> searches the text in open windows and takes you to the match (private source).</li>
</ul>

See the [experience page]({% link _pages/experience.md %}) for responsibilities by company.
