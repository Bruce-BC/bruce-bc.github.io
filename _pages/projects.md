---
layout: page
title: Projects
permalink: /projects/
description: Applied bioinformatics systems, research workflows, and evidence-backed outcomes.
nav: true
nav_order: 1
display_categories:
  - key: phage
    title: Phage and protein
  - key: genomics
    title: Genomics and pipelines
  - key: operations
    title: Operations
  - key: software
    title: Personal projects
    note: These are my own projects, separate from company work.
---

<div class="projects">
  <h2 class="category" id="featured">Featured company work</h2>
  {% assign featured_projects = site.projects | where_exp: "project", "project.featured" | sort: "featured" %}
  <div class="container">
    <div class="row row-cols-1 row-cols-md-2">
    {% for project in featured_projects %}
      {% include projects_horizontal.liquid %}
    {% endfor %}
    </div>
  </div>
  {% for category in page.display_categories %}
  <h2 class="category" id="{{ category.key }}">{{ category.title }}</h2>
  {% if category.note %}<p>{{ category.note }}</p>{% endif %}
  {% assign sorted_projects = site.projects | where: "category", category.key | where_exp: "project", "project.featured == nil" | sort: "importance" %}
  <div class="container">
    <div class="row row-cols-1 row-cols-md-2">
    {% for project in sorted_projects %}
      {% include projects_horizontal.liquid %}
    {% endfor %}
    </div>
  </div>
  {% endfor %}
</div>
