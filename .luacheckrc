
std = "lua51"
globals = {
  -- Kairos provided globals:
  "set", "get", "call",
  "wait_seconds", "wait_milliseconds", "wait_ticks", "wait_tick", "wait_user",
  "object", "first_child", "next_sibling", "path",
  "print"
}
codes = true
max_line_length = 120
ignore = {
  -- Allow unused args in templates/examples:
  "211", -- unused variable
  "212", -- unused argument
}
