---
layout: distill
title: Blog style cheat sheet
description: Every formatting element worth using in a technical post, with its source. Lives in _drafts/, so it only shows up in bin/preview.sh.
date: 2026-11-30
tags: meta
authors:
  - name: Mathew Jacob
    url: "https://mjacob1002.github.io"

# Citation keys come from this file in assets/bibliography/.
bibliography: style-cheatsheet.bib

# The distill TOC is written by hand; names must match the ## headings exactly.
toc:
  - name: Math
  - name: Citations
  - name: Footnotes and margin notes
  - name: Callouts
  - name: Figures
  - name: Code
  - name: Pitfalls
---

## Math

Inline math is `$$...$$` inside a sentence: the policy $$\pi_\theta(a \mid s)$$ maps states to action distributions.
Use Markdown for emphasis on *words* (`*policy*`), and math only for symbols ($$R$$, $$\theta$$).

Display math is `$$...$$` as its own paragraph (blank lines above and below):

$$
J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[ R(\tau) \right]
$$

Numbered equations use `\begin{equation}` with a `\label`, and you refer to them with `\eqref`:

$$
\begin{equation}
\label{eq:pg}
\nabla_\theta J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[ \sum_{t} \nabla_\theta \log \pi_\theta(a_t \mid s_t)\, R(\tau) \right]
\end{equation}
$$

Equation $$\eqref{eq:pg}$$ is the policy-gradient theorem. Multi-step derivations use `align` (numbered) or `align*` (unnumbered), with `\tag{}` for a custom label and `\text{}` for words:

$$
\begin{align*}
\nabla_\theta J(\theta)
  &= \nabla_\theta \int p_\theta(\tau)\, R(\tau)\, d\tau \\
  &= \int p_\theta(\tau)\, \nabla_\theta \log p_\theta(\tau)\, R(\tau)\, d\tau
     && \text{(log-derivative trick)} \\
  &= \mathbb{E}_{\tau \sim p_\theta}\left[ \nabla_\theta \log p_\theta(\tau)\, R(\tau) \right]
\end{align*}
$$

## Citations

Write `<d-cite key="williams1992reinforce"></d-cite>` where you want the citation.
It renders as a number that shows the full reference on hover<d-cite key="williams1992reinforce"></d-cite>, and the bibliography at the bottom is built automatically.
Cite several at once with commas<d-cite key="schulman2017ppo,sutton2018rl"></d-cite>.

The keys come from the `.bib` file named in the front matter (`bibliography: style-cheatsheet.bib`, stored in `assets/bibliography/`).
Copy BibTeX from Google Scholar or arXiv ("Export citation") straight into that file.

## Footnotes and margin notes

A footnote is `<d-footnote>text</d-footnote>`. It shows up as a hoverable number<d-footnote>Like this one. Math inside a footnote must use \(\gamma \in [0, 1)\), not dollar signs.</d-footnote> and is also listed at the end.
Inside `<d-footnote>`, write math as `\(...\)`: Markdown isn't processed there, so `$$...$$` would become a centered display equation.

For a side remark that sits in the right margin on wide screens (Tufte-style), use an aside:

<aside><p>This is a margin note. On a phone it falls back to being inline.</p></aside>

```html
<aside><p>This is a margin note.</p></aside>
```

## Callouts

> ##### TIP
>
> Callouts are blockquotes with a class. Use them sparingly, for things a skimming reader must not miss.
{: .block-tip }

> ##### WARNING
>
> Importance-sampling ratios can explode when the two policies diverge.
{: .block-warning }

> ##### DANGER
>
> Also available as `.block-danger`.
{: .block-danger }

```markdown
> ##### TIP
>
> Text of the callout.
{: .block-tip }
```

## Figures

Put images in `assets/img/blog/<post-name>/`. SVG or high-resolution PNG keeps diagrams crisp.

{% raw %}
```liquid
{% include figure.liquid path="assets/img/blog/rl_math/loop.png" class="img-fluid rounded z-depth-1" zoomable=true caption="Figure 1. The RL training loop." %}
```
{% endraw %}

Wrap a figure in `<div class="l-page">` to make it wider than the text column, or `<div class="l-body-outset">` for slightly wider.

## Code

Fenced code blocks get syntax highlighting:

```python
def reinforce_loss(logprobs, rewards):
    return -(logprobs * rewards).sum()
```

## Pitfalls

- **Don't use `#` headings.** The post title is already the top-level heading, so `#` sections come out as big as the title. Start at `##`.
- **`\emph{}` is not a MathJax command.** Inside math it renders as red error text. Italicize words with `*word*`, outside math.
- **Never put a literal `|` in math.** Any `|` in a paragraph turns the whole paragraph into a table, garbling it. Use `\mid` for conditionals, `\lvert x \rvert` for absolute values, and `\lVert x \rVert` for norms.
- {% raw %}**Double braces (`{{`) or `{%` anywhere in the post**, including math and inline code, are read by Liquid and break the build. Add a space (`{ {`), or wrap the passage in a Liquid `raw` ... `endraw` block.{% endraw %}
- **Display math needs blank lines** above and below the `$$` block, or it renders inline.
- **`align` numbers every line.** Use `align*` for an unnumbered derivation, or end a line with `\nonumber`.
- **The distill TOC is hand-written** in the front matter. Each `name` must match its `##` heading exactly.
