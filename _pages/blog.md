---
layout: single
title: "Blog"
permalink: /blog/
author_profile: true
description: "Writing on conversational AI, language understanding, and machine learning research."
---
<p class="post-intro">Writing on conversational AI, language understanding, and machine learning research<button class="post-peek" type="button" data-post-peek aria-expanded="false" aria-controls="hidden-posts" aria-label="Show the hidden posts">.</button></p>

<div class="post-grid">
  {% for post in site.posts %}{% unless post.hidden %}
  {% include post-card.html post=post %}{% endunless %}{% endfor %}
</div>

{% assign hidden_posts = site.posts | where: "hidden", true %}
{% if hidden_posts.size > 0 %}
<div class="post-grid" id="hidden-posts" data-hidden-posts hidden>
  {% for post in hidden_posts %}{% include post-card.html post=post %}{% endfor %}
</div>
{% endif %}

[Subscribe via RSS]({{ site.baseurl }}/feed.xml)
