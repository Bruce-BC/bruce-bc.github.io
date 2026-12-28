---
layout: about
title: About
permalink: /
subtitle: Bioinformatics scientist at MicrobiotiX, working on phage genomes and the tools around them.

profile:
  align: right
  image: prof_pic.jpg
  image_circular: true

selected_papers: false
social: false

announcements:
  enabled: false
  scrollable: false
  limit: 0

latest_posts:
  enabled: false
  scrollable: false
  limit: 0
---

<div class="pf-intro" markdown="1">

I have worked in applied genomics for more than six years. I trained in biotechnology and medical science, studied allergic inflammation at the bench, and then led a bioinformatics team that delivered NGS analysis. At MicrobiotiX I now work on bacteriophages: I analyze their genomes, compare receptor-binding proteins by sequence and structure, and build the databases that support both.

Along the way I have worked with microbial genomes, microbiomes, transcriptomes and human single-cell data. Having been an experimentalist, an analyst, a team lead and a developer, I can take a project from the biological question to software that other researchers use.

I also build with AI coding agents. I write the specification and the acceptance tests, the agents do much of the implementation, and I check the result against independent evidence before I rely on it. [How I work with them]({% link _pages/vibe-coding.md %}).

</div>

<ul class="pf-links">
  <li><a href="{{ '/assets/pdf/Byungcheol_Kang_Bioinformatics_Resume.pdf' | relative_url }}">Resume (PDF)</a></li>
  <li><a href="{{ '/assets/pdf/Byungcheol_Kang_Bioinformatics_Portfolio.pdf' | relative_url }}">Portfolio (PDF)</a></li>
  <li><a href="mailto:{{ site.data.socials.email }}">Email</a></li>
  <li><a href="https://github.com/{{ site.data.socials.github_username }}">GitHub</a></li>
  <li><a href="https://scholar.google.com/citations?user={{ site.data.socials.scholar_userid }}">Google Scholar</a></li>
  <li><a href="https://orcid.org/{{ site.data.socials.orcid_id }}">ORCID</a></li>
  <li><a href="https://www.linkedin.com/in/{{ site.data.socials.linkedin_username }}">LinkedIn</a></li>
</ul>

## Company work

<ul class="pf-rows">
  <li>
    <div class="pf-rows__head"><a class="pf-rows__title" href="{% link _projects/genome-database.md %}">Genome database for bacteria and phages</a><span class="pf-rows__meta">MicrobiotiX · in development</span></div>
    <p>Links genome files to their samples, quality checks and analysis history.</p>
  </li>
  <li>
    <div class="pf-rows__head"><a class="pf-rows__title" href="{% link _projects/in-silico-rbp-analysis.md %}">In silico RBP analysis</a><span class="pf-rows__meta">MicrobiotiX</span></div>
    <p>Receptor-binding proteins compared by sequence and structure in one reference database.</p>
  </li>
  <li>
    <div class="pf-rows__head"><a class="pf-rows__title" href="{% link _projects/bulk-to-single-cell-and-virtual-cell.md %}">CRC marker discovery and single-cell atlas</a><span class="pf-rows__meta">Wittgenbio · 2026</span></div>
    <p>An atlas built from public studies, and marker candidates from tumor and normal-tissue comparison.</p>
  </li>
  <li>
    <div class="pf-rows__head"><a class="pf-rows__title" href="{% link _projects/integrated-microbial-genomics-platform.md %}">Integrated microbial genomics platform</a><span class="pf-rows__meta">Sanigen</span></div>
    <p>One reproducible execution model for 16S, ITS, WGS and hybrid assembly.</p>
  </li>
</ul>

All cases, grouped by company: [Projects]({% link _pages/projects.md %}).

## Career

<ul class="pf-timeline">
  <li><span class="pf-when">Jul 2026 – present</span><span><strong>MicrobiotiX</strong> · Senior Researcher, Bioinformatics</span></li>
  <li><span class="pf-when">Jul – Oct 2026</span><span><strong>Wittgenbio</strong> · Computational Biology Research, alongside MicrobiotiX</span></li>
  <li><span class="pf-when">Mar 2020 – Nov 2025</span><span><strong>Sanigen</strong> · Bioinformatics Team Lead, Senior Researcher</span></li>
  <li><span class="pf-when">2008 – 2018</span><span><strong>Kyungpook National University</strong> · M.S. Medical Science, B.S. Biotechnology</span></li>
</ul>

Responsibilities by company: [Experience]({% link _pages/experience.md %}).

## Personal projects

<ul class="pf-rows">
  <li>
    <div class="pf-rows__head"><a class="pf-rows__title" href="{% link _pages/vibe-coding.md %}">Working with Claude Code and Codex</a><span class="pf-rows__meta">in daily use</span></div>
    <p>One shared rulebook, automatic checks and handoffs that let two AI agents work like a small team.</p>
  </li>
  <li>
    <div class="pf-rows__head"><a class="pf-rows__title" href="{% link _projects/zonepad.md %}">Zonepad</a><span class="pf-rows__meta">macOS app · public v0.9.0</span></div>
    <p>Places windows with the keyboard alone.</p>
  </li>
  <li>
    <div class="pf-rows__head"><a class="pf-rows__title" href="{% link _projects/pointype.md %}">Pointype</a><span class="pf-rows__meta">macOS app · for my own use</span></div>
    <p>Global text search: find text across open windows and jump to the match.</p>
  </li>
  <li>
    <div class="pf-rows__head"><a class="pf-rows__title" href="{% link _projects/herdr-blink.md %}">herdr-blink, extended</a><span class="pf-rows__meta">fork of an MIT project</span></div>
    <p>A terminal session switcher I extended with a per-project progress view.</p>
  </li>
</ul>

## Selected publications

{% include selected_papers.liquid %}

All seven papers and the patent: [Publications]({% link _pages/publications.md %}).
