
# Getting Started

## Prereqs

- Access to Kairos with permissions to create and run macros.
- Basic familiarity with Lua (variables, conditionals, loops).

## Workflow Overview

1. **Create or edit a macro** in Kairos.
2. **Paste code** from `examples/` or start from `templates/macro-template.lua`.
3. **Run** the macro and observe changes (use `print(...)` for diagnostics).
4. **Iterate** safely: prefer `get(...)` checks before `set(...)` or `call(...)`.

## First Macro: Background A/B swap with wait

```lua
-- Switch between two sources with a pause.
local current = get('SCENES.Main.Layers.Background', 'sourceA')
if current ~= object('CP1') then
  set('SCENES.Main.Layers.Background', 'sourceA', 'CP1')
  call('SCENES.Main', 'auto')
  wait_seconds(1.0)
  set('SCENES.Main.Layers.Background', 'sourceA', 'CP2')
end
```

## Tips

- **Idempotency**: Structure macros so running them twice doesn’t break the state.
- **Timing**: Prefer `wait_ticks(...)` for frame-accurate sequences; use `wait_seconds(...)` for human-scale delays.
- **Diagnostics**: Use `print(...)` generously during development, then trim.

## Git Basics for this repo

Initialize and push to GitHub:

```bash
git init
git add .
git commit -m "Initial commit: Panasonic Kairos Lua Macro Cookbook"
git branch -M main
git remote add origin https://github.com/thomasdragsnes/Panasonic-Kairos-Macros.git
git push -u origin main
```
