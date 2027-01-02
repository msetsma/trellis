# How Sergii Makarevych gets better answers by asking many times

**Status: first pass.** This covers one article, its four figures, and parts of
the code behind it.

Source: [Random Forest of LLMs](https://x.com/sermakarevich/status/2138150575057564015),
December 30, 2026. The article is split into levels, so the citations name the level.

## The main idea

> One LLM answer to an open question is a sample, not the answer.[^grasp]

Ask a model to list the problems in a codebase, then ask again in a new session.
Many points from the first list will be missing from the second, and nothing
tells you what was missed.

The fix is to ask many times, count how often each point comes back, and check
the rare ones. The name comes from random forests in machine learning, where many
decision trees vote.[^breiman] Here, each answer is a tree.

## How it works

This example uses the default settings in the code: 12 answers from two models.[^settings]

**Key:** purple with rounded corners is AI, blue is code, yellow is a person.

```mermaid
%%{init: {"flowchart": {"wrappingWidth": 420, "rankSpacing": 36, "nodeSpacing": 36}}}%%
flowchart TD
    Task(["<b>One open question</b>"]) --> Reword("<b>Reword it</b><br/>3 wordings, 1 is the original")
    Reword --> A("<b>1. Ask model A</b><br/>3 wordings × 2 repeats = 6 answers")
    Reword --> B("<b>1. Ask model B</b><br/>3 wordings × 2 repeats = 6 answers")
    A --> Rate("<b>2. Rate</b><br/>Each answer rates its own points")
    B --> Rate
    Rate --> Group("<b>3. Merge</b><br/>Group points that match")
    Group --> Valid["<b>Check the groups</b><br/>Each point in exactly one group?<br/>If not: one retry, then repair"]
    Valid --> Count["<b>Count</b><br/>Answers, models, and wordings per point"]
    Count --> Rare{"<b>Rare?</b><br/>34% of answers or fewer,<br/>one model, or one wording"}
    Rare -->|Yes| Vote("<b>4. Vote</b><br/>One checker per model<br/>reads the source")
    Rare -->|No| Report["<b>Report</b><br/>Count and rating per point"]
    Vote -->|Over half keep| Report
    Vote -->|No majority| Disputed["<b>Disputed</b>"]
    Vote -->|Over half drop| Dropped["<b>Dropped</b><br/>Wrong, off topic,<br/>duplicate, or weak"]
    Report --> Human(["<b>5. Decide</b>"])
    Disputed --> Human

    classDef ai fill:#ddd6fe,stroke:#7c3aed,stroke-width:2px,color:#1f1147
    classDef code fill:#bfdbfe,stroke:#2563eb,stroke-width:2px,color:#0b2559
    classDef person fill:#fde68a,stroke:#d97706,stroke-width:2px,color:#451a03
    classDef good fill:#bbf7d0,stroke:#16a34a,stroke-width:2px,color:#052e16
    classDef bad fill:#fecaca,stroke:#dc2626,stroke-width:2px,color:#450a0a
    class Reword,A,B,Rate,Group,Vote ai
    class Valid,Count,Rare code
    class Task,Disputed,Human person
    class Report good
    class Dropped bad
```

1. **Ask.** Use several models, a few light rewrites of the prompt, and repeats
   of each. No answer sees another, so the votes stay independent.[^l2]
2. **Rate.** Each answer marks its own points critical, important, or minor.[^l4]
3. **Merge and count.** An LLM groups matching points. Code then checks that
   every point is in exactly one group, and fixes the groups if the LLM can't.[^merge]
4. **Check the rare points.** A point is rare if 34% or fewer of the answers have
   it, or if only one model or one wording found it.[^count] One checker per
   model votes to keep or drop it. Split votes go to a person.[^l2]
5. **Decide.** A person reads the counts and picks.[^l5]

## What the author found

The numbers come from eight runs in December 2026, with 12 to 18 answers each.[^l1]

| Question | Result |
| --- | --- |
| How much of a list is lost when you ask again? | 37–53% on a codebase or document set. About 4% when the prompt fixes the list of items.[^l1] |
| How much does one answer cover? | 28–54% of the final list on open questions[^l3] |
| How many answers reach 80% of the list? | 5 to 8[^l3] |
| What adds more new points? | Another model family (6–18 percentage points more than a repeat). Rewording adds 1–5.[^l3] |
| Are rare points wrong? | Usually not, according to the checkers. They kept 68% of 360 and dropped 17%. The rest were split votes.[^l3] |

## When to use it

| Task | Answers to collect[^l6] |
| --- | --- |
| Fill in a fixed list | 3–4 |
| Write rules or checklists | 12–18, from at least three model families |
| Audit a codebase or large document set | 16–20, from several model families |

It's made for tasks that produce a list. The author says it's the wrong tool for
writing code, long prose, or math with one answer.[^l6]

The counts and ratings together tell you what to read first:[^l4]

| | Critical | Minor |
| --- | --- | --- |
| **Common** | Act on these first. | Keep if it's cheap to do. |
| **Rare** | Check by hand. It's either a catch the others missed or a false alarm. | Lowest priority. |

## Read the numbers with care

**Limits the author gives:**

- The LLM can group points badly, which makes the loss look bigger than it is.[^l6]
- Coverage is measured against the forest's own list. If every model misses
  something, the method can't show it.[^l6]
- Agreement isn't truth. Models share training data and can be wrong together.[^l6]

**Limits that are easy to miss:**

- **The Opus result is thin.** The headline says Opus lost 39% of its points. The
  figure's small print says that came from one run, with two or three repeats per
  model.[^fig1]
- **Stronger models did help on some tasks.** When writing rules from their own
  knowledge, they lost 12–19%. Cheaper models lost 37–47%.[^l1]
- **The checkers are models too.** Their prompt says that being rare isn't
  evidence against a point.[^check] So "68% kept" means models agreed with it,
  not that a person confirmed it.
- **There's no price.** The article says mixing in cheaper models saves money,
  but it gives no dollar or token totals.[^l6]

## What other research says

These are the article's own references, compared with each paper's abstract.

- **Small prompt changes matter.** Formatting alone moved one model's accuracy by
  up to 76 points.[^sclar]
- **More samples help.** Sampling and voting improved results as more agents were
  added.[^li] An earlier method that picks the most common answer gained 17.9% on
  a math benchmark.[^wang]
- **Groups of models can match groups of people.** On 31 yes-or-no forecasts, 12
  models together weren't statistically different from 925 people.[^schoenegger]

Most of this work scores questions with a known answer. It supports asking more
than once, but it doesn't test this method on open-ended lists.

## Where this meets Trellis

- **Agrees with [P05](../principles/05-rules-must-be-runnable.md).** The LLM
  groups the points, but code checks the groups and does the counting.
- **Overlaps with [poteto](poteto-shift-left.md).** Both keep models from seeing
  each other's work, and both use more than one model.
- **Speaks to an open [thought](../THOUGHTS.md) about code comments.** In one run,
  16 of 18 answers recommended adding comments. They were overruled to keep the
  code self-documenting.[^l5] Models can agree on something you don't want.

## To dig into

- Would three or four answers from two models catch enough for everyday reviews?
- How many of the kept rare points would a person agree with?
- What does a run of 16 answers cost in tokens and time?
- Could a forest find gaps in the Trellis principles?

[^grasp]: [Article](https://x.com/sermakarevich/status/2138150575057564015), "Quick grasp".
[^l1]: [Article](https://x.com/sermakarevich/status/2138150575057564015), Level 1.
[^l2]: [Article](https://x.com/sermakarevich/status/2138150575057564015), Level 2.
[^l3]: [Article](https://x.com/sermakarevich/status/2138150575057564015), Level 3.
[^l4]: [Article](https://x.com/sermakarevich/status/2138150575057564015), Level 4.
[^l5]: [Article](https://x.com/sermakarevich/status/2138150575057564015), Level 5.
[^l6]: [Article](https://x.com/sermakarevich/status/2138150575057564015), Level 6.
[^fig1]: [Figure in Level 1](https://pbs.twimg.com/media/Haw31pFaYAAXDO4.jpg), source note at the bottom.
[^merge]: Article, Level 2, and the code in [`merge.py`](https://github.com/sermakarevich/agentic_factory/blob/0fde67b3bfdc774088977426b602ae6bcf85a26d/app/random_forest/src/random_forest/merge.py).
[^count]: Article, Level 2, and the code in [`count.py`](https://github.com/sermakarevich/agentic_factory/blob/0fde67b3bfdc774088977426b602ae6bcf85a26d/app/random_forest/src/random_forest/count.py).
[^settings]: [`settings.toml`](https://github.com/sermakarevich/agentic_factory/blob/0fde67b3bfdc774088977426b602ae6bcf85a26d/app/random_forest/src/random_forest/settings/settings.toml).
[^check]: The checker prompt, [`check.md`](https://github.com/sermakarevich/agentic_factory/blob/0fde67b3bfdc774088977426b602ae6bcf85a26d/app/random_forest/src/random_forest/prompts/check.md).
[^breiman]: Breiman (2001), [Random Forests](https://doi.org/10.1023/A:1010933404324). Cited in the article, not checked here.
[^sclar]: Sclar et al. (2023), [Quantifying Language Models' Sensitivity to Spurious Features in Prompt Design](https://arxiv.org/abs/2310.11324).
[^li]: Li et al. (2024), [More Agents Is All You Need](https://arxiv.org/abs/2402.05120).
[^wang]: Wang et al. (2022), [Self-Consistency Improves Chain of Thought Reasoning in Language Models](https://arxiv.org/abs/2203.11171).
[^schoenegger]: Schoenegger et al. (2024), [Wisdom of the Silicon Crowd](https://arxiv.org/abs/2402.19379).
