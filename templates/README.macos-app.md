<div align="center">

# {{App Name}}

**{{One sentence describing the main workflow and the value it provides.}}**

{{Platform and form factor, for example: macOS menu bar app · CLI · MCP}}

[English](README.md) · [简体中文](README.zh-CN.md) · [Releases](https://github.com/USER/REPO/releases)

<!-- Optional: include only real badges. -->
<!-- [![CI](https://github.com/USER/REPO/actions/workflows/ci.yml/badge.svg)](https://github.com/USER/REPO/actions/workflows/ci.yml) -->
<!-- [![Release](https://img.shields.io/github/v/release/USER/REPO)](https://github.com/USER/REPO/releases) -->

</div>

{{One short paragraph: what the app is, what it manages, and where its data lives.}}

![Screenshot](docs/screenshot.png)

## Why {{App Name}}?

- **{{Benefit}}** — {{what makes it different or better for this workflow}}
- **{{Benefit}}** — {{a second concrete capability}}
- **{{Constraint or safety property}}** — {{how it respects data, permissions, or boundaries}}

## Requirements

| Component | Requirement |
| --- | --- |
| macOS | {{minimum version and architectures}} |
| Runtime | {{language/runtime version}} |
| External service | {{account, server, or network requirement, if any}} |

## Install

### From a release

{{Download link or Homebrew command}}

### From source

```bash
git clone https://github.com/USER/REPO.git
cd REPO
{{build command}}
```

## Quick start

1. {{First setup step}}
2. {{Launch or enable the app; mention the permission macOS asks for}}
3. {{Run the smallest example or perform the first action}}

```bash
{{CLI command, if there is one}}
```

Expected result: {{what the user should see.}}

## Usage

### {{Main workflow}}

{{Steps or examples for the main workflow. Include screenshots only when they help.}}

### CLI and MCP

{{Document only interfaces that actually exist. Link to a dedicated doc if the command surface is large.}}

## Permissions and privacy

- **Required permissions:** {{which permissions are requested, when, and why}}
- **Data location:** {{where local data is stored}}
- **Network access:** {{what is sent where, if anything; otherwise say that it is local-only}}
- **Third-party credentials:** {{where they live, such as the Keychain, and how they are removed}}

## How it works

{{Short architecture overview. Link to docs/architecture.md for deeper details.}}

## Limitations

- {{Known limitation or platform caveat}}
- {{Distribution, signing, or compatibility note, if relevant}}

## Development

```bash
{{build, test, lint, and package commands}}
```

## License

{{License name}}. See [LICENSE](LICENSE).
