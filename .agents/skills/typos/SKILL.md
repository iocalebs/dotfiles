---
name: typos
description: Check prose, documentation, UI copy, comments, and string literals for likely typos while preserving intentional wording and code semantics.
---

# Typos

Use this skill when the user asks to find or fix typos, spelling mistakes, misspellings, duplicated words, obvious punctuation slips, or similar copy errors. Keep the scope to text correctness unless the user also asks for broader editing.

## Workflow

- Rely primarily on contextual model review. Read enough surrounding text to understand the intended meaning before deciding that something is a typo.
- Identify the text surface before editing: prose files, docs, localized strings, UI copy, comments, tests, or code literals. Avoid changing identifiers, public API names, snapshots, serialized data, or generated files unless the typo is clearly user-facing or the user asked for it.
- Treat findings as likely typos only when the correction is clear from context. Leave dialect choices, names, product terms, abbreviations, deliberate casing, technical terms, and quoted text alone unless there is strong evidence they are accidental.
- Use installed spellcheckers or project-local typo tools only as optional signals when they are already configured or specifically useful for a large surface area. Do not treat tool output as authoritative, and do not introduce a new spellchecker dependency just to use this skill.
- Preserve tone, formatting, Markdown structure, line wrapping style, and surrounding code behavior. For string literals, check tests or snapshots when edits may affect expected output.
- For a review-only request, report findings with file and line references and do not modify files. For a fix request, make narrow edits and summarize what changed.
- If a word or phrase is questionable but not clearly wrong, mention it separately instead of silently rewriting it.
