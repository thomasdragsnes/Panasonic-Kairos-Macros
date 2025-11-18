
-- staged-take-with-wait_user.lua
-- Two-step macro that prepares a switch, pauses for operator confirmation, then executes.

local SCENE = 'SCENES.Main'
local BG    = SCENE .. '.Layers.Background'
local PREVIEW = 'CP2'    -- prep this as next source

-- Stage
set(BG, 'sourceA', PREVIEW)
print('[Advanced] Staged Background to', PREVIEW, '— press Play again to execute AUTO')
wait_user()

-- Execute after operator resumes
call(SCENE, 'auto')
print('[Advanced] AUTO executed')
