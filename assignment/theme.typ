#let _themes = (
  Light: (
    font: rgb(0, 0, 0),
    background: rgb(255, 255, 255),
    table: rgb(0, 0, 0),
    grid: rgb(0, 0, 0),
  ),
  Dark: (
    font: rgb(255, 255, 255),
    background: rgb(0, 0, 0),
    table: rgb(255, 255, 255),
    grid: rgb(255, 255, 255),
  )
)

#let _get_theme(theme) = {
  let default = Light

  if not theme in themes {
    return _themes.at(default)
  }

  return _themes.get(theme)
}

#let apply_theme(theme_name) = {
  let theme = _get_theme(theme_name)

  set text(fill: theme.font)
  set page(fill: theme.background)
  set table(fill: theme.table)
  set grid(fill: theme.grid)
}