# Changelog

All notable changes to this project will be documented in this file.

The format is based on Keep a Changelog.

## Unreleased

- Publish the four Typst PDF user manuals (Windows 11 WMS and Windows 10 virtualMIDI, English and French) and remove the Markdown guides they replace. The manuals keep H1 sections in the page flow and describe screenshots to add later. Hardware coverage is MT4 now; AMT8 is planned soon. The original Unitor8 has no USB; Unitor8 mk2 is the USB model and remains possible later.
- Add a Typst compile chain for the four user manuals (Windows 11 WMS and Windows 10 virtualMIDI, English and French). The manuals keep H1 sections in the page flow and describe screenshots to add later. Hardware coverage is MT4 now; AMT8 is planned soon. The original Unitor8 has no USB; Unitor8 mk2 is the USB model and remains possible later.
- Point Setup, release, and clone URLs at the renamed GitHub repository `tensquaresoftware/unitor-win64-bridge`. The LocalAppData identity folder stays `unitor-win64-driver` so existing unit ordinals are preserved. No version bump.
- Rename the public product to **Unitor Win64 Bridge** and the companion to **Unitor Win64 Companion**. Setup assets, manuals, and the CMake project now use `unitor-win64-bridge`. The LocalAppData identity folder stays `unitor-win64-driver` so existing unit ordinals are preserved. No version bump.
- Keep the Windows MIDI Services Bridge build working on Visual Studio 2026 by silencing MSVC STL1011 for the SDK experimental coroutine headers. No version bump.
- Require each chantier to land on a dedicated branch; keep `main` for green PR merges.
- Relicense the repository under the PolyForm Noncommercial License 1.0.0, with an additional end-user grant for official Unitor Win64 Bridge and Setup binaries. virtualMIDI and Windows MIDI Services stay separate claims. No version bump.
