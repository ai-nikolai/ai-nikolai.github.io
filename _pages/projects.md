---
title: "Projects"
description: "Open-source tools and research code: mini-code-cli, optimizer-agent, robust_kernelbench, and StateAct."
permalink: /projects
---
<!-- Bismillahi Rahmani Raheem -->

Selected open-source tools and research code I build and maintain.

<div class="project-list">
  <article class="project-item project-item--superagent">
    <div class="project-item__media">
      <img src="{{ site.baseurl }}/images/projects/superagent.jpg" alt="SuperAgent desktop app showing a chat session in the dark solar theme" loading="lazy">
    </div>
    <div class="project-item__body">
      <h2><a href="https://github.com/ai-nikolai/SuperAgent">SuperAgent</a></h2>
      <p class="project-item__tag">Python · Desktop app · Local &amp; SSH agents</p>
      <p>A local-first desktop shell for mini-code. Native macOS window, host-grouped sessions with SSH export to Local, dynamic SSH password/2FA prompts, streaming chat, per-session settings, sticky model providers, a theme picker, and a single-file command — zero required Python dependencies.</p>
      <div class="app-downloads">
        <span class="app-downloads__label">Download the desktop app</span>
        <div class="app-downloads__grid">
          <a class="app-download" href="https://github.com/ai-nikolai/SuperAgent/releases/latest/download/SuperAgent-macos-arm64.dmg">
            <i class="fab fa-apple" aria-hidden="true"></i>
            <span>macOS<small>Apple silicon</small></span>
          </a>
          <a class="app-download" href="https://github.com/ai-nikolai/SuperAgent/releases/latest/download/SuperAgent-macos-x86_64.dmg">
            <i class="fab fa-apple" aria-hidden="true"></i>
            <span>macOS<small>Intel</small></span>
          </a>
          <a class="app-download" href="https://github.com/ai-nikolai/SuperAgent/releases/latest/download/SuperAgent-linux-x86_64.tar.gz">
            <i class="fab fa-linux" aria-hidden="true"></i>
            <span>Linux<small>x86_64</small></span>
          </a>
          <a class="app-download" href="https://github.com/ai-nikolai/SuperAgent/releases/latest/download/SuperAgent-windows-x64.zip">
            <i class="fab fa-windows" aria-hidden="true"></i>
            <span>Windows<small>x64</small></span>
          </a>
        </div>
      </div>
      <p class="app-downloads__note">macOS builds are Developer ID signed and notarized when release signing secrets are configured. If Gatekeeper blocks the first launch, right-click <strong>SuperAgent</strong> → <strong>Open</strong> (or run <code>xattr -dr com.apple.quarantine /Applications/SuperAgent.app</code>).</p>
      <div class="install-snippet">
        <code>curl -fsSL https://nikolairozanov.com/install.sh | sh</code>
        <button type="button" class="copy-btn" data-copy="curl -fsSL https://nikolairozanov.com/install.sh | sh" aria-label="Copy install command">Copy</button>
      </div>
      <p class="project-item__links">
        <a href="https://github.com/ai-nikolai/SuperAgent">GitHub</a>
        <a href="https://pypi.org/project/superagent-desktop/">PyPI</a>
        <a href="https://nikolairozanov.com/install.sh">Install script</a>
      </p>
    </div>
  </article>

  <article class="project-item project-item--gif">
    <div class="project-item__media">
      <img src="{{ site.baseurl }}/images/projects/mini-code-cli.gif" alt="mini-code-cli running in a terminal" loading="lazy">
    </div>
    <div class="project-item__body">
      <h2><a href="https://github.com/ai-nikolai/mini-code-cli">mini-code-cli</a></h2>
      <p class="project-item__tag">Python · CLI · LLM agents</p>
      <p>A minimal coding-agent CLI for experimenting with LLM agents. No bloat, no telemetry — plan mode, sub-agents, shell tools, skills, session compaction, and a single runtime dependency.</p>
      <p class="project-item__links">
        <a href="https://github.com/ai-nikolai/mini-code-cli">GitHub</a>
        <a href="https://pypi.org/project/mini-code-cli/">PyPI</a>
      </p>
    </div>
  </article>

  <article class="project-item">
    <div class="project-item__media">
      <img src="{{ site.baseurl }}/images/projects/optimizer-agent.jpg" alt="optimizer-agent project cover" loading="lazy">
    </div>
    <div class="project-item__body">
      <h2><a href="https://github.com/ai-nikolai/optimizer-agent">optimizer-agent</a></h2>
      <p class="project-item__tag">Python · Optimization · CUDA</p>
      <p>A library for AI science tasks: LLM agents that automatically optimize and discover solutions, with examples for CUDA kernel engineering.</p>
      <p class="project-item__links">
        <a href="https://github.com/ai-nikolai/optimizer-agent">GitHub</a>
      </p>
    </div>
  </article>

  <article class="project-item">
    <div class="project-item__media">
      <img src="{{ site.baseurl }}/images/projects/robust-kernelbench.jpg" alt="robust_kernelbench project cover" loading="lazy">
    </div>
    <div class="project-item__body">
      <h2><a href="https://github.com/ai-nikolai/robust_kernelbench">robust_kernelbench</a></h2>
      <p class="project-item__tag">Python · KernelBench · Evaluation</p>
      <p>An upgraded KernelBench that fixes silent GPU and runtime failures, adds distributed compilation, and reports more detailed metrics. Code for the FIL Hypothesis paper.</p>
      <p class="project-item__links">
        <a href="https://github.com/ai-nikolai/robust_kernelbench">GitHub</a>
        <a href="https://arxiv.org/abs/2606.30442">Paper</a>
      </p>
    </div>
  </article>

  <article class="project-item">
    <div class="project-item__media">
      <img src="{{ site.baseurl }}/images/projects/stateact.jpg" alt="StateAct project cover" loading="lazy">
    </div>
    <div class="project-item__body">
      <h2><a href="https://github.com/ai-nikolai/StateAct">StateAct</a></h2>
      <p class="project-item__tag">Python · Agents · Reasoning</p>
      <p>Official code for StateAct, a state-tracking and self-prompting agent that improves base LLM agents on ALFWorld, WebShop, and TextCraft.</p>
      <p class="project-item__links">
        <a href="https://github.com/ai-nikolai/StateAct">GitHub</a>
        <a href="https://arxiv.org/abs/2410.02810">Paper</a>
      </p>
    </div>
  </article>
</div>

More code on [GitHub](https://github.com/ai-nikolai).
