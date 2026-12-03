#import "layout.typ": systemFontSize, inputFontSize

#let format_email(email) = {
  if email in ("", none) { return none }
  email.replace("@", "@\u{200B}").replace(".", ".\u{200B}")
}

#let address_entry_cells(label, furigana, postal, addr, phone, email, top_stroke, bottom_stroke, note: none) = (
  table.cell(
    stroke: (
      top: top_stroke,
      bottom: (dash: "dashed", thickness: 0.5pt),
      left: 1.5pt,
      right: 0.5pt,
    ),
    inset: 6pt,
    grid(
      columns: (1.5cm, 1fr),
      [ふりがな],
      [#align(center, furigana)],
    ),
  ),
  table.cell(
    stroke: (
      top: top_stroke,
      bottom: 0.5pt,
      left: none,
      right: 1.5pt,
    ),
    inset: 6pt,
    align: horizon,
    [電話 #h(10pt) #phone],
  ),
  table.cell(
    stroke: (
      top: none,
      bottom: bottom_stroke,
      left: 1.5pt,
      right: 0.5pt,
    ),
    inset: 6pt,
    [
      #label #h(0.4em) 〒 #if (postal not in ("", none)) { text(tracking: 1pt, systemFontSize, postal) } #if note != none { [#h(1fr)#text(size: 6pt)[（#note）]] }
      #pad(left: 1.5cm, y: 0.2cm, align(center, text(inputFontSize, addr)))
    ],
  ),
  table.cell(
    stroke: (
      top: none,
      bottom: bottom_stroke,
      left: none,
      right: 1.5pt,
    ),
    inset: 6pt,
    [
      E-mail
      #pad(top: 0.15cm, align(center, text(size: if email not in ("", none) and email.len() > 28 { 6.5pt } else { systemFontSize }, format_email(email))))
    ],
  ),
)

#let address_block(address_data) = {
  table(
    columns: (5fr, 2fr),
    rows: (auto, 1.8cm, auto, 1.8cm),
    stroke: none,
    ..address_entry_cells(
      "現住所",
      address_data.住所ふりがな1,
      address_data.郵便番号1,
      address_data.住所1,
      address_data.電話番号1,
      address_data.Email1,
      1.5pt,
      0.5pt,
    ),
    ..address_entry_cells(
      "連絡先",
      address_data.住所ふりがな2,
      address_data.郵便番号2,
      address_data.住所2,
      address_data.電話番号2,
      address_data.Email2,
      none,
      1.5pt,
      note: "現住所以外に連絡を希望する場合のみ記入",
    ),
  )
}
