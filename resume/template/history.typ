#let history_entry_block(entry, field) = {
  block(
    width: 100%,
    above: 0pt,
    below: 0pt,
    inset: (top: 0.26cm, bottom: 0.26cm),
    stroke: (bottom: (paint: gray, thickness: 0.5pt)),
    grid(
      columns: (1.5cm, 0.8cm, 1fr),
      [#align(center, entry.年)],
      [#align(center, entry.月)],
      [#align(start + horizon, [#h(5pt)#entry.at(field)])]
    )
  )
}

#let education_entry_block(entry) = history_entry_block(entry, "学歴")

#let work_entry_block(entry) = history_entry_block(entry, "職歴")

#let certification_entry_block(entry) = history_entry_block(entry, "資格")

#let history_section_title_row(title) = {
  block(
    width: 100%,
    above: 0pt,
    below: 0pt,
    inset: (top: 0.26cm, bottom: 0.26cm),
    stroke: (bottom: (paint: gray, thickness: 0.5pt)),
    grid(
      columns: (1.5cm, 0.8cm, 1fr),
      [],
      [],
      [#align(center + horizon, title)],
    ),
  )
}

#let empty_history_row() = {
  block(
    width: 100%,
    above: 0pt,
    below: 0pt,
    inset: (top: 0.26cm, bottom: 0.26cm),
    stroke: (bottom: (paint: gray, thickness: 0.5pt)),
    [#hide[あ]],
  )
}

#let end_marker_block() = {
  block(
    width: 100%,
    above: 0pt,
    below: 0pt,
    inset: (top: 0.26cm, bottom: 0.26cm),
    grid(
      columns: (1.5cm, 0.8cm, 1fr),
      [],
      [],
      [#align(end + horizon, [以上#h(2cm)])]
    )
  )
}

#let history_section_block(children, heightLength: 11.8cm, mode:"") = {
  box(
    stroke: 1.5pt,
    height: heightLength,
    width: 100%,
    [
      #place(top + left, dx: 1.5cm, line(angle: 90deg, length: 100%, stroke: 0.5pt))
      #place(top + left, dx: 2.3cm, line(angle: 90deg, length: 100%, stroke: 0.5pt))
      #stack(
        box(
          width: 100%,
          stroke: (bottom: 0.5pt),
          inset: (top: 0.26cm, bottom: 0.26cm),
          grid(
            columns: (1.5cm, 0.8cm, 1fr),
            [#align(center, [年])],
            [#align(center, [月])],
            [#align(center, [#mode])],
          ),
        ),
        children,
      )
    ],
  )
}
