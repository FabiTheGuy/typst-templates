#let _translations = (
 Task: (
  de: "Aufgabe",
  en: "Task",
 ),
 Proof: (
  de: "Beweis",
  en: "Proof",
 ),
 Submission: (
  de: "Abgabe",
  en: "Submission",
 )
)

#let _dates = (
  de: "[day].[month].[year]",
  en: "[month]/[day]/[year]"
)

#let translate(type) = {
  if not type in _translations {
    return type
  }

  return _translations.at(type).at(text.lang)
}

#let date_format() = {
  let default = de

  if not text.lang in _dates {
    return _dates.at(default) 
  }

  return _dates.at(text.lang)
}