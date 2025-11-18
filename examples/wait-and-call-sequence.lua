
-- wait-and-call-sequence.lua
-- Sequenced operations with deterministic timing.
local SCENE = 'SCENES.Main'
call(SCENE, 'auto')
wait_ticks(10)               -- adjust per frequency
call('CP1', 'play')
