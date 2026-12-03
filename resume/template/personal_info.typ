#import "layout.typ": systemFontSize, nameFontSize, inputFontSize, addSpace

#let date_block(profile) = {
  let date = profile.at("日付", default: none)
  align(right, pad(bottom: 0.15cm, text(systemFontSize,
    if (date in ("", none)) {
      [#h(1.5em)年#h(1.5em)月#h(1.5em)日現在]
    } else {
      [#date 現在]
    }
  )))
}

#let personal_details_block(profile) = context {
  let name_w = calc.max(
    1.8cm,
    measure(profile.名読み).width,
    measure(text(nameFontSize, profile.名)).width,
  )
  stack(
    date_block(profile),
    rect(
      stroke: (
        bottom: none,
        top: 1.5pt,
        left: 1.5pt,
        right: 1.5pt
      ),
      height: auto,
      width: 100%,
      [
        #grid(
          columns: (1.5cm, 3.4cm, 1fr),
          [ふりがな],
          [#align(center, profile.姓読み)],
          [#align(start, box(width: name_w, align(center, profile.名読み)))]
        )
      ]
    ),
    line(
      length: 100%,
      stroke: (
        dash:"dashed",
      )
    ),
    rect(
      stroke: (
        bottom: 0.5pt,
        top: none,
        left: 1.5pt,
        right: 1.5pt
      ),
      height: auto,
      width: 100%,
      [
        #align(
          top,
          grid(
            columns: (1.5cm, 3.4cm, 1fr),
            [氏 #h(0.6cm)名],
            [
              #pad(y: 0.4cm,align(center + horizon,text(nameFontSize, profile.姓)))
            ],
            [
              #pad(y: 0.4cm, align(start + horizon, box(width: name_w, align(center, text(nameFontSize, profile.名)))))
            ]

          )
        )
      ]
    ),
    rect(
      stroke: (
        bottom: 0.5pt,
        top: none,
        left: 1.5pt,
        right: 1.5pt
      ),
      height: auto,
      width: 100%,
      [
        #align(
          start + top,
          grid(
            columns: (1.5cm, 1fr),
            [生年月日],
            pad(y: 0.2cm, [#addSpace(text(inputFontSize, [#profile.生年月日 生 #h(0.6cm) (満 #h(0.5em) #profile.満年齢 歳)]))])
          )
        )
      ]
    )
  )
}

#let photo_block(profile) = {
  set text(size: 7pt)
  pad(
    bottom: 0.3cm,
    align(center, box(
      stroke: (
        dash:"dashed",
      ),
      height: 4cm,
      width: 3cm,
      [
        #if (profile.写真 in ("", none)){
          align(
            center + horizon,
            [
              写真をはる位置\
              #v(0.3em)
              #align(center, box(align(left, text(size: 5.5pt)[
                写真をはる必要がある場合\
                1. 縦 40mm, 横 30mm\
                2. 本人単身胸から上\
                3. 裏面のりづけ
              ])))
            ]
          )
        } else {
          image(profile.写真, width: 3cm, height: 4cm, fit: "cover")
        }
      ]
    ))
  )
}
