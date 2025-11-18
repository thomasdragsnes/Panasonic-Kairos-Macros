
# Patterns & Best Practices

## 1) Read–Decide–Write

Avoid blind `set(...)` calls. Read first, compare, then decide.

```lua
local bg = 'SCENES.Main.Layers.Background'
local src = get(bg, 'sourceA')
if src ~= object('CP1') then
  set(bg, 'sourceA', 'CP1')
end
```

## 2) Deterministic timing

- Use `wait_tick()`/`wait_ticks(n)` for frame-accurate steps (e.g., transition + overlay).
- Use `wait_user()` to stage multi-part macros for operator confirmation.

## 3) Robust iteration

When looping inputs, guard for availability:

```lua
local i = first_child("INPUTS")
while i do
  if get(i, 'available') then
    -- safe to use this input
  end
  i = next_sibling(i)
end
```

## 4) Named constants

Centralize object paths and source names:

```lua
local SCENE = 'SCENES.Main'
local BG    = SCENE .. '.Layers.Background'
local CP1   = 'CP1'
```

## 5) Logging helpers

```lua
local function log(...) print('[Macro]', ...) end
```

## 6) Safety checks before `call(...)`

Only call functions when the object is in the expected state.

```lua
if get('SCENES.Main', 'canAuto') then
  call('SCENES.Main', 'auto')
end
```
