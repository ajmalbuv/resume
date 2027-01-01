#import "icons.typ": icon
#import "contact.typ": contact-item

#let resume(
  personal: (),
  summary: none,
  education: (),
  experience: (),
  projects: (),
  skills: (),
  languages: (),
  details: (),
  photo: none,
  body-font: "Roboto",
  header-font: "Montserrat",
  accent-color: rgb("#222222"),
  body,
) = {
  // --- Theme Configuration ---
  let size-margin = (x: 1.1cm, top: 0.85cm, bottom: 0.8cm)
  let size-indent = 0.35cm
  let stroke-width = 0.5pt

  // Typography
  // font-body: sets the global text baseline (summary, skills body copy)
  // font-item: used for all list bullets, subheadings, and project rows
  // font-heading: section title caps (Experience, Education…)
  let font-body = 10.2pt
  let font-item = 9.7pt
  let font-heading = 10.8pt
  let font-name = if photo == none { 29pt } else { 24pt }
  let font-contact = if photo == none { 10pt } else { 9pt }

  // Spacing rationale:
  // space-leading    — line-height within a paragraph / bullet body
  // space-row-gutter — gap between title row and role/location row in subheadings
  // space-list       — vertical gap between consecutive bullet points
  // space-skills-stack — gap between skill category rows
  let space-leading = 0.52em
  let space-row-gutter = 3.5pt
  let space-list = 4.8pt
  let space-contact-stack = 3pt
  let space-project-stack = 3pt
  let space-skills-stack = 4.5pt

  // --- Helpers ---
  let _space-func = [ ].func()
  let content-to-str(c) = {
    if c == none { return "" }
    if type(c) == str { return c }
    if type(c) in (int, float) { return str(c) }
    if type(c) != content { return "" }
    if c.func() == _space-func { return " " }
    if c.has("text") { return c.text }
    if c.has("children") {
      let s = c.children.map(content-to-str).join("")
      return if s == none { "" } else { s }
    }
    if c.has("body") { return content-to-str(c.body) }
    ""
  }
  let has-text(x) = content-to-str(x).trim() != ""
  let normalize-languages(langs) = {
    if langs == none { return () }
    let out = ()
    if type(langs) == dictionary {
      for (k, v) in langs {
        let name = content-to-str(k).trim()
        let level = content-to-str(v).trim()
        if name != "" { out.push((name: name, level: level)) }
      }
    } else if type(langs) == array {
      for item in langs {
        if type(item) == dictionary {
          let name = content-to-str(item.at("name", default: item.at("language", default: ""))).trim()
          let level = content-to-str(item.at("level", default: item.at("proficiency", default: ""))).trim()
          if name != "" { out.push((name: name, level: level)) }
        } else {
          let name = content-to-str(item).trim()
          if name != "" { out.push((name: name, level: "")) }
        }
      }
    } else {
      for part in content-to-str(langs).split(",") {
        let name = part.trim()
        if name != "" { out.push((name: name, level: "")) }
      }
    }
    out
  }
  let format-date(d) = if d == none { "" } else { str(d).replace("--", "–") }
  let ensure-https(u) = {
    let s = str(u)
    if s.starts-with("http://") or s.starts-with("https://") { s } else { "https://" + s }
  }
  let clean-url(u) = str(u).replace("https://", "").replace("http://", "").trim("/", at: end)

  // --- Page Setup ---
  set document(title: personal.at("name", default: "Resume"), author: personal.at("name", default: ""))
  set page(
    paper: "a4",
    margin: size-margin,
  )
  set text(font: body-font, size: font-body, fill: accent-color, hyphenate: false, fallback: true)
  set par(justify: true, leading: space-leading, spacing: 0.52em)
  set block(spacing: 0.52em)

  // --- Styles ---
  show heading.where(level: 1): it => block(
    width: 100%,
    sticky: true,
    above: 8pt,
    below: 4.5pt,
    [
      #set text(size: font-heading, weight: "bold")
      #stack(
        dir: ttb,
        spacing: 3pt,
        smallcaps(it.body),
        line(length: 100%, stroke: stroke-width + accent-color),
      )
    ],
  )

  // --- Helper Functions ---
  let section(title) = heading(level: 1, title)

  let subheading(title, location, subtitle, date) = block(
    width: 100%,
    sticky: true,
    above: 7pt,
    below: 3.5pt,
    grid(
      columns: (1fr, auto),
      row-gutter: space-row-gutter,
      text(weight: "bold", size: font-item)[#title],
      align(right, text(weight: "bold", size: font-item)[#format-date(date)]),

      text(style: "italic", size: font-item)[#subtitle],
      align(right, text(style: "italic", size: font-item)[#location]),
    ),
  )

  let project_item(title, tech, date, url: none) = block(
    width: 100%,
    sticky: true,
    above: 7pt,
    below: 3.5pt,
    grid(
      columns: (1fr, auto),
      row-gutter: space-row-gutter,
      stack(
        dir: ltr,
        spacing: space-project-stack,
        if url != none and url != "" {
          link(ensure-https(url))[#underline(offset: 1.6pt, stroke: 0.45pt + rgb("#666666"))[#text(
            weight: "bold",
            size: font-item,
          )[#title]]]
        } else {
          text(weight: "bold", size: font-item)[#title]
        },
        if tech != none and tech != "" { [ | ] },
        if tech != none and tech != "" { text(style: "italic", size: font-item)[#tech] },
      ),
      align(right, text(weight: "bold", size: font-item)[#format-date(date)]),
    ),
  )

  let list_items(bodies) = {
    if bodies != none and bodies.len() > 0 {
      set list(indent: size-indent, marker: [–], spacing: space-list)
      for body in bodies {
        list.item(text(size: font-item)[#body])
      }
    }
  }

  // --- Header ---
  let contact_items = ()
  if personal.at("phone", default: none) != none {
    let tel-uri = "tel:" + str(personal.phone).replace(" ", "")
    contact_items.push(contact-item("phone", tel-uri, personal.phone, icon-size: 9pt))
  }
  if personal.at("email", default: none) != none {
    contact_items.push(contact-item("mail", "mailto:" + personal.email, personal.email, icon-size: 9pt))
  }
  if personal.at("linkedin", default: none) != none {
    contact_items.push(contact-item(
      "linkedin",
      ensure-https(personal.linkedin),
      clean-url(personal.linkedin),
      icon-size: 9pt,
    ))
  }
  if personal.at("github", default: none) != none {
    contact_items.push(contact-item(
      "github",
      ensure-https(personal.github),
      clean-url(personal.github),
      icon-size: 9pt,
    ))
  }

  let contact_block = {
    let spaced = ()
    for (i, item) in contact_items.enumerate() {
      if i > 0 { spaced.push([|]) }
      spaced.push(item)
    }
    stack(dir: ltr, spacing: space-contact-stack, ..spaced)
  }

  let detail_block = {
    let extra-rows = if type(details) == array {
      details
    } else if type(details) == dictionary {
      details.pairs().map(((k, v)) => (label: k, value: v))
    } else {
      ()
    }
    let rows = (
      (label: "Location", value: personal.at("location", default: none)),
      ..extra-rows,
    )
    let parts = rows
      .filter(r => type(r) == dictionary and has-text(r.at("value", default: none)))
      .map(r => {
        let lbl = r.at("label", default: none)
        if has-text(lbl) { [#text(weight: "medium")[#lbl:] #r.value] } else { [#r.value] }
      })
    if parts.len() > 0 {
      text(size: font-contact - 0.8pt, fill: rgb("#555555"))[#parts.join([#h(6pt)|#h(6pt)])]
    } else {
      none
    }
  }

  let name_display = {
    let name_text = personal.at("name", default: "YOUR NAME")
    let website = personal.at("website", default: none)
    if website != none and website != "" {
      link(ensure-https(website))[#text(size: font-name, weight: "bold")[#smallcaps(name_text)]]
    } else {
      text(size: font-name, weight: "bold")[#smallcaps(name_text)]
    }
  }

  if photo != none {
    grid(
      columns: (auto, 1fr),
      column-gutter: 12pt,
      align: (left + horizon, center + horizon),
      box(
        stroke: 0.6pt + rgb("#D6D6D6"),
        radius: 3pt,
        clip: true,
        photo,
      ),
      stack(
        dir: ttb,
        spacing: 5pt,
        align(center)[
          #set text(font: header-font)
          #name_display
        ],
        align(center)[
          #set text(size: font-contact, font: body-font)
          #contact_block
        ],
        if detail_block != none {
          align(center)[
            #set text(font: body-font)
            #detail_block
          ]
        },
      ),
    )
  } else {
    align(center)[
      #stack(
        dir: ttb,
        spacing: 5pt,
        align(center)[
          #set text(font: header-font)
          #name_display
        ],
        align(center)[
          #set text(size: font-contact, font: body-font)
          #contact_block
        ],
        if detail_block != none {
          align(center)[
            #set text(font: body-font)
            #detail_block
          ]
        },
      )
    ]
  }

  v(4pt)

  if summary != none and summary != "" and summary != [] {
    section("Summary")
    block(inset: (left: size-indent))[
      #set text(size: font-item)
      #summary
    ]
  }

  if experience != none and experience.len() > 0 {
    section("Experience")
    for exp in experience {
      subheading(exp.company, exp.at("location", default: ""), exp.role, exp.at("date", default: ""))
      list_items(exp.at("items", default: ()))
    }
  }

  if education != none and education.len() > 0 {
    section("Education")
    for edu in education {
      subheading(edu.school, edu.at("location", default: ""), edu.degree, edu.at("date", default: ""))
    }
  }

  if projects != none and projects.len() > 0 {
    section("Projects")
    for proj in projects {
      project_item(
        proj.title,
        proj.at("tech", default: none),
        proj.at("date", default: ""),
        url: proj.at("url", default: none),
      )
      list_items(proj.at("items", default: ()))
    }
  }

  let skill-rows = if skills == none {
    ()
  } else if type(skills) == dictionary and skills.len() > 0 {
    skills.pairs().map(((cat, val)) => [*#cat*: #val])
  } else if type(skills) == array and skills.len() > 0 {
    skills.map(val => [#val])
  } else { () }

  let norm-langs = normalize-languages(languages)
  let lang-row = if norm-langs.len() > 0 {
    let lang-str = norm-langs.map(l => if l.level != "" { l.name + " (" + l.level + ")" } else { l.name }).join(" · ")
    ([*Languages*: #lang-str],)
  } else { () }

  if skill-rows.len() > 0 or lang-row.len() > 0 {
    section("Skills & Competencies")
    block(inset: (left: size-indent))[
      #set text(size: font-item)
      #stack(
        dir: ttb,
        spacing: space-skills-stack,
        ..skill-rows,
        ..lang-row,
      )
    ]
  }
}
