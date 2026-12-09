local M = {}

local function rgb(hex)
  return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
end

function M.blend(fg, bg, alpha)
  local fr, fg_g, fb = rgb(fg)
  local br, bg_g, bb = rgb(bg)
  local function mix(a, b)
    return math.floor(a * alpha + b * (1 - alpha) + 0.5)
  end
  return string.format('#%02x%02x%02x', mix(fr, br), mix(fg_g, bg_g), mix(fb, bb))
end

function M.apply_all(groups)
  for group, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, group, spec)
  end
end

function M.merge_groups(...)
  local result = {}
  for _, group_set in ipairs({ ... }) do
    for group, spec in pairs(group_set or {}) do
      result[group] = spec
    end
  end
  return result
end

return M
