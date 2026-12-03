#import "template/layout.typ": systemFontSize
#import "template/personal_info.typ": personal_details_block, photo_block
#import "template/address.typ": address_block
#import "template/history.typ": history_section_block, education_entry_block, work_entry_block, certification_entry_block, history_section_title_row, empty_history_row, end_marker_block
#import "template/motivation.typ": motivation_block
#import "template/requests.typ": applicant_requests_block

#let profile_data = yaml("content/profile.yaml")
#let address_data = yaml("content/address.yaml")
#let education_data = yaml("content/education_history.yaml")
#let work_data = yaml("content/work_history.yaml")
#let certification_data = yaml("content/certifications.yaml")
#let motivation_requests_data = yaml("content/motivation_requests.yaml")

#let title_text = [#text(tracking: 1em, size: 14pt, [履歴書])]

#set text(font: "HackGen", size: systemFontSize)
#set page(paper: "jis-b5", margin: 1.5cm)

= #title_text

#move(
  dy: -1cm,
  stack(
    align(bottom,
      grid(
        columns: (5fr, 2fr),
        personal_details_block(profile_data),
        photo_block(profile_data)
      ),
    ),
    address_block(address_data),
    linebreak(),
    history_section_block(
      mode: "学歴・職歴（各別にまとめて書く）",
      stack(
        history_section_title_row([学#h(1em)歴]),
        ..education_data.map(education_entry_block),
        empty_history_row(),
        history_section_title_row([職#h(1em)歴]),
        ..work_data.map(work_entry_block),
        end_marker_block(),
      )
    ),
  ),
)
#pagebreak()

#stack(
  history_section_block(
    mode: "学歴・職歴（各別にまとめて書く）",
    heightLength: 5cm,
    [ #linebreak() ]
  ),
  linebreak(),
  history_section_block(
    mode: "免許・資格",
    heightLength: 6.6cm,
    stack(
      ..certification_data.map(certification_entry_block),
      end_marker_block(),
    )
  ),
  linebreak(),
  motivation_block(motivation_requests_data),
  linebreak(),
  applicant_requests_block(motivation_requests_data)
)
