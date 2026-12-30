-- Headless install of everything the config would otherwise fetch on first use.
-- Run with: nvim --headless -c "luafile nvim-install.lua"
-- Reads JSON lists from $ANSIBLE_MASON_LSPS and $ANSIBLE_TS_PARSERS.
-- Prints ANSIBLE_CHANGED if anything was installed; exits non-zero if an LSP is missing.

local lsps = vim.json.decode(os.getenv("ANSIBLE_MASON_LSPS") or "[]")
local parsers = vim.json.decode(os.getenv("ANSIBLE_TS_PARSERS") or "[]")
local reg = require("mason-registry")
local ts = require("nvim-treesitter")

local mason_before = #reg.get_installed_package_names()
local ts_before = #ts.get_installed()

local ts_task = ts.install(parsers)

-- Formatters and linters from the config's mason-tool-installer list.
vim.cmd("MasonToolsInstallSync")

-- mason-lspconfig's ensure_installed does not run headless, so install servers directly.
local refreshed = false
reg.refresh(function()
  for _, name in ipairs(lsps) do
    local ok, pkg = pcall(reg.get_package, name)
    if ok and not pkg:is_installed() and not pkg:is_installing() then
      pkg:install()
    end
  end
  refreshed = true
end)
vim.wait(60000, function() return refreshed end, 200)
vim.wait(900000, function()
  for _, pkg in ipairs(reg.get_all_packages()) do
    if pkg:is_installing() then return false end
  end
  return true
end, 1000)
ts_task:wait(900000)

local missing = {}
for _, name in ipairs(lsps) do
  local ok, pkg = pcall(reg.get_package, name)
  if not ok or not pkg:is_installed() then table.insert(missing, name) end
end
local have = {}
for _, p in ipairs(ts.get_installed()) do have[p] = true end
for _, p in ipairs(parsers) do
  if not have[p] then table.insert(missing, "parser:" .. p) end
end

if #reg.get_installed_package_names() > mason_before or #ts.get_installed() > ts_before then
  io.stdout:write("ANSIBLE_CHANGED\n")
end
io.stdout:write("MASON: " .. table.concat(reg.get_installed_package_names(), " ") .. "\n")
if #missing > 0 then
  io.stdout:write("MISSING: " .. table.concat(missing, " ") .. "\n")
  vim.cmd("cquit 1")
end
vim.cmd("qall!")
