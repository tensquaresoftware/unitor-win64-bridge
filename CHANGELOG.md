# Changelog

All notable changes to this project will be documented in this file.

The format is based on Keep a Changelog.

## Unreleased

- Point Setup, release, and clone URLs at the renamed GitHub repository `tensquaresoftware/unitor-win64-bridge`. The LocalAppData identity folder stays `unitor-win64-driver` so existing unit ordinals are preserved. No version bump.
- Rename the public product to **Unitor Win64 Bridge** and the companion to **Unitor Win64 Companion**. Setup assets, manuals, and the CMake project now use `unitor-win64-bridge`. The LocalAppData identity folder stays `unitor-win64-driver` so existing unit ordinals are preserved. No version bump.
- Keep the Windows MIDI Services Bridge build working on Visual Studio 2026 by silencing MSVC STL1011 for the SDK experimental coroutine headers. No version bump.
- Require each chantier to land on a dedicated branch; keep `main` for green PR merges.
- Relicense the repository under the PolyForm Noncommercial License 1.0.0, with an additional end-user grant for official Unitor Win64 Bridge and Setup binaries. virtualMIDI and Windows MIDI Services stay separate claims. No version bump.
