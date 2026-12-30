-- Opens one file per language and checks its parser loads and its LSP attaches.
-- $ANSIBLE_VERIFY_DIR: project directory; $ANSIBLE_VERIFY_CASES: JSON {file = lsp name}.
local dir = os.getenv("ANSIBLE_VERIFY_DIR")
local cases = vim.json.decode(os.getenv("ANSIBLE_VERIFY_CASES") or "{}")
local failed = false

local files = vim.tbl_keys(cases)
table.sort(files)
for _, file in ipairs(files) do
  local want = cases[file]
  vim.cmd("edit " .. vim.fn.fnameescape(dir .. "/" .. file))
  local buf = vim.api.nvim_get_current_buf()
  local function attached()
    for _, c in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
      if c.name == want then return true end
    end
    return false
  end
  local ok_lsp = vim.wait(60000, attached, 250)
  local ok_ts = pcall(vim.treesitter.get_parser, buf)
  if not (ok_lsp and ok_ts) then failed = true end
  io.stdout:write(string.format("%-4s %-9s parser=%-3s lsp=%s\n", (ok_lsp and ok_ts) and "ok" or "FAIL",
    file, ok_ts and "ok" or "no", ok_lsp and want or ("no " .. want)))
end

vim.cmd(failed and "cquit 1" or "qall!")
