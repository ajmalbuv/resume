// --- Shared text, URL, date, and language normalization helpers ---

#let _space-func = [ ].func()

#let content-to-str(c) = {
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

#let has-text(x) = content-to-str(x).trim() != ""

#let normalize-languages(langs) = {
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

#let format-date(d) = if d == none { "" } else { content-to-str(d).replace("--", "–") }

#let ensure-https(u) = {
  let s = content-to-str(u).trim()
  if s.starts-with("http://") or s.starts-with("https://") { s } else { "https://" + s }
}

#let clean-url(u) = content-to-str(u).trim().replace("https://", "").replace("http://", "").trim("/", at: end)
