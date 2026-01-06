(
  ((string_content)(interpolation)*)+ @injection.content
  (#any-match? @injection.content "^\\/\\*SQL\\*\\/")
  (#set! injection.language "sql")
)
