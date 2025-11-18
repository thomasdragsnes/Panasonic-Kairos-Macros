
-- pattern-pick-first-available.lua
-- Pick the first available INPUT whose name matches any of the given patterns, set as Background.sourceA, then AUTO.

local SCENE = 'SCENES.Main'
local BG    = SCENE .. '.Layers.Background'
local PATTERNS = { 'CAM', 'EXT', 'CALL', 'IP' } -- Lua patterns (substring find)

-- Find first available matching input
local function find_match()
  local node = first_child('INPUTS')
  while node do
    local name = get(node, 'name')
    local avail = get(node, 'available')
    if name and avail then
      for i=1,#PATTERNS do
        if string.find(name, PATTERNS[i]) then
          return name
        end
      end
    end
    node = next_sibling(node)
  end
  return nil
end

local pick = find_match()
if pick then
  local full = 'INPUTS.' .. pick
  set(BG, 'sourceA', full)
  call(SCENE, 'auto')
  print('[Advanced] Took', full)
else
  print('[Advanced] No matching available input found')
end
