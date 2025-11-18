
# Troubleshooting

## Macro does nothing
- Check object paths and parameter names (case, hierarchy).
- Try `print(path(uid))` while iterating to confirm you’re pointing at the right node.

## Timing feels off
- Prefer `wait_ticks(...)` aligned to system processing. `wait_seconds(...)` is wall-clock.

## Source not switching
- Compare with `object('CP1')` rather than a raw string when `get(...)` returns a UID.

## Multi-step macros stop mid-way
- Look for `wait_user()` calls; they require a second Play to continue.
