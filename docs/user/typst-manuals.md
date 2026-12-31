# Unitor Win64 Bridge — User manuals (Typst)

The four PDF guides under `PDF/` are the public musician path. Start at [`README.md`](README.md). This page describes the Typst compile chain.

## Layout

| Path | Role |
|------|------|
| `Source/theme.typ` | Shared layout / typography (`lang: "fr"` \| `"en"`, `edition: "win11"` \| `"win10"`) |
| `Source/Unitor-Win64-Bridge-Win11-WMS-Guide-Utilisateur.typ` | French Windows 11 entry point |
| `Source/win11-fr.typ` | French Windows 11 body |
| `Source/Unitor-Win64-Bridge-Win11-WMS-User-Guide.typ` | English Windows 11 entry point |
| `Source/win11-en.typ` | English Windows 11 body |
| `Source/Unitor-Win64-Bridge-Win10-virtualMIDI-Guide-Utilisateur.typ` | French Windows 10 entry point |
| `Source/win10-fr.typ` | French Windows 10 body |
| `Source/Unitor-Win64-Bridge-Win10-virtualMIDI-User-Guide.typ` | English Windows 10 entry point |
| `Source/win10-en.typ` | English Windows 10 body |
| `Fonts/` | Embedded OFL fonts (Lato, PT Sans, PT Sans Narrow, Source Code Pro, Orbitron) |
| `Screenshots/` | Manual screenshots (added when captures are available) |
| `PDF/` | Compiled manuals, versioned with the repository |
| `compile-*.sh` / `compile-all.sh` | Typst → PDF on Unix-like shells |
| `compile-manuals.ps1` | Same compile on Windows |

Product version is read from `CMakeLists.txt` (`project(… VERSION …)`). The revision date is the compile day (`dd/mm/yyyy`).

## Compile

Requires [Typst](https://typst.app/docs/) on `PATH`.

macOS / Git Bash / WSL:

```bash
docs/user/compile-all.sh
```

Windows PowerShell:

```powershell
powershell -File docs/user/compile-manuals.ps1
```

Outputs:

- `PDF/Unitor-Win64-Bridge-Win11-WMS-Guide-Utilisateur.pdf`
- `PDF/Unitor-Win64-Bridge-Win11-WMS-User-Guide.pdf`
- `PDF/Unitor-Win64-Bridge-Win10-virtualMIDI-Guide-Utilisateur.pdf`
- `PDF/Unitor-Win64-Bridge-Win10-virtualMIDI-User-Guide.pdf`

After a Typst source change, recompile and keep the four PDFs in Git.

## Notes

- No Pandoc in this path.
- Compile with `--ignore-system-fonts` and the bundled `Fonts/` directory.
- French thin spaces before `; ! ? : »` apply only when `lang: "fr"`.
- Column widths live in the language body files.
- Keep each English body structurally aligned with its French twin.
- Keep the Windows 11 and Windows 10 editions distinct.
- Do not start a new page at each H1: these manuals are short, and a page break would leave large empty areas.
- Until real captures exist, `shot-todo` notes in the Typst bodies describe the screenshots to add later.
