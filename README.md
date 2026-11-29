# Curriculum Vitae — Mohamed Amine LEGHERABA

My CV, built with [Typst](https://typst.app/) and the [brilliant-CV](https://github.com/yunanwg/brilliant-CV) template.

## Preview

- 🇬🇧 [cv.pdf](cv.pdf) — English version
- 🇫🇷 [cv_fr.pdf](cv_fr.pdf) — French version


## Reproducible compilation (Guix)

`manifest.scm` pins Typst and the fonts used by the CV:

```bash
guix shell -m manifest.scm -- typst compile cv.typ cv.pdf
guix shell -m manifest.scm -- typst compile cv.typ cv_fr.pdf --input language=fr
guix shell -m manifest.scm -- typst compile cv_en_dark.typ cv_en_dark.pdf --input web=false
guix shell -m manifest.scm -- typst compile cv_fr_dark.typ cv_fr_dark.pdf --input web=false
```

## Compilation

Prerequisite: [Typst](https://github.com/typst/typst) installed.

```bash
typst compile cv.typ cv.pdf                        # English
typst compile cv.typ cv_fr.pdf --input language=fr  # French
```

## Structure

```
cv.typ              # Main entry point
metadata.toml       # Metadata (identity, contact, layout, ATS keywords)
letter.typ          # Cover letter
modules_en/         # CV sections in English
modules_fr/         # CV sections in French
assets/             # Photo, logos, publications.bib
.github/            # GitHub Actions (automatic compilation)
```


## Dark web variants

The site also renders a dark-theme version of the CV (black background, light
text, pink accent, light logos in `assets/logos/dark/`). Standalone PDFs keep
the footer, like the light versions:

```bash
typst compile cv_fr_dark.typ cv_fr_dark.pdf --input web=false
typst compile cv_en_dark.typ cv_en_dark.pdf --input web=false
```

Omit `--input web=false` for the footerless web rendering. `modules_*_dark/`
mirror `modules_*` with the logo paths pointing to the dark assets; keep them
in sync when editing the modules.

## License

This is a personal repository. The brilliant-CV template is licensed under MIT.
