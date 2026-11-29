(use-modules (gnu packages))

;; Toolchain for compiling the CV to PDF.
;; Usage: guix shell -m manifest.scm -- typst compile cv.typ cv.pdf
(specifications->manifest
 '("typst"
   "fontconfig"
   "font-google-roboto"       ; header font
   "font-adobe-source-sans")) ; body font (Source Sans 3)
