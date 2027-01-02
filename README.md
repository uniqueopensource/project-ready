<div align="center">

<h1>Project Ready</h1>

**Check whether a project is ready to run.**

Find missing packages, the wrong Node.js version and missing environment variables.

[Website](https://uniqueoss.com) · [Releases](https://github.com/uniqueopensource/project-ready/releases) · [Issues](https://github.com/uniqueopensource/project-ready/issues)

[![npm version](https://img.shields.io/npm/v/@unique50101/project-ready?logo=npm&logoColor=white&label=npm&color=CB3837)](https://www.npmjs.com/package/@unique50101/project-ready)
[![Docker pulls](https://img.shields.io/docker/pulls/uniqueoss/project-ready?logo=docker&logoColor=white&label=docker%20pulls&color=2496ED)](https://hub.docker.com/r/uniqueoss/project-ready)
[![GitHub stars](https://img.shields.io/github/stars/uniqueopensource/project-ready?logo=github&label=stars&color=F5B301)](https://github.com/uniqueopensource/project-ready/stargazers)
[![License](https://img.shields.io/badge/license-MIT-2EA44F)](LICENSE)

</div>

**npx (Node.js)**

```sh
npx @unique50101/project-ready
```

**Windows (PowerShell)**

```powershell
irm https://raw.githubusercontent.com/uniqueopensource/project-ready/main/install.ps1 | iex
```

**Windows (Command Prompt)**

```bat
powershell -ExecutionPolicy ByPass -c "irm https://raw.githubusercontent.com/uniqueopensource/project-ready/main/install.ps1 | iex"
```

**macOS and Linux (Terminal)**

```sh
curl -fsSL https://raw.githubusercontent.com/uniqueopensource/project-ready/main/install.sh | sh
```

Works on a computer without Node.js or Python. Everything it needs comes along. Run it again any time to update.

Then run it. If the command is not found, open a new terminal window first.

```sh
project-ready
```

Check a repository for missing packages, incompatible Node.js versions and missing environment variables. The CLI groups results by project folder and shows what to fix in a terminal table.

## Quick start

With Node.js 22 or newer, open a terminal in the repository you want to inspect and run:

```sh
npx @unique50101/project-ready@beta
```

[View the beta on npm](https://www.npmjs.com/package/@unique50101/project-ready)

## Run with Docker

No Node.js or Python needed. From the repository you want to inspect:

```sh
docker run --rm -v "${PWD}:/work" uniqueoss/project-ready
```

The command is the same in Bash, zsh and PowerShell.

## See a setup problem get fixed

![A missing API_URL is flagged on the first scan and passes after it is added to .env](https://raw.githubusercontent.com/uniqueopensource/project-ready/main/docs/setup-demo.gif)

Tried it on your own repository? [Report a missed check or false alarm](https://github.com/uniqueopensource/project-ready/issues/new?template=scan-feedback.yml).

## Example scan

![Project Ready terminal output grouped by android/app and functions, with missing Gradle, Firebase packages and environment keys](https://raw.githubusercontent.com/uniqueopensource/project-ready/main/docs/example-scan.png)

In this scan, the functions folder declares Firebase packages that the scanner could not find locally. Its environment template also lists keys that are missing from the checked environment. The last column suggests a next step for each row.

## Use in GitHub Actions

On Linux runners, add this workflow to `.github/workflows/project-ready.yml`. The job summary shows changed `package.json` dependency and engine requirements side by side (for example, React `^18` to `^19` or Node.js `>=20` to `>=22`). It also lists newly added `.env.example` keys. Values are never printed. The check reads both versions from Git history and does not need application dependencies or secrets.

```yaml
name: Project setup changes
on: pull_request
permissions:
  contents: read
jobs:
  setup-changes:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
          persist-credentials: false
      - uses: uniqueopensource/project-ready@main
```

Open the workflow run's **Summary** to see the result.

## Command options

```sh
npx @unique50101/project-ready@beta ./my-project
npx @unique50101/project-ready@beta --json
npx @unique50101/project-ready@beta --strict
```

Python, Rust and .NET manifest readers also require Python 3.11 or newer on PATH.

## What this beta can verify

| Ecosystem | What is inspected | Limit |
| --- | --- | --- |
| JavaScript, TypeScript (including React, Next, Vue, Angular) | package.json direct, development, optional and peer declarations; installed node_modules versions; semver ranges; Node engine; package manager on PATH | Scan from workspace root for hoisted packages. Yarn Plug'n'Play, aliases, Git and workspace ranges are unverified. Missing dev packages may be intentional in production installs. |
| Python | PEP 621, basic Poetry declarations and simple requirements.txt entries; installed dist-info in a local .venv, venv or active virtual environment | Checks presence, not Python version constraints. Complex directives, environment markers, optional groups and global installs require review. |
| PHP | Composer direct requirements and installed.json | Installed versions listed. Platform and virtual packages and constraints are unverified. |
| Go | Standard single-line and grouped require directives; go executable | Inventory only. No cache resolution or replace evaluation. |
| Rust | Cargo normal, dev, build, workspace and target declarations; cargo executable | Inventory only. |
| .NET | Explicit PackageReference declarations in .csproj | Inventory only. No MSBuild property evaluation. |
| Ruby, Dart, Maven, Gradle, Swift | Recognizes common manifest files and checks expected tool or wrapper presence | Does not enumerate packages in these ecosystems yet. |
| Environment | Names in .env.example compared with .env and exported variables | Presence only. Does not print values or evaluate dotenv syntax. |

## Interpreting results

**present** verified presence or compatible Node range. **missing** expected item not found. **mismatch** an installed Node version or package violates a supported range. **declared** inventory only. **found-unverified** found installation evidence without a verified version match. **unknown** needs manual review. **error** unreadable input or unavailable reader.

Normal exit 0 means the scan finished. With --strict, confirmed missing items or version mismatches return 1. Unreadable projects, missing readers or no recognized project return 2. Unverified rows do not fail strict mode. Results cover declared direct dependencies, not unused imports, transitive requirements, security advisories or every custom build system. Hidden directories, common build/dependency trees and symlinked directories are excluded during discovery.

## Extending coverage

Add static manifest readers in bin/ready.cjs (or bin/manifests.py for Python standard library formats). Emit the project, type, name, requested range, evidence status and detail for each item. Distinguish declaration, installation and version compatibility. For a new ecosystem, cover fresh checkout, complete install, intentional optional omission, malformed manifest and workspace layouts before advertising installed-package checks.

Bundled semver is distributed under its included license in vendor/semver.

## Related tools

On Windows, if VS Code and PowerShell see different versions of Node or npm, [Windows Setup Doctor](https://github.com/uniqueopensource/windowssetupdoctor) helps you find the tool paths before you change your setup.

<!-- CONTRIBUTORS:START -->
<h2>Contributors <a href="https://github.com/uniqueopensource/project-ready/graphs/contributors"><img src="https://raw.githubusercontent.com/uniqueopensource/project-ready/main/.github/contributors/count.svg" alt="3" height="20" align="top"/></a></h2>
<p>
  <a href="https://github.com/KPhanindraReddy" title="KPhanindraReddy"><img src="https://raw.githubusercontent.com/uniqueopensource/project-ready/main/.github/contributors/kphanindrareddy.svg" width="40" height="40" alt="KPhanindraReddy"/></a>
  <a href="https://github.com/claude" title="claude"><img src="https://raw.githubusercontent.com/uniqueopensource/project-ready/main/.github/contributors/claude.svg" width="40" height="40" alt="claude"/></a>
  <a href="https://github.com/durgeshmatam" title="durgeshmatam"><img src="https://raw.githubusercontent.com/uniqueopensource/project-ready/main/.github/contributors/durgeshmatam.svg" width="40" height="40" alt="durgeshmatam"/></a>
</p>
<!-- CONTRIBUTORS:END -->
