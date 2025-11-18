
-- idempotent-background-take.lua
-- Switch Background.sourceA to TARGET only if it's not already selected, then auto.
-- Demonstrates idempotency + deterministic timing.

local SCENE = 'SCENES.Main'
local BG    = SCENE .. '.Layers.Background'
local TARGET = 'CP1'            -- change to your desired source name
local POST_WAIT_TICKS = 8       -- adjust for your system frequency

local current = get(BG, 'sourceA')
if current ~= object(TARGET) then
  set(BG, 'sourceA', TARGET)
  call(SCENE, 'auto')
  wait_ticks(POST_WAIT_TICKS)
else
  print('[Advanced] Background already on', TARGET, '- no action taken')
end
