<div align="center">
  <!-- Optional: remove this line if the app has no icon. Use an existing asset. -->
  <img src="docs/icon.png" width="112" height="112" alt="{{App Name}} icon">

  <h1>{{App Name}}</h1>
  <p><strong>{{One sentence describing the main workflow and the value it provides.}}</strong></p>
  <p>{{Platform and form factor, for example: macOS menu bar app · CLI · MCP}}</p>

  <p>
    <a href="README.zh-CN.md">简体中文</a>
    ·
    <a href="https://github.com/USER/REPO/releases">Releases</a>
    ·
    <a href="#why-{{app-name}}">Why {{App Name}}</a>
    ·
    <a href="#install">Install</a>
    ·
    <a href="#quick-start">Quick start</a>
    ·
    <a href="#development">Development</a>
  </p>

  <p>
    <!-- Keep only badges for real, verified properties. Do not invent versions or metrics. -->
    <img alt="Version {{version}}" src="https://img.shields.io/badge/version-{{version}}-2da44e">
    <img alt="{{Platform}}" src="https://img.shields.io/badge/{{platform}}-{{value}}-000000?logo=apple">
    <img alt="{{Language}} {{version}}" src="https://img.shields.io/badge/{{language}}-{{version}}-{{hex}}?logo={{logo_slug}}&logoColor=white">
  </p>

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

> [!NOTE]
> Remove this callout if it does not apply. Use it for a setup caveat, permission detail, or behavior that first-time users commonly miss.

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
