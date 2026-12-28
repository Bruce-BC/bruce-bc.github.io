---
layout: page
title: Projects
permalink: /projects/
description: Work cases grouped by company, newest first. My own projects are listed last.
nav: true
nav_order: 1
groups:
  - name: MicrobiotiX
    when: Jul 2026 – present
    items:
      - { slug: genome-database, meta: in development }
      - { slug: in-silico-rbp-analysis }
      - { slug: klebsiella-phage-genomics-and-tail-design }
      - { slug: phage-assembly-and-annotation }
  - name: Wittgenbio
    when: Jul – Oct 2026
    items:
      - { slug: bulk-to-single-cell-and-virtual-cell }
  - name: Sanigen
    when: Mar 2020 – Nov 2025
    items:
      - { slug: integrated-microbial-genomics-platform }
      - { slug: analysis-operations-and-qa }
      - { slug: comparative-genomics-marker-discovery }
      - { slug: foodborne-pathogen-ngs-panel, meta: 2 papers · 1 joint patent }
  - name: Personal projects
    note: My own work, separate from the company roles above.
    items:
      - { slug: ai-agent-engineering, meta: in daily use }
      - { slug: zonepad, meta: macOS app · public v0.9.0 }
      - { slug: pointype, meta: macOS app · private source }
      - { slug: herdr-blink, meta: fork of an MIT project }
      - { slug: phage-lifestyle-evidence-prototype, meta: independent research prototype }
---

{% for group in page.groups %}
<h2 id="{{ group.name | slugify }}">{{ group.name }}{% if group.when %} <span class="pf-rows__meta">{{ group.when }}</span>{% endif %}</h2>
{% if group.note %}<p class="pf-group-note">{{ group.note }}</p>{% endif %}
<ul class="pf-rows">
  {%- for item in group.items -%}
    {%- assign p = site.projects | where_exp: "x", "x.slug == item.slug" | first -%}
    {%- if p %}
  <li>
    <div class="pf-rows__head"><a class="pf-rows__title" href="{{ p.url | relative_url }}">{{ p.title }}</a>{% if item.meta %}<span class="pf-rows__meta">{{ item.meta }}</span>{% endif %}</div>
    <p>{{ p.description }}</p>
  </li>
    {%- endif -%}
  {%- endfor %}
</ul>
{% endfor %}
