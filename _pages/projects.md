---
title: "Projects"
description: "Open-source tools and research code: MoonOceans Agent, mini-code-cli, optimizer-agent, robust_kernelbench, and StateAct."
permalink: /projects
---
<!-- Bismillahi Rahmani Raheem -->

Selected open-source tools and research code I build and maintain.

<div class="project-list">
  <article class="project-item project-item--moonoceans">
    <div class="project-item__media">
      <img src="{{ site.baseurl }}/images/projects/moonoceans.jpg" alt="MoonOceans Agent desktop app showing a chat session in the MoonOceans night-ocean theme" loading="lazy">
    </div>
    <div class="project-item__body">
      <h2><a href="https://moonoceans.com">MoonOceans Agent</a></h2>
      <p class="project-item__tag">Python · Desktop app · Local &amp; SSH agents · v0.2.10</p>
      <p><strong>MoonOceans Agent</strong> is a local-first desktop shell for mini-code. Native macOS window, host-grouped sessions with SSH export to Local, dynamic SSH password/2FA prompts, streaming chat, per-session settings, sticky model providers, unread-session notification dots when a turn finishes in another session, a theme picker, and a single-file command, with zero required Python dependencies. Docs and downloads live at <a href="https://moonoceans.com">moonoceans.com</a>.</p>
      <div class="app-downloads" data-app-downloads>
        <span class="app-downloads__label">Download the desktop app · v0.2.10</span>
        <div class="app-downloads__fallback">
          <p class="project-item__links">
            <a href="https://github.com/ai-nikolai/MoonOceansAgent/releases/download/v0.2.10/MoonOceans-0.2.10-macos-arm64.dmg" rel="noopener">macOS (Apple silicon)</a>
            <a href="https://github.com/ai-nikolai/MoonOceansAgent/releases/download/v0.2.10/MoonOceans-0.2.10-macos-universal.dmg" rel="noopener">macOS (Intel)</a>
            <a href="https://github.com/ai-nikolai/MoonOceansAgent/releases/download/v0.2.10/MoonOceans-0.2.10-linux-x86_64.tar.gz" rel="noopener">Linux (x86_64)</a>
            <a href="https://github.com/ai-nikolai/MoonOceansAgent/releases/download/v0.2.10/MoonOceans-0.2.10-windows-x64.zip" rel="noopener">Windows (x64)</a>
          </p>
          <p class="app-downloads__fallback-curl">Or install from the terminal: <code>curl -fsSL https://moonoceans.com/install.sh | sh</code></p>
          <p class="app-downloads__fallback-curl">Windows: <code>irm https://moonoceans.com/install.ps1 | iex</code></p>
        </div>
        <div class="app-downloads__grid">
          <button type="button" class="app-download" data-app-option data-os="curl" data-label="CURL command" aria-pressed="false" title="CURL install command">
            <i class="fas fa-terminal" aria-hidden="true"></i>
            <span>CURL</span>
          </button>
          <button type="button" class="app-download" data-app-option data-os="apple" data-label="macOS (Apple silicon)" data-url="https://github.com/ai-nikolai/MoonOceansAgent/releases/download/v0.2.10/MoonOceans-0.2.10-macos-arm64.dmg" aria-pressed="false" title="macOS (Apple silicon, native arm64 build)">
            <i class="fab fa-apple" aria-hidden="true"></i>
            <span>macOS ARM</span>
          </button>
          <button type="button" class="app-download" data-app-option data-os="apple" data-label="macOS (Intel)" data-url="https://github.com/ai-nikolai/MoonOceansAgent/releases/download/v0.2.10/MoonOceans-0.2.10-macos-universal.dmg" aria-pressed="false" title="macOS (Intel: universal build, runs on Apple silicon too)">
            <i class="fab fa-apple" aria-hidden="true"></i>
            <span>macOS Intel</span>
          </button>
          <button type="button" class="app-download" data-app-option data-os="linux" data-label="Linux (x86_64)" data-url="https://github.com/ai-nikolai/MoonOceansAgent/releases/download/v0.2.10/MoonOceans-0.2.10-linux-x86_64.tar.gz" aria-pressed="false" title="Linux (x86_64)">
            <i class="fab fa-linux" aria-hidden="true"></i>
            <span>Linux</span>
          </button>
          <button type="button" class="app-download" data-app-option data-os="windows" data-label="Windows (x64)" data-url="https://github.com/ai-nikolai/MoonOceansAgent/releases/download/v0.2.10/MoonOceans-0.2.10-windows-x64.zip" aria-pressed="false" title="Windows (x64)">
            <i class="fab fa-windows" aria-hidden="true"></i>
            <span>Windows</span>
          </button>
        </div>
        <div class="app-downloads__action">
          <a class="app-download-button hidden" data-app-download-button href="#" rel="noopener">
            <i class="fas fa-download" aria-hidden="true"></i>
            <span data-app-download-label>Download</span>
          </a>
          <div class="install-snippet hidden" data-app-curl>
            <code>curl -fsSL https://moonoceans.com/install.sh | sh</code>
            <button type="button" class="copy-btn" data-copy="curl -fsSL https://moonoceans.com/install.sh | sh" aria-label="Copy install command">Copy</button>
          </div>
        </div>
        <div class="app-downloads__note hidden" data-app-note="apple">
          <i class="fas fa-circle-info app-downloads__note-icon" aria-hidden="true"></i>
          <span>Apple silicon gets a native arm64 build; Intel (or anything else) gets the universal build, which also runs on Apple silicon. Both are Developer ID signed and notarized by Apple, so they open without a Gatekeeper warning.</span>
        </div>
        <div class="app-downloads__note hidden" data-app-note="windows">
          <i class="fas fa-circle-info app-downloads__note-icon" aria-hidden="true"></i>
          <span>Windows may show a SmartScreen warning because the executable is not Authenticode-signed; choose <strong>More info</strong> → <strong>Run anyway</strong>.</span>
        </div>
      </div>
      <p class="project-item__links">
        <a href="https://moonoceans.com">Website</a>
        <a href="https://github.com/ai-nikolai/MoonOceansAgent">GitHub</a>
        <a href="https://pypi.org/project/moonoceans/">PyPI</a>
        <a href="https://moonoceans.com/install.sh">Install script</a>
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
      <p>A minimal coding-agent CLI for experimenting with LLM agents. No bloat, no telemetry: plan mode, sub-agents, shell tools, skills, session compaction, and a single runtime dependency.</p>
      <p class="project-item__links">
        <a href="https://github.com/ai-nikolai/mini-code-cli">GitHub</a>
        <a href="https://pypi.org/project/mini-code-cli/">PyPI</a>
      </p>
    </div>
  </article>

  <article class="project-item">
    <div class="project-item__media">
      <img src="{{ site.baseurl }}/images/projects/optimizer-agent.svg" alt="Chart: score rising across generations on three independent islands, whose best candidates become the next prompt" loading="lazy">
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
      <img src="{{ site.baseurl }}/images/projects/robust-kernelbench.svg" alt="Diagram: the Robust KernelBench pipeline of Inference, Compile, Evaluate and Analysis, with the silent failures it catches" loading="lazy">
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
      <img src="{{ site.baseurl }}/images/projects/stateact.svg" alt="Diagram: the StateAct loop of Observation, State, Self-prompt and Action, with the state chain carried forward" loading="lazy">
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
