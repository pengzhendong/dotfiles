# README prompt for AI agents

Use this prompt after copying [README.md](README.md) or
[README.macos-app.md](README.macos-app.md) into a project. Replace
`<template>` with the file you copied.

```text
Write or update README.md for this repository using <template> as the structure.
Use the tone and formatting of well-documented repositories such as
pengzhendong/codex-shuttle, pengzhendong/task-beacon, and
pengzhendong/freefall, but do not copy claims or branding.

Inspect the repository before writing:
- README.md (if one exists), LICENSE, CITATION.cff, and docs/
- pyproject.toml, package.json, Cargo.toml, or the equivalent manifest
- CLI entry points and their --help output
- test, build, and CI configuration

Rules:
1. Keep every section from the template that applies. Remove optional sections
   that do not apply rather than leaving empty headings.
2. Only document behavior that is implemented in this repository. Do not turn
   planned features, TODOs, or pull requests into current capabilities.
3. Every command, package name, entry point, version requirement, and path must
   come from the repository. Run safe verification commands such as --help,
   --version, and the test command when available.
4. Never invent benchmarks, test results, download counts, stars, badges, or
   screenshots. Use HTML comments for an optional badge or image until a real
   asset exists.
5. Keep the primary README focused on the first successful run. Move long API
   references, algorithms, and benchmark tables into docs/ and link to them.
6. Keep the primary README under roughly 200 lines. Prefer concrete examples
   with expected output over marketing language.
7. State platform requirements, permission prompts, security boundaries, and
   known limitations explicitly.
8. Use English as the primary README. If a Chinese version is useful, create
   README.zh-CN.md with matching commands and sections, and link the two files.
9. Do not add a Roadmap unless it exists as a tracked plan in the repository.
10. If a fact cannot be verified, omit the claim or leave a clearly marked
    placeholder for the owner to fill in.

Before finishing:
- Check every relative link and image path exists.
- Re-run the install and quick-start commands that are safe to run.
- Summarize any unverified placeholders left for the owner.
```
