---
layout: page
permalink: /publications/
title: publications
nav: true
nav_order: 2
---

{% comment %} Papers come from _bibliography/papers.bib. "Coming soon" disappears once there is one. {% endcomment %}
{% capture papers %}{% bibliography %}{% endcapture %}

{% if papers contains '<li' %}

{% include bib_search.liquid %}

<div class="publications">

{{ papers }}

</div>

{% else %}

Coming soon.

{% endif %}
