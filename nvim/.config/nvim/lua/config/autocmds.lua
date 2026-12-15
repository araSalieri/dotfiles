local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Load .env from cwd into Neovim's environment so debug processes inherit it
local function load_dotenv()
  local path = vim.fn.getcwd() .. "/.env"
  local f = io.open(path, "r")
  if not f then return end
  for line in f:lines() do
    if not (line:match("^%s*$") or line:match("^%s*#")) then
      local key, val = line:match("^%s*([A-Za-z_][A-Za-z0-9_]*)%s*=%s*(.*)$")
      if key then
        val = val:match('^"(.*)"$') or val:match("^'(.*)'$") or val
        vim.fn.setenv(key, val)
      end
    end
  end
  f:close()
end

augroup("LoadDotEnv", { clear = true })
autocmd({ "VimEnter", "DirChanged" }, {
  group = "LoadDotEnv",
  callback = load_dotenv,
})

-- Highlight on yank
augroup("YankHighlight", { clear = true })
autocmd("TextYankPost", {
  group = "YankHighlight",
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
})

-- Format on save via conform (LSP fallback)
augroup("FormatOnSave", { clear = true })
autocmd("BufWritePre", {
  group = "FormatOnSave",
  callback = function(args)
    if vim.g.disable_autoformat or vim.b[args.buf].disable_autoformat then return end
    local ok, conform = pcall(require, "conform")
    if ok then
      conform.format({ bufnr = args.buf, async = false, lsp_fallback = true })
    else
      vim.lsp.buf.format({ async = false })
    end
  end,
})

-- :FormatToggle        toggle autoformat for current buffer
-- :FormatToggle!       toggle autoformat globally
vim.api.nvim_create_user_command("FormatToggle", function(args)
  if args.bang then
    vim.g.disable_autoformat = not vim.g.disable_autoformat
    vim.notify("Autoformat on save " .. (vim.g.disable_autoformat and "OFF" or "ON") .. " (global)")
  else
    vim.b.disable_autoformat = not vim.b.disable_autoformat
    vim.notify("Autoformat on save " .. (vim.b.disable_autoformat and "OFF" or "ON") .. " (buffer)")
  end
end, { bang = true, desc = "Toggle format on save (bang = global)" })

-- Remove trailing whitespace on save
augroup("TrimWhitespace", { clear = true })
autocmd("BufWritePre", {
  group = "TrimWhitespace",
  pattern = "*",
  command = "%s/\\s\\+$//e",
})

-- Auto resize splits when window is resized
augroup("ResizeSplits", { clear = true })
autocmd("VimResized", {
  group = "ResizeSplits",
  callback = function()
    local tab = vim.api.nvim_get_current_tabpage()
    vim.cmd("tabdo wincmd =")
    vim.api.nvim_set_current_tabpage(tab) -- tabdo leaves you on the last tab
  end,
})


-- Disable auto-comment on new line
augroup("NoAutoComment", { clear = true })
autocmd("BufEnter", {
  group = "NoAutoComment",
  callback = function()
    vim.opt_local.formatoptions:remove({ "r", "o" })
  end,
})

-- Return to last cursor position when opening a file
augroup("LastCursorPosition", { clear = true })
autocmd("BufReadPost", {
  group = "LastCursorPosition",
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Re-run tmux-window-name rename after nvim launches and stops
-- (tmux-window-name only hooks after-select-window by default)
local uv = vim.uv
augroup("TmuxWindowName", { clear = true })
autocmd({ "VimEnter", "VimLeave" }, {
  group = "TmuxWindowName",
  callback = function()
    local path = vim.env.TMUX_PLUGIN_MANAGER_PATH
    if not path then return end
    local script = path .. "/tmux-window-name/scripts/rename_session_windows.py"
    if uv.fs_stat(script) then
      uv.spawn(script, {})
    end
  end,
})
