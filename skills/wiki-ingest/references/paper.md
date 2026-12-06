# Paper Ingest Reference

Loaded by `wiki-ingest` when the source is a research paper (`source_type: paper`). Four guards, then the page layout.

Adapted from the design of [research-lets-go](https://github.com/Xinhui-Luo/research-lets-go) (MIT). Ideas only; no code was copied. See `ATTRIBUTION.md`.

---

## 1. Research memory (vault → reading)

Before reading the paper, read `wiki/meta/research-memory.md` if it exists. It holds the owner's active research lines, constraints, and background. Use it to set the reading tier:

| Tier | When | Output |
|------|------|--------|
| A | Directly bears on an active research line | Full paper page: claim audit, limitations, links to every related source page |
| B | Adjacent: same field, different question | Paper page with summary, top 3 claims audited, links |
| C | Background only | Summary and key claims; no audit |

Record the tier in frontmatter as `reading_tier`. If the file does not exist, default to tier B and do not create it unprompted.

Never edit `wiki/meta/research-memory.md` during ingest. It changes only when the user asks.

## 2. Identity guard

A paper's identity is its persistent identifier, not its title or filename.

1. Extract `doi`, `pmid`, `arxiv_id` from the source. Record whichever exist. Never invent or guess one; leave the field empty if the source does not show it.
2. Before creating the page, search existing source pages for the same identifier:
   ```bash
   rg -l -i 'doi: "?10\.xxxx/yyyy' wiki/sources/
   ```
3. Same identifier found: this is a re-ingest. Update that page (see section 4). Do not create a second page.
4. No match but the filename `wiki/sources/<year>-<first-author>-<short-title>.md` is taken by a different paper: append the identifier to the new filename (`-pmid-12345678`, `-doi-<last-segment>`, `-arxiv-2401.01234`). Never overwrite the existing page.

## 3. Input scope

Set `input_scope` to what was actually read:

- `full-text`: methods and results sections were read.
- `abstract-only`: only the abstract or a summary was available.
- `partial`: some sections missing (say which in the page body).

When `input_scope` is not `full-text`:

- List the authors' claims as claims. Do not grade them.
- Write no limitations or appraisal section. Write a "To verify from full text" checklist instead.
- Set `confidence: low`.
- Open the page with `> [!gap] Abstract only` stating what was not read.

## 4. Protected user notes

Every paper page ends with this block, exactly:

```markdown
## My Notes

<!-- USER-NOTES-START -->

<!-- USER-NOTES-END -->
```

Rules:

- Text between the markers belongs to the user. Never write, edit, reorder, or delete it.
- On re-ingest or any rewrite, read the existing page first, copy the block byte for byte, and put it back at the end of the new content.
- Check after writing: `./scripts/user-notes.sh verify <old-copy> <page>` exits 0 when the block is unchanged.
- If an existing page has no markers, add an empty block at the end. Do not move existing text into it.

The same block may be added to any other page type when the user asks; the rules are identical.

---

## Page layout

File: `wiki/sources/<year>-<first-author>-<short-title>.md`. Template: `_templates/paper.md`.

### Claim audit

One row per claim the authors make. Trace each to the design that could support it and to the exact place the evidence sits.

| # | Authors' claim | Design and analysis behind it | Evidence (table / figure / page) | Verdict |
|---|----------------|-------------------------------|----------------------------------|---------|

Verdict values: `supported`, `partly supported`, `not supported`, `not verifiable from this source`.

- Quote numbers exactly as printed, with their location. No rounding, no recomputation unless the calculation is shown on the page.
- A claim with no table, figure, or page behind it gets `not verifiable from this source`, not a guess.
- Where an effect could come from something other than the stated mechanism (confounding, co-intervention, selection, unadjusted comparison), say so in the verdict cell.

### Position in the vault

How the paper relates to pages already here: agrees with, contradicts, extends. Link each. Use `> [!contradiction]` per the Contradictions section of the skill.
