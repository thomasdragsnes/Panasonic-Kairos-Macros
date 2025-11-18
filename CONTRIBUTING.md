
# Contributing

Thanks for helping! Please:

1. **Coding style**
   - Lua 5.1+ compatible syntax.
   - Prefer `local` scope.
   - One logical action per function; keep macros small and composable.
   - Name constants for object paths.

2. **Linting**
   - Run `luacheck` (config in `.luacheckrc`) before committing.

3. **Docs**
   - Include a header in every script: purpose, preconditions, safety, author.
   - Update `docs/kairos-lua-api.md` only when API examples change.

4. **Examples**
   - Place runnable examples under `examples/` and keep them minimal.

5. **Pull Requests**
   - Use the PR template; link to issues; describe test steps and expected behavior.
