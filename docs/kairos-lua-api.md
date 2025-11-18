
# Kairos Lua API (Essentials)

This API is available inside the Kairos macro runtime.

## set(object, parameter, value)

Write a parameter value on an object.

```lua
set('SCENES.Main.Layers.Background', 'sourceA', 'CP1')
-- Sets Background.sourceA to ClipPlayer1 in scene "Main".
```

## get(object, parameter)

Read a parameter value.

```lua
local src = get('SCENES.Main.Layers.Background', 'sourceA')
```

## call(object, function)

Trigger a function on an object.

```lua
call('SCENES.Main', 'auto')       -- Start auto transition on scene "Main".
```

## wait_seconds(seconds)

Pause execution for a number of seconds; then continue.

```lua
wait_seconds(5)
```

## wait_milliseconds(milliseconds)

Pause execution for a number of milliseconds; then continue.

```lua
wait_milliseconds(5000)           -- 5 seconds
```

## wait_ticks(ticks)

Pause for a number of processing ticks (frame/field dependent on system frequency).

```lua
wait_ticks(50)
```

## wait_tick()

Pause for exactly one processing tick.

```lua
wait_tick()
```

## wait_user()

Pause execution until the macro is triggered again (Play).

```lua
set('SCENES.Main.Layers.Background', 'sourceA', 'CP1')
wait_user()
set('SCENES.Main.Layers.Background', 'sourceA', 'CP2')
```

## object(path)

Translate an object path (string) to an object id (UID). Useful for comparisons and bulk ops.

```lua
if get('SCENES.Main.Layers.Background', 'sourceA') == object('CP1') then
  call('CP1', 'play')
end
```

## Scene Macros: `THIS_SCENE`

Inside a Scene Macro, you can address the current scene via `THIS_SCENE`.

```lua
set('THIS_SCENE.Layers.Background', 'sourceA', 'CP1')
call('THIS_SCENE', 'auto')
```

## Object iteration helpers

Iterate children and siblings; print names/paths as needed.

```lua
local child = first_child("SCENES.Main.Layers")
while child do
  print(path(child), " (", child, ")")
  child = next_sibling(child)
end
```

## Lua quick reference

Comments: `-- comment`

Variables:
```lua
a = 2; b = 5.3; c = "text"; d = 'text'; e = true
```

If:
```lua
if a == 'text' then
  -- ...
else
  -- ...
end
```

Loops:
```lua
for i=1,10 do print('i=', i) end
while x ~= y do --[[...]] end
```

## Common object lookups

```lua
-- Get the name from a UID:
get(61500, 'name')

-- Get UID from a name:
object('Mixer.Inputs.MySDI1name')
-- or:
object('INPUTS.MySDI1name')

-- Iterate all inputs:
local child = first_child("INPUTS")
while child do
  print(get(child, 'name'), " (", child, ")")
  child = next_sibling(child)
end
```
