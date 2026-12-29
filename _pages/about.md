---
layout: about
title: About
permalink: /
subtitle: I analyze phage genomes at MicrobiotiX and build the software that work needs.
photo: /assets/img/prof_pic.jpg
---

I started at the bench, studying allergic inflammation, and moved into genomics in 2020. At Sanigen I was the bioinformatics team lead, running NGS analysis for microbial genomes and microbiomes. I am an author on seven papers and a joint inventor on two granted patents, one of them granted in Korea, Japan and Europe.

These days I also build software with Claude Code and Codex: a public Mac app, a genome database, and the tools I run the agents with. [How I work with them]({% link _pages/vibe-coding.md %})

<ul class="pf-links">
  <li><a href="{{ '/assets/pdf/Byungcheol_Kang_Bioinformatics_Resume.pdf' | relative_url }}">Resume (PDF)</a></li>
  <li><a href="{{ '/assets/pdf/Byungcheol_Kang_Bioinformatics_Portfolio.pdf' | relative_url }}">Portfolio (PDF)</a></li>
  <li><a href="mailto:{{ site.data.socials.email }}">Email</a></li>
  <li><a href="https://github.com/{{ site.data.socials.github_username }}">GitHub</a></li>
  <li><a href="https://scholar.google.com/citations?user={{ site.data.socials.scholar_userid }}">Scholar</a></li>
  <li><a href="https://orcid.org/{{ site.data.socials.orcid_id }}">ORCID</a></li>
  <li><a href="https://www.linkedin.com/in/{{ site.data.socials.linkedin_username }}">LinkedIn</a></li>
</ul>

## Work

<div class="hm-work">
  <section>
    <div class="hm-work__who"><h3>MicrobiotiX</h3><p>Senior Researcher</p><p>Jul 2026 – present</p></div>
    <div>
      <p>Can genome analysis find a phage usable as a therapy? Four steps that can each be checked: genome completeness, a lytic-or-lysogenic safety call, host range from receptor-binding proteins, and a Tn-seq check that matched 91.2–100% of the published gene calls. The database behind them is mine as well.</p>
      <ul class="pf-links">
        <li><a href="{% link _projects/genome-database.md %}">Genome database</a></li>
        <li><a href="{% link _projects/in-silico-rbp-analysis.md %}">In silico RBP analysis</a></li>
        <li><a href="{% link _projects/klebsiella-phage-genomics-and-tail-design.md %}">Klebsiella phage genomics</a></li>
        <li><a href="{% link _projects/phage-assembly-and-annotation.md %}">Phage assembly</a></li>
      </ul>
    </div>
  </section>
  <section>
    <div class="hm-work__who"><h3>Wittgenbio</h3><p>Computational Biology</p><p>Jul – Oct 2026</p></div>
    <div>
      <p>A colorectal cancer single-cell atlas from public studies, used to look for marker candidates.</p>
      <ul class="pf-links">
        <li><a href="{% link _projects/bulk-to-single-cell-and-virtual-cell.md %}">CRC marker discovery and atlas</a></li>
      </ul>
    </div>
  </section>
  <section>
    <div class="hm-work__who"><h3>Sanigen</h3><p>Bioinformatics Team Lead</p><p>Mar 2020 – Nov 2025</p></div>
    <div>
      <p>Marker discovery by pan-genome comparison, primer design checked in silico, then an NGS pipeline that calls each marker from raw reads — the panel behind it earned a new-technology certification (2022.12). My team delivered more than 300 analyses a year, from raw reads to the reviewed report.</p>
      <ul class="pf-links">
        <li><a href="{% link _projects/integrated-microbial-genomics-platform.md %}">Genomics platform</a></li>
        <li><a href="{% link _projects/foodborne-pathogen-ngs-panel.md %}">Pathogen panel</a></li>
        <li><a href="{% link _projects/comparative-genomics-marker-discovery.md %}">Marker discovery</a></li>
        <li><a href="{% link _projects/analysis-operations-and-qa.md %}">Analysis operations</a></li>
      </ul>
    </div>
  </section>
</div>

<p class="hm-edu"><b>Education</b> <span>M.S. Medical Science, B.S. Biotechnology, Kyungpook National University</span></p>

## On my own time

<ul class="hm-own">
  <li><a href="{% link _projects/zonepad.md %}">Zonepad</a> <span>places Mac windows by keyboard</span></li>
  <li><a href="{% link _projects/herdr-blink.md %}">herdr-blink</a> <span>a fork with a project view</span></li>
  <li><a href="{% link _projects/pointype.md %}">Pointype</a> <span>finds text across open windows</span></li>
</ul>

## Selected papers

<div class="hm-papers">
{% bibliography --group_by none --query @*[key=kang2019nothofagin] %}
{% bibliography --group_by none --query @*[selected=true && key!=kang2019nothofagin] %}
</div>

[All papers and patents]({% link _pages/publications.md %})
