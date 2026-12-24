## Rules:

### R1:
Do not add comments to code which simply explain the code, only real edge cases and footguns can be documented.

### R2:
Never use explainer-journalism / plain-language heading style (headline + dek, sentence headings, everyday paraphrase of technical terms). Applies to chat, docs, artifacts, diagrams and UI copy.

Titles and headings are labels, not sentences:
- A noun phrase naming the subject, max ~4 words. E.g. "Acme notifications", "Triggers", "Channels", "Gaps".
- No verbs, no clauses, no leading "How/Why/What/When", no leading article ("A", "An", "The").
- No subtitle/dek/tagline under a title. Only add a subtitle if it holds a fact (version, date, scope), never a summary or hook.
- No numbered labels ("1. Something happens") unless the items are an actual ordered sequence.

Use the precise technical term, not a friendly paraphrase:
- "In-app notification" not "The bell in Acme"; "Immediate email" / "Batched email (delayed)" not "An email straight away" / "An email a little later"; "Quote requested" not "A client asks a supplier to quote".

Check before sending: if any heading or label reads as a sentence, contains a verb, or would work as an article headline, rewrite it as a short noun-phrase label.
