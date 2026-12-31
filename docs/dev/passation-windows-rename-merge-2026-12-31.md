# Passation Windows — merge du renommage Unitor Win64 Bridge (2026-12-31)

À coller ou ouvrir dans un chat Grok Build **sur le PC Windows**, racine du dépôt.

Répondre à Guillaume en français. Code, identifiants, chemins, commandes : anglais tels quels.

## Intention

Reprendre le chantier de renommage public, lancer le build et les tests **locaux Windows**, puis merger la PR si tout est vert. Guillaume a déjà demandé le merge. Le Mac n’a pas pu terminer : le binaire Windows ne s’y construit pas.

Ne pas renommer GitHub, ni le dossier Mac, ni pousser d’autre travail, sauf demande explicite.

## Noms figés

| Surface | Nom |
| --- | --- |
| Produit public | **Unitor Win64 Bridge** |
| Companion | **Unitor Win64 Companion** |
| Slug de dépôt prévu | `unitor-win64-bridge` |
| Dossier Mac prévu | `Unitor-Win64-Bridge` |
| Dépôt GitHub actuel | `tensquaresoftware/unitor-win64-driver` |

GitHub et le dossier local n’ont **pas** encore été renommés. Cela se fait **après** le merge.

## État Git

- Dépôt : `https://github.com/tensquaresoftware/unitor-win64-driver`
- Branche de chantier : `chore/rename-unitor-win64-bridge`
- Commit : `b0a45df` — `Rename the public product to Unitor Win64 Bridge`
- PR Ready : https://github.com/tensquaresoftware/unitor-win64-driver/pull/2
- `main` au moment de la passation : `bec0bdd`
- CI PR (2026-12-31) : `quality-gate`, `build`, `ci-success` en succès
- CI `main` : dernier **Windows Build** en succès

Sur le PC Windows :

```bash
git fetch origin
git checkout chore/rename-unitor-win64-bridge
git pull --ff-only origin chore/rename-unitor-win64-bridge
```

## Ce qui est déjà fait

- Nom public passé de **Unitor MT4 Bridge** à **Unitor Win64 Bridge**
- Companion passé à **Unitor Win64 Companion**
- Manuels Markdown renommés en `docs/user/unitor-win64-bridge-*.md`
- Setup, CMake, licence, README, installeur alignés
- Les manuels garantissent encore seulement la **MT4**
- URL GitHub encore `unitor-win64-driver` jusqu’au renommage du dépôt
- Dossier `%LOCALAPPDATA%\unitor-win64-driver\` conservé pour les identités d’unités
- Clé de préférence Companion et valeur `UnitorMt4Companion` conservées

Hors de cette PR :

- Manuels Typst en cours, mis de côté sur `docs/user-manuals-typst-pdf` (stash Mac : `WIP Typst user manuals before rename branch`)
- Nuance prévue plus tard dans les guides : MT4 maintenant ; le bridge continue ; AMT8 prochainement ; Unitor8 possible
- Le binaire livré ouvre encore seulement la MT4

## Travail immédiat sur ce PC

1. `git fetch origin main`
2. `bash scripts/quality/run_quality_gate.sh --base origin/main`
3. Revue courte selon `.cursor/rules/quality-review.mdc`
4. Build et tests locaux :

```bash
cmake --preset debug
cmake --build --preset debug
ctest --test-dir builds/debug -C Debug --output-on-failure
```

Si le preset échoue sur le générateur :

```bash
cmake -S . -B builds/debug -A x64
cmake --build builds/debug --config Debug
ctest --test-dir builds/debug -C Debug --output-on-failure
```

5. Croiser GitHub : `gh pr view 2` et `gh run list`. Le signal de merge est le job `ci-success`.
6. Verdict en français : oui / non / oui sous conditions, avec les preuves.
7. Si le verdict est **oui** : merger la PR 2, puisque Guillaume l’a déjà demandé.

```bash
gh pr merge 2 --merge
```

Ne pas merger si le build local, les tests, la porte qualité ou `ci-success` échouent.

La validation matérielle (MT4, WinUSB, DAW, SysEx, installeur) reste un critère labo distinct. Elle n’est pas exigée pour ce merge de renommage.

## Après le merge, seulement sur demande

1. Renommer GitHub en `unitor-win64-bridge`
2. Mettre à jour les URL encore écrites `unitor-win64-driver`
3. Renommer le dossier Mac en `Unitor-Win64-Bridge`, puis rouvrir le projet
4. Reprendre les manuels Typst et la nuance AMT8 / Unitor8

## Interdits

- Pas de commit, push, PR ou merge hors du merge déjà demandé, une fois le build Windows local vert
- Pas de renommage GitHub avant le merge
- Pas de promesse AMT8 / Unitor8 dans le binaire actuel
- Pas de draft PR
