
-- dynamic-clipplayer-play-for-current-bg.lua
-- If the current Background source is CP1 or CP2, trigger play on that clip player.

local BG = 'SCENES.Main.Layers.Background'
local cur = get(BG, 'sourceA')

if cur == object('CP1') then
  call('CP1', 'play')
  print('[Advanced] Playing CP1')
elseif cur == object('CP2') then
  call('CP2', 'play')
  print('[Advanced] Playing CP2')
else
  print('[Advanced] Background is not CP1/CP2; no clip player to play')
end
