---
type: concept
title: "Cognitive Offloading"
address: c-000022
created: 2026-12-04
updated: 2026-12-04
tags:
  - ai-in-education
  - learning-science
  - concept
status: developing
related:
  - "[[Andrew Ng CS329Z Fireside Chat (Thai summary)]]"
  - "[[Andrew Ng]]"
  - "[[Verifiable vs Judgment Tasks]]"
  - "[[Compounding Knowledge]]"
sources:
  - "[[.raw/articles/andrew-ng-cs329z-fireside-chat-thai-summary-2026-12-04.md]]"
complexity: basic
domain: ai-in-education
aliases:
  - "AI as a crutch"
---

# Cognitive Offloading

Handing the effortful part of a task to an external tool. With AI chatbots, the learner gets the answer without doing the problem-solving that produces understanding and retention. Performance with the tool goes up. Performance without it goes down.

## Primary Evidence (verified 2026-12-04 via PubMed)

Bastani H, Bastani O, Sungu A, Ge H, Kabakcı Ö, Mariman R. Generative AI without guardrails can harm learning: Evidence from high school mathematics. *Proc Natl Acad Sci U S A*. 2025;122(26):e2422633122. PMID 40560616. https://doi.org/10.1073/pnas.2422633122

From the abstract:

| Arm | Practice (with AI) | Exam (AI removed) |
|---|---|---|
| GPT Base (standard ChatGPT-style interface) | +48% grades | -17% grades vs never-access controls |
| GPT Tutor (prompts designed to safeguard learning) | +127% grades | Negative effect "largely mitigated" |

- Design: field experiment, nearly 1,000 high school maths students.
- Authors' interpretation: without guardrails, students use GPT-4 as a "crutch".

> [!key-insight] What the Thai summary leaves out
> The 17% drop applies to the unguarded arm only. The same study shows a tutor-style design (hints, no direct answers) largely removes the harm. The finding is about interface design, not about AI in learning as such. This supports Ng's point that tutoring needs a purpose-built system.

## Implications

- Split modes: use AI freely when the goal is output. When the goal is skill, attempt first and use AI to critique.
- Teaching: an AI tool for learners should withhold answers and prompt reasoning. Unguarded chatbot access during practice inflates formative scores and misleads both learner and teacher.
- The effect is reported in adolescents doing maths. Extension to adult professionals is Ng's opinion in [[Andrew Ng CS329Z Fireside Chat (Thai summary)]], not a result of this study.

## Relation to This Wiki

A wiki maintained by an LLM is itself offloading. [[Compounding Knowledge]] holds for the artifact. It does not guarantee the owner retains the material. Reading and querying the wiki actively is the owner's part.
