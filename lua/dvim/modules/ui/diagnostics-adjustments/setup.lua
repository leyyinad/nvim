-- Liest ein Attribut einer Highlight-Gruppe (Links werden aufgelöst)
local function hl_attr(name, attr)
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
  return ok and hl[attr] or nil
end

-- Mischt zwei Farben (Integer 0xRRGGBB); alpha = Anteil von fg
local function blend(fg, bg, alpha)
  local out = 0
  for _, shift in ipairs({ 16, 8, 0 }) do
    local f = math.floor(fg / 2 ^ shift) % 256
    local b = math.floor(bg / 2 ^ shift) % 256
    out = out + math.floor(f * alpha + b * (1 - alpha) + 0.5) * 2 ^ shift
  end
  return string.format("#%06x", out)
end

local function set_diagnostic_hl()
  local bg = hl_attr("Normal", "bg") or (vim.o.background == "dark" and 0x000000 or 0xffffff) -- transparente Themes

  local err = hl_attr("DiagnosticError", "fg") or 0xff0000
  local warn = hl_attr("DiagnosticWarn", "fg") or 0xffaa00
  local info = hl_attr("DiagnosticInfo", "fg") or 0x00aaff
  local hint = hl_attr("DiagnosticHint", "fg") or 0x00ffaa
  local ok = hl_attr("DiagnosticOk", "fg") or 0x00ff00

  local set = vim.api.nvim_set_hl
  -- Error: dunkelrot hinterlegt, keine Unterstreichung
  set(0, "DiagnosticUnderlineError", { bg = blend(err, bg, 0.25) })
  -- Warn: dezente gelbe Unterstreichung
  set(0, "DiagnosticUnderlineWarn", { underline = true, sp = blend(warn, bg, 0.6) })
  -- Info / Hint / Ok: gepunktet bzw. sehr dezent
  set(0, "DiagnosticUnderlineInfo", { underdotted = true, sp = blend(info, bg, 0.7) })
  set(0, "DiagnosticUnderlineHint", { underdotted = true, sp = blend(hint, bg, 0.5) })
  set(0, "DiagnosticUnderlineOk", { underline = true, sp = blend(ok, bg, 0.5) })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("CustomDiagnosticHl", { clear = true }),
  callback = set_diagnostic_hl,
})

-- Einmal sofort anwenden, falls bereits ein Schema aktiv ist (oder gar keins gesetzt wird)
set_diagnostic_hl()
