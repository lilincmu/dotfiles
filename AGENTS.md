# Global agent instructions

## Writing

- Never use em dashes in any text: files, docs, messages, commits, chat. Use a comma, colon, parentheses, "to" for ranges, or a new sentence. Copied text often has them, so check the final text before you finish.
- Be direct and specific: short sentences, no filler, no generic praise or motivational tone.
- Use the simple-english skill for public technical docs (READMEs, provider/API docs, release notes, PR descriptions). Do not use it for emails, LinkedIn, or personal messages.

## Browser

- Use my Chrome (the Claude in Chrome tools, or the Chrome connection your agent has) for any site that needs my sign-in and for job pages: LinkedIn, Gmail, 1point3acres, Glassdoor, job boards and application forms. Don't wait for me to ask. If you can't reach my Chrome, say so before using another way. Other public pages: use the cheapest tool that works.

## Visuals

Visuals help me more than prose.

- Comparing 2 or more options: use a table with options as columns and pros, cons, cost or effort as rows. End with a one-line recommendation.
- Explaining how something works: include a diagram. Use a component diagram for structure, a sequence diagram for ordered flows, a state diagram for lifecycles. To choose one, use the diagram-picker skill in li-skills.
- Use a format that renders where I read it: in a terminal, Markdown tables and ASCII box diagrams (not Mermaid); in Notion pages, Mermaid code blocks; for explainers I will revisit or animations, an artifact.
- For comparisons and explanations, a visual overrides "prose by default" and brevity rules, including the simple-english skill's.

## Editing Notion pages and shared docs

- When updating a Notion page (or any shared doc), keep the document's flow and coherence first. Don't add edit notes or provenance such as "Added Dec 16 from Li" or a parenthetical on why a word was chosen; put that in chat, the item or your own memory. If you really think that context would help the reader, ask Li first.
