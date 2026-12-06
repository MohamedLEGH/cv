# Curriculum Vitae — Mohamed Amine LEGHERABA

Mon CV, réalisé avec [Typst](https://typst.app/) et le modèle
[brilliant-CV](https://github.com/yunanwg/brilliant-CV).

## Aperçu

- 🇬🇧 [cv.pdf](cv.pdf) — version anglaise
- 🇫🇷 [cv_fr.pdf](cv_fr.pdf) — version française

## Compilation

Prérequis : [Typst](https://github.com/typst/typst) installé.

```bash
typst compile cv.typ cv.pdf                        # anglais
typst compile cv.typ cv_fr.pdf --input language=fr  # français
```

## Compilation reproductible (Guix)

`manifest.scm` épingle Typst et les polices utilisées par le CV :

```bash
guix shell -m manifest.scm -- typst compile cv.typ cv.pdf
guix shell -m manifest.scm -- typst compile cv.typ cv_fr.pdf --input language=fr
guix shell -m manifest.scm -- typst compile cv_en_dark.typ cv_en_dark.pdf --input web=false
guix shell -m manifest.scm -- typst compile cv_fr_dark.typ cv_fr_dark.pdf --input web=false
```

## Variantes sombres pour le web

Le site affiche aussi une version sombre du CV (fond noir, texte clair, accent
rose, logos clairs dans `assets/logos/dark/`). Les PDF autonomes conservent le
pied de page, comme les versions claires :

```bash
typst compile cv_fr_dark.typ cv_fr_dark.pdf --input web=false
typst compile cv_en_dark.typ cv_en_dark.pdf --input web=false
```

Sans `--input web=false`, le rendu est destiné au web (sans pied de page).
`modules_*_dark/` reprend `modules_*` avec les chemins de logos vers les
ressources sombres ; garder les deux synchronisés lors de la modification des
modules.

## Structure

```
cv.typ              # point d'entrée principal
cv_fr_dark.typ      # variante sombre française
cv_en_dark.typ      # variante sombre anglaise
metadata.toml       # métadonnées (identité, contact, mise en page, mots-clés ATS)
letter.typ          # lettre de motivation
modules_en/         # sections du CV en anglais
modules_fr/         # sections du CV en français
modules_*_dark/     # sections adaptées aux logos du thème sombre
assets/             # photo, logos, publications.bib
manifest.scm        # environnement Guix (Typst, polices)
.github/            # GitHub Actions (compilation automatique)
```

## Licence

Dépôt personnel. Le modèle brilliant-CV est sous licence MIT.
