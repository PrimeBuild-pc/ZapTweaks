<div align="center">
  <img src="windows/runner/resources/app_icon.ico" alt="ZapTweaks" width="160">
  <p><strong>Advanced Windows 11 optimization and diagnostics companion.</strong></p>
  <p>
    <a href="https://github.com/PrimeBuild-pc/ZapTweaks/releases/latest"><img src="docs/download.svg" alt="Download ZapTweaks for Windows (latest release)" width="300" height="60"></a><br>
    <sub><a href="https://github.com/PrimeBuild-pc/ZapTweaks/releases/latest">Portable ZIP, release notes and SHA-256 checksums</a></sub>
  </p>
  <p>
    <a href="https://github.com/PrimeBuild-pc/ZapTweaks/commits/main"><img alt="Last commit" src="https://img.shields.io/github/last-commit/PrimeBuild-pc/ZapTweaks?logo=git&amp;style=flat-square&amp;labelColor=1b0d12&amp;color=251533&amp;logoColor=f97316"></a>
    <a href="https://github.com/PrimeBuild-pc/ZapTweaks/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/PrimeBuild-pc/ZapTweaks?logo=github&amp;style=flat-square&amp;labelColor=1b0d12&amp;color=251533&amp;logoColor=f97316"></a>
    <a href="https://github.com/PrimeBuild-pc/ZapTweaks/issues"><img alt="Open issues" src="https://img.shields.io/github/issues/PrimeBuild-pc/ZapTweaks?logo=github&amp;style=flat-square&amp;labelColor=1b0d12&amp;color=251533&amp;logoColor=f97316"></a>
  </p>
  <p>
    <a href="https://github.com/PrimeBuild-pc/ZapTweaks/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/PrimeBuild-pc/ZapTweaks?logo=github&amp;label=release&amp;style=flat-square&amp;labelColor=1b0d12&amp;color=251533&amp;logoColor=f97316"></a>
    <a href="https://github.com/PrimeBuild-pc/ZapTweaks/releases"><img alt="Total downloads" src="https://img.shields.io/github/downloads/PrimeBuild-pc/ZapTweaks/total?logo=github&amp;label=downloads&amp;style=flat-square&amp;labelColor=1b0d12&amp;color=251533&amp;logoColor=f97316"></a>
    <a href="https://github.com/PrimeBuild-pc/ZapTweaks/actions/workflows/flutter-ci.yml"><img alt="Flutter CI" src="https://img.shields.io/github/actions/workflow/status/PrimeBuild-pc/ZapTweaks/flutter-ci.yml?branch=main&amp;logo=githubactions&amp;label=CI&amp;style=flat-square&amp;labelColor=1b0d12&amp;logoColor=f97316"></a>
    <a href="https://codecov.io/gh/PrimeBuild-pc/ZapTweaks"><img alt="Coverage" src="https://img.shields.io/codecov/c/github/PrimeBuild-pc/ZapTweaks?label=coverage&amp;style=flat-square&amp;labelColor=1b0d12"></a>
  </p>
  <p>
    <a href="#features"><img alt="Seven interface languages" src="https://img.shields.io/badge/UI%20languages-7-6f42c1?logo=googletranslate&amp;style=flat-square&amp;labelColor=1b0d12&amp;color=251533&amp;logoColor=f97316"></a>
    <img alt="Windows 11" src="https://img.shields.io/badge/Windows-11-0078D4?logo=windows&amp;style=flat-square&amp;labelColor=1b0d12&amp;color=251533&amp;logoColor=f97316">
    <a href="https://flutter.dev/"><img alt="Flutter" src="https://img.shields.io/badge/Flutter-Dart-02569B?logo=flutter&amp;style=flat-square&amp;labelColor=1b0d12&amp;color=251533&amp;logoColor=f97316"></a>
    <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-2ea44f?style=flat-square&labelColor=1b0d12&color=251533"></a>
  </p>
</div>

ZapTweaks is a Windows 11 companion for gaming, latency, hardware, networking, graphics, power, diagnostics and recovery workflows. Every change is previewed, journaled and, where Windows allows it, reversible.

It is not meant to replace baseline tools such as [CTT WinUtil](https://github.com/ChrisTitusTech/winutil) or [Winhance](https://github.com/memstechtips/Winhance). Use those for broad setup and debloating, then use ZapTweaks for the deeper work. Both can be launched or installed from within the app.

## Gallery

<p align="center">
  <img src="docs/screenshots/gallery.svg" alt="ZapTweaks screenshot gallery: Home, Guided Setup, Apps, Drivers, Gaming &amp; Performance, TCP Optimizer, Windows, Diagnostics &amp; Recovery, Expert and Settings" width="900">
</p>

<details>
<summary>Open the screenshots individually</summary>

| | | |
|---|---|---|
| [Home](docs/screenshots/home.png) | [Guided Setup](docs/screenshots/guided-setup.png) | [Apps](docs/screenshots/apps.png) |
| [Drivers](docs/screenshots/drivers.png) | [Gaming &amp; Performance](docs/screenshots/gaming.png) | [TCP Optimizer](docs/screenshots/tcp-optimizer.png) |
| [Windows](docs/screenshots/windows.png) | [Diagnostics &amp; Recovery](docs/screenshots/diagnostics.png) | [Expert](docs/screenshots/expert.png) |
| [Settings](docs/screenshots/settings.png) | | |

</details>

## Features

- **Fluent UI for Windows 11** with system, light and dark themes.
- **Live dashboard:** CPU, RAM, per-adapter GPU and VRAM readings, GPU selection, and explicit "unavailable" states instead of zeros.
- **Hardware-aware tweaks** for Intel, AMD and NVIDIA systems.
- **Safe by design:** apply/revert with state verification, an optional restore-point prompt before system changes, dry-run mode and a recovery journal that restores recorded originals rather than defaults.
- **Guided presets** with a per-PC preview (to do / already set / skipped, with the reason) and an undo.
- **Power plans:** 91 bundled plans, import/export, a hidden-settings explorer, activation and restore of the previous plan.
- **Apps and services:** app store, installed-app uninstall queue with leftover scan, optional features, startup apps, processes and a curated service safety list.
- **Drivers:** Driver Store inventory, signed-package install and export-then-remove for unbound packages.
- **Networking:** TCP templates, offloads, RSS and QoS policies with before/after diagnostics.
- **Diagnostics:** hardware monitor, DPC/ISR latency analysis, battery health, SRUM app history and repair tools (DISM, SFC).
- **Self-updating catalog and app:** the app catalog refreshes without a new release, and updates are verified before installation (see [Integrity](#catalog-and-update-integrity)).
- **Seven languages:** English, Italian, German, Spanish, French, Russian and Simplified Chinese.

## Sections

| Section | What it does |
|---|---|
| **Home** | Live metrics and detected hardware. |
| **Guided Setup** | Presets and a step-by-step setup flow. |
| **Apps** | App store, installed apps, optional features, startup apps, processes and services. |
| **Drivers** | Driver Store inventory and assisted vendor flows. |
| **Gaming & Performance** | Power Settings Explorer, MSI/interrupt affinity, TCP Optimizer and gaming tweaks. |
| **Windows** | Operating-system, privacy, telemetry and shell tweaks, plus manual controls. |
| **Diagnostics & Recovery** | Recovery journal, repairs, cleanups, hardware monitor, latency analyzer and app history. |
| **Expert** | Higher-impact operations and external tools, shown only after explicit manual consent. |
| **Settings** | Language, theme, start with Windows, Expert and dry-run modes, update checks. |

## Requirements

- Windows 11 22H2 or newer, x64
- Administrator privileges for operations that change system state

## Installation

Download the installer or the portable package from [GitHub Releases](https://github.com/PrimeBuild-pc/ZapTweaks/releases/latest), or install the latest release from an elevated PowerShell window:

```powershell
irm https://raw.githubusercontent.com/PrimeBuild-pc/ZapTweaks/main/scripts/installer-latest.ps1 | iex
```

## Safety

ZapTweaks exposes advanced settings that can affect stability, security, power use and network behavior. Read each description, create a restore point when asked, and do not apply changes you do not understand.

### How a tweak is applied and rolled back

Native operations record the original value in a local journal before writing, then read the setting back.

```mermaid
flowchart TD
    A["Select a tweak or preset"] --> B["Read current state"]
    B -->|"unsupported or unreadable"| S["Skipped"]
    B -->|"dry-run mode"| D["Nothing is changed"]
    B --> C["Backup: save the original value to the journal"]
    C --> E["Apply (administrator changes go through an elevated helper)"]
    E --> F{"Read back matches?"}
    F -->|yes| G["Done (some need a restart)"]
    F -->|no| H["Marked failed, later system changes are skipped"]
    H -->|"TCP setting plans"| R
    H -->|"other operations"| K["No automatic rollback"]
    G -->|"preset report: Undo"| R
    G -->|"Recovery journal: supported manual Windows settings"| R
    R{"Setting still as ZapTweaks wrote it?"}
    R -->|yes| V["Rollback: restore the original and verify"]
    R -->|no| X["Conflict: left untouched"]
```

Turning a switch off is a new change that writes the "off" value or removes the setting. It is not a restore from the journal. Operations without an exact rollback, such as removals and cleanups, cannot be undone this way.

- NIC and device power-saving toggles back up their state locally before changing it.
- Remote-script actions show a warning before they run.
- Destructive cleanups preview the exact files first and never empty the Recycle Bin or touch system minidumps.
- Services of installed antivirus, antispyware and firewall products are always kept.
- VBIOS and NVRAM tools are launcher-only: ZapTweaks does not bundle them, choose firmware images or run flash commands. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Catalog and update integrity

The app store, global search and guided setup share one app catalog, refreshed from this repository's `main` branch without a new release:

```mermaid
flowchart LR
    B["Catalog bundled or cached"] --> F["Fetch from main over HTTPS"]
    F --> V{"Valid metadata only and not older than the bundled one?"}
    V -->|yes| U["Cache and use it"]
    V -->|"no, or offline"| K["Keep the cached or bundled catalog"]
```

Validation checks the schema, sizes, HTTPS links and package identities, and rejects any other field, so a remote catalog cannot carry commands or scripts. The catalog is not signed or hash-checked.

The updater and the PowerShell installer verify the exact official release asset, its size and the SHA-256 digest published by GitHub's HTTPS release API before launching it. The desktop updater also restricts redirects to GitHub asset hosts and rechecks the file immediately before execution. This is integrity verification against GitHub metadata, not Authenticode code signing. Each release ships a `SHA256SUMS.txt` for manual verification.

## Build from source

```powershell
flutter pub get
flutter analyze
flutter test
flutter build windows --release
```

The Windows CMake build copies the `resources` directory next to the executable. Create the portable package with:

```powershell
./build_portable.ps1 -SkipFlutterBuild
```

Release notes live in [`docs/releases`](docs/releases).

## Built with

[Flutter](https://flutter.dev/) and [Dart](https://dart.dev/), [`fluent_ui`](https://pub.dev/packages/fluent_ui), [`flutter_acrylic`](https://pub.dev/packages/flutter_acrylic), [`bitsdojo_window`](https://pub.dev/packages/bitsdojo_window), [`system_theme`](https://pub.dev/packages/system_theme), [`shared_preferences`](https://pub.dev/packages/shared_preferences), [`http`](https://pub.dev/packages/http) and [`path`](https://pub.dev/packages/path). Version constraints are in [`pubspec.yaml`](pubspec.yaml).

## License

Licensed under the [MIT License](LICENSE). Third-party tools keep their respective licenses.

## Support the project

If ZapTweaks saves you time, you can support its development:

[![Ko-fi](https://img.shields.io/badge/Support-Ko--fi-FF5E5B?logo=ko-fi&style=flat-square&labelColor=1b0d12&color=251533&logoColor=f97316)](https://ko-fi.com/primebuild) [![PayPal](https://img.shields.io/badge/Support-PayPal-0070BA?logo=paypal&style=flat-square&labelColor=1b0d12&color=251533&logoColor=f97316)](https://paypal.me/PrimeBuildOfficial?country.x=IT&locale.x=it_IT)
