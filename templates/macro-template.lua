
-- Macro: <Title>
-- Purpose: <What this macro does>
-- Preconditions: <Scene state, required inputs, etc.>
-- Safety: <What makes it safe to re-run?>
-- Author: <You/Team> | Version: 0.1.0 | Date: <YYYY-MM-DD>

-- ==== Configuration ==========================================================
local SCENE = 'SCENES.Main'
local BG    = SCENE .. '.Layers.Background'

-- ==== Helpers ================================================================
local function log(...) print('[Macro]', ...) end

-- ==== Preconditions ==========================================================
-- Example: ensure CP1 exists and is available
-- if not get(object('CP1'), 'available') then return log('CP1 not available') end

-- ==== Actions ================================================================
if get(BG, 'sourceA') ~= object('CP1') then
  set(BG, 'sourceA', 'CP1')
  call(SCENE, 'auto')
end

-- ==== Postconditions / Cleanup ==============================================
-- log('Done.')
