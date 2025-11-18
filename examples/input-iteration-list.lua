
-- input-iteration-list.lua
-- Prints all inputs and their availability.
local node = first_child("INPUTS")
while node do
  local name = get(node, 'name')
  local avail = get(node, 'available')
  print(name, 'UID=', node, 'available=', avail)
  node = next_sibling(node)
end
