---
layout: page
title: Projects
permalink: /projects/
description: Work cases grouped by company, newest first. My own projects are listed last.
nav: true
nav_order: 1
---

<section class="pj">
  <h2>MicrobiotiX <span>Jul 2026 – present</span></h2>
  <div class="pj-lead">
    <h3><a href="{% link _projects/genome-database.md %}">Genome database for bacteria and phages</a> <span>in development</span></h3>
    <p>Years of genome files, linked to their samples, checks and analysis history.</p>
  </div>
  <div class="pj-lead pj-lead--figure">
    <div>
      <h3><a href="{% link _projects/in-silico-rbp-analysis.md %}">In silico RBP analysis</a></h3>
      <p>Receptor-binding proteins compared by sequence and structure.</p>
    </div>
    <div class="pf-schematic">
      {% include figures/rbp-workflow-wide.svg %}
      {% include figures/rbp-workflow-tall.svg %}
    </div>
  </div>
  <ul class="pj-more">
    <li><a href="{% link _projects/klebsiella-phage-genomics-and-tail-design.md %}">Klebsiella phage genomics</a><span>bacterial and phage genomes in one reference</span></li>
    <li><a href="{% link _projects/phage-assembly-and-annotation.md %}">Phage assembly</a><span>from reads to an annotated one-contig genome</span></li>
  </ul>
</section>

<section class="pj">
  <h2>Wittgenbio <span>Jul – Oct 2026</span></h2>
  <div class="pj-lead">
    <h3><a href="{% link _projects/bulk-to-single-cell-and-virtual-cell.md %}">CRC marker discovery and single-cell atlas</a></h3>
    <p>Public studies joined into one atlas, then searched for marker candidates.</p>
  </div>
</section>

<section class="pj">
  <h2>Sanigen <span>Mar 2020 – Nov 2025</span></h2>
  <div class="pj-lead pj-lead--figure">
    <div>
      <h3><a href="{% link _projects/integrated-microbial-genomics-platform.md %}">Integrated microbial genomics platform</a></h3>
      <p>One Snakemake platform for 16S, ITS, WGS and hybrid assembly.</p>
    </div>
    <img class="pj-shot" src="{{ '/assets/img/projects/sanigen-16s-pcoa.svg' | relative_url }}" width="545" height="465" alt="Weighted UniFrac plot from a 16S report, nine anonymized samples">
  </div>
  <ul class="pj-more">
    <li><a href="{% link _projects/foodborne-pathogen-ngs-panel.md %}">Foodborne pathogen panel</a><span>two papers and two granted patents</span></li>
    <li><a href="{% link _projects/comparative-genomics-marker-discovery.md %}">Marker discovery</a><span>whole genomes narrowed to a 17 kb region</span></li>
    <li><a href="{% link _projects/analysis-operations-and-qa.md %}">Analysis operations</a><span>how requests became reviewed reports</span></li>
  </ul>
</section>

<section class="pj">
  <h2>My own projects</h2>
  <ul class="pj-more">
    <li><a href="{% link _projects/zonepad.md %}">Zonepad</a><span>Mac app, public v0.9.0</span></li>
    <li><a href="{% link _projects/pointype.md %}">Pointype</a><span>Mac app, for my own use</span></li>
    <li><a href="{% link _projects/herdr-blink.md %}">herdr-blink, extended</a><span>fork of an MIT project</span></li>
    <li><a href="{% link _projects/phage-lifestyle-evidence-prototype.md %}">Phage lifestyle prototype</a><span>research prototype</span></li>
    <li><a href="{% link _pages/vibe-coding.md %}">How I build with AI agents</a><span>Vibe Coding</span></li>
  </ul>
</section>
