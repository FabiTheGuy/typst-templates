#import "theme.typ": apply_theme


#let header(
  /// Course name
  /// Type: str | content
  course: none,
  /// Assignment Sheet No
  /// Type: int | str | content
  no: none,
  /// Due Date of the assignment
  /// Type: datetime
  due: none,
  /// Format of Dates (see region.type)
  /// Type: str 
  date_format: none,
  /// Participant names
  /// Type: (str) | ((name: str, id: str))
  participants: none, 
  /// The Theme a document should have (see theme.typ)
  /// Type: str
  theme: none,
  /// The value at which Tasks should start
  /// Type: str | int
  start_task_no: none,
  doc,
) = {
  apply_theme(theme)

  set page(paper: "a4")
}