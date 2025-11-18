
-- snapshot-and-restore-background.lua
-- Capture Background.sourceA, perform a temporary change, then restore after operator confirmation.

local SCENE = 'SCENES.Main'
local BG    = SCENE .. '.Layers.Background'
local TEMP  = 'CP1'

-- Snapshot
local original = get(BG, 'sourceA')
print('[Advanced] Snapshot original BG.sourceA =', original)

-- Temporary change
if original ~= object(TEMP) then
  set(BG, 'sourceA', TEMP)
  call(SCENE, 'auto')
  print('[Advanced] Temporarily switched to', TEMP)
else
  print('[Advanced] Already on TEMP; no temporary switch')
end

print('[Advanced] Press Play to restore previous source')
wait_user()

-- Restore
set(BG, 'sourceA', original)
call(SCENE, 'auto')
print('[Advanced] Restored previous BG.sourceA')
