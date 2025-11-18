
-- util-safe.lua
-- Helper functions you can paste into other macros.

local M = {}

function M.oid(path_or_id)
  if type(path_or_id) == 'number' then return path_or_id end
  local ok, oid = pcall(object, path_or_id)
  if ok then return oid end
  return nil
end

function M.safe_get(obj, param)
  local ok, val = pcall(get, obj, param)
  if ok then return val end
  print('[util-safe] get failed for', obj, param)
  return nil
end

function M.safe_set(obj, param, val)
  local ok, err = pcall(set, obj, param, val)
  if not ok then
    print('[util-safe] set failed for', obj, param, val, err)
  end
  return ok
end

function M.safe_call(obj, func)
  local ok, err = pcall(call, obj, func)
  if not ok then
    print('[util-safe] call failed for', obj, func, err)
  end
  return ok
end

return M
