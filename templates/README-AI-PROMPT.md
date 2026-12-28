# README prompt for AI agents

Use this prompt after copying [README.md](README.md) or
[README.macos-app.md](README.macos-app.md) into a project. Replace
`<template>` with the file you copied. The templates use a showcase-style
centered hero (icon, project name, tagline, navigation, and shields.io badges),
similar to pengzhendong/r2dav.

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
2. Keep the centered HTML hero from the template: optional icon, `<h1>`, bold
   one-sentence pitch, a short attribute line separated by `·`, anchor links to
   real sections, and shields.io badges. Use an existing logo or icon file; if
   the repository has none, remove the image line rather than linking to a
   missing asset. Verify every badge describes a real, verified property such
   as version, license, language/runtime, platform, or a central protocol. A
   badge is not a substitute for documenting a feature.
3. Use GitHub alerts sparingly and only for real caveats: `> [!IMPORTANT]` near
   the introduction for early-release, security, or backup warnings; `> [!NOTE]`
   next to the relevant step for behavior users commonly miss; `> [!WARNING]`
   for destructive or unrecoverable actions; optionally `> [!TIP]` or
   `> [!CAUTION]`. Do not turn ordinary feature bullets into alerts, and remove
   any alert from the template that has no real content.
4. Only document behavior that is implemented in this repository. Do not turn
   planned features, TODOs, or pull requests into current capabilities.
5. Every command, package name, entry point, version requirement, and path must
   come from the repository. Run safe verification commands such as --help,
   --version, and the test command when available.
6. Never invent benchmarks, test results, download counts, stars, badges, or
   screenshots. Use HTML comments for an optional badge or image until a real
   asset exists.
7. Keep the primary README focused on the first successful run. Move long API
   references, algorithms, and benchmark tables into docs/ and link to them.
8. Keep the primary README under roughly 200 lines. Prefer concrete examples
   with expected output over marketing language.
9. State platform requirements, permission prompts, security boundaries, and
   known limitations explicitly.
10. Use English as the primary README. If a Chinese version is useful, create
   README.zh-CN.md with matching commands and sections, and link the two files.
   The Chinese version should use the same centered hero as the English one.
11. Do not add a Roadmap unless it exists as a tracked plan in the repository.
12. If a fact cannot be verified, omit the claim or leave a clearly marked
    placeholder for the owner to fill in.

Before finishing:
- Check every relative link and image path exists.
- Re-run the install and quick-start commands that are safe to run.
- Summarize any unverified placeholders left for the owner.
```
