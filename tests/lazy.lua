---@diagnostic disable: undefined-field, undefined-global
vim.uv = vim.uv or vim.loop
local cwd = vim.uv.cwd()

local path_sep = jit and (jit.os == "Windows" and "\\" or "/")
    or package.config:sub(1, 1)
if path_sep == "\\" then cwd = cwd:gsub("/", "\\") end

local status, error = pcall(function()
    local root = vim.fn.fnamemodify(".repro", ":p")
    for _, name in ipairs({ "config", "data", "state", "cache" }) do
        vim.env[("XDG_%s_HOME"):format(name:upper())] = root .. "/" .. name
    end

    local lazypath = root .. "/plugins/lazy.nvim"
    if not vim.uv.fs_stat(lazypath) then
        vim.fn.system({
            "git",
            "clone",
            "--filter=blob:none",
            "https://github.com/folke/lazy.nvim.git",
            lazypath,
        })
    end
    vim.opt.runtimepath:prepend(lazypath)

    local debug_getinfo = debug.getinfo(1, "S")
    assert(debug_getinfo, "failed to retrieve lua debug source path!")
    local current_file = debug_getinfo.source:sub(2)
    local plugin_root = vim.fn.fnamemodify(current_file, ":p:h:h")
    local lazy_opts = {
        root = root .. "/plugins",
        dev = {
            path = plugin_root,
        },
    }

    local plugins = {
        { dir = cwd, dev = true },
    }

    ---@diagnostic disable-next-line: param-type-mismatch
    require("lazy").setup(plugins, lazy_opts)
    require("neopywal").setup()
    vim.cmd.colorscheme("neopywal")
end)

---@diagnostic disable-next-line: unnecessary-if
if error then print(error) end
vim.cmd(status and "0cq" or "1cq")
