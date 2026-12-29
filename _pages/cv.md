---
layout: page
permalink: /cv/
title: CV
nav: true
nav_order: 6
head_links:
  - { label: Resume (PDF), url: /assets/pdf/Byungcheol_Kang_Bioinformatics_Resume.pdf }
description: Experience, education, papers and technical skills in short form.
---

{% assign cv = site.data.cv.cv %}

<div class="cv-who">
  <p class="cv-who__name">{{ cv.name }}</p>
  <p>{{ cv.label }}</p>
  <ul class="pf-links">
    <li>{{ cv.location }}</li>
    <li><a href="mailto:{{ site.data.socials.email }}">Email</a></li>
    <li><a href="https://github.com/{{ site.data.socials.github_username }}">GitHub</a></li>
    <li><a href="https://www.linkedin.com/in/{{ site.data.socials.linkedin_username }}">LinkedIn</a></li>
    <li><a href="https://scholar.google.com/citations?user={{ site.data.socials.scholar_userid }}">Scholar</a></li>
    <li><a href="https://orcid.org/{{ site.data.socials.orcid_id }}">ORCID</a></li>
  </ul>
</div>

## Experience

<div class="cv-rows">
{%- for job in cv.sections.Experience -%}
  <section>
    <p class="cv-when">{{ job.when }}</p>
    <div>
      <div class="cv-title"><h3>{{ job.position }}</h3><span>{{ job.company }}</span></div>
      {%- if job.summary %}<p class="pf-small">{{ job.summary }}</p>{% endif -%}
      <ul>
        {%- for line in job.highlights -%}<li>{{ line }}</li>{%- endfor -%}
      </ul>
    </div>
  </section>
{%- endfor -%}
</div>

[Full detail in Experience]({% link _pages/experience.md %})

## Education

<div class="cv-rows cv-rows--tight">
{%- for school in cv.sections.Education -%}
  <section>
    <p class="cv-when">{{ school.when }}</p>
    <div class="cv-title"><h3>{{ school.degree }}</h3><span>{{ school.institution }}</span></div>
  </section>
{%- endfor -%}
</div>

## Papers

Seven papers, two granted patents and two further applications, all as joint inventor. [Publications]({% link _pages/publications.md %})

## Skills

<div class="cv-rows cv-rows--tight">
{%- for skill in cv.sections.Skills -%}
  <section>
    <p class="cv-when">{{ skill.name }}</p>
    <p>{{ skill.keywords }}</p>
  </section>
{%- endfor -%}
</div>

## My own projects

<ul class="pf-links">
  <li><a href="{% link _projects/zonepad.md %}">Zonepad</a></li>
  <li><a href="{% link _projects/pointype.md %}">Pointype</a></li>
  <li><a href="{% link _projects/herdr-blink.md %}">herdr-blink</a></li>
  <li><a href="https://github.com/Bruce-BC/literature-atlas">Literature Atlas</a></li>
</ul>
