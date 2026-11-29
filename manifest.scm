(use-modules (gnu packages))

;; Toolchain for compiling the CV to PDF.
;; Usage: guix shell -m manifest.scm -- typst compile cv.typ cv.pdf
(specifications->manifest
 '("typst"                    ; the Typst compiler used for cv.typ and the dark variants
   "fontconfig"               ; lets Typst discover the fonts installed in this profile
   "font-google-roboto"       ; Roboto, used by brilliant-cv for the header
   "font-adobe-source-sans")) ; Source Sans 3, used by brilliant-cv for the body text
