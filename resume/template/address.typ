#import "layout.typ": systemFontSize, inputFontSize

#let address_entry_block(label, furigana, postal, addr, phone, email, phone_top_stroke, bottom_stroke) = {
  stack(
    grid(
      columns: (5fr, 2fr),
      [
        #stack(
          rect(
            stroke: (
              bottom: none,
              top: none,
              left: 1.5pt,
              right: 0.5pt
            ),[
              #grid(
                columns: (1.5cm, 1fr),
                [ふりがな],
                [#align(center, furigana)]
              )
            ]
          ),
          line(stroke: (dash: "dashed"), length: 100%)
        )
      ],
      [
        #rect(
          width: 100%,
          stroke: (
            bottom: 0.5pt,
            top: phone_top_stroke,
            left: none,
            right: 1.5pt
          ),[
          電話 #h(10pt) #phone
          ]
        )
      ]
    ),
    grid(
      columns: (5fr, 2fr),
      [
        #rect(
          width: 100%,
          height: 1.8cm,
          stroke: (
            bottom: bottom_stroke,
            top: none,
            left: 1.5pt,
            right: 0.5pt
          ),[
            #if (postal in ("", none)) {
              [#label (〒 #h(20pt) - #h(20pt))]
            } else {
              [#label (〒 #text(tracking: 1pt, systemFontSize, postal))]
            }
            #pad(y: 0.2cm, align(center, text(inputFontSize, addr)))
          ]
        )
      ],
      [
        #rect(
          width: 100%,
          height: 1.8cm,
          stroke: (
            bottom: bottom_stroke,
            top: none,
            left: none,
            right: 1.5pt
          ),[
            E-mail
            #pad(y: 0.3cm, align(center, email))
          ]
        )
      ]
    ),
  )
}

#let address_block(address_data) = {
  stack(
    address_entry_block(
      "現住所",
      address_data.住所ふりがな1,
      address_data.郵便番号1,
      address_data.住所1,
      address_data.電話番号1,
      address_data.Email1,
      1.5pt,
      0.5pt,
    ),
    address_entry_block(
      "連絡先",
      address_data.住所ふりがな2,
      address_data.郵便番号2,
      address_data.住所2,
      address_data.電話番号2,
      address_data.Email2,
      none,
      1.5pt,
    ),
  )
}
