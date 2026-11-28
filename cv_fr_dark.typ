// Dark theme variant of the CV for the website (no page footer, pink accent).
#import "@preview/brilliant-cv:3.3.0": cv

#let web = sys.inputs.at("web", default: "true") != "false"
#let metadata = toml("./metadata.toml") + (language: "fr")
#let metadata = metadata + (layout: metadata.layout + (awesome_color: "#f472b6"))
#let footer = metadata.layout.at("footer", default: (:))
#let metadata = metadata + (
  layout: metadata.layout + (
    footer: footer + (display_footer: not web),
  ),
)

#let import-modules(modules, lang: metadata.language) = {
  for module in modules {
    include {
      "modules_" + lang + "_dark/" + module + ".typ"
    }
  }
}

#set page(fill: rgb("#121212"))
#show text.where(fill: black): set text(fill: rgb("#eaeaea"))
#show text.where(fill: rgb("#343a40")): set text(fill: rgb("#eaeaea"))
#show text.where(fill: rgb("#212529")): set text(fill: rgb("#eaeaea"))
#show text.where(fill: rgb("#999999")): set text(fill: rgb("#9ca3af"))
#show text.where(fill: white): set text(fill: rgb("#121212"))
#show line: set line(stroke: 0.9pt + rgb("#3f3f46"))

#show: cv.with(
  metadata,
  profile-photo: image("assets/photo.jpeg"),
)

#import-modules((
  "education",
  "professional",
  "teaching",
  "skills",
  "projects",
  "publications",
))
