local M = {}

---@param msg string|string[]
---@param opts? LazyNotifyOpts
function M.info(msg, opts)
    opts = opts or {}
    opts.level = vim.log.levels.INFO
    M.notify(msg, opts)
end

---@param msg string|string[]
---@param opts? LazyNotifyOpts
function M.error(msg, opts)
    opts = opts or {}
    opts.level = vim.log.levels.ERROR
    M.notify(msg, opts)
end

---@class lazyvim.util.treesitter
M.treesitter = {}
M.treesitter._installed = nil ---@type table<string,boolean>?
M.treesitter._queries = {} ---@type table<string,boolean>

---@param update boolean?
function M.treesitter.get_installed(update)
    if update then
        M.treesitter._installed, M.treesitter._queries = {}, {}
        for _, lang in
            ipairs(require("nvim-treesitter").get_installed("parsers"))
        do
            M.treesitter._installed[lang] = true
        end
    end
    return M.treesitter._installed or {}
end

---@param lang string
---@param query string
function M.treesitter.have_query(lang, query)
    local key = lang .. ":" .. query
    if M.treesitter._queries[key] == nil then
        M.treesitter._queries[key] = vim.treesitter.query.get(lang, query)
            ~= nil
    end
    return M.treesitter._queries[key]
end

---@param what string|number|nil
---@param query? string
---@overload fun(buf?:number):boolean
---@overload fun(ft:string):boolean
---@return boolean
function M.treesitter.have(what, query)
    what = what or vim.api.nvim_get_current_buf()
    what = (type(what) == "number" and vim.bo[what].filetype or what) --[[@as string]]
    local lang = vim.treesitter.language.get_lang(what)
    if lang == nil or M.treesitter.get_installed()[lang] == nil then
        return false
    end
    if query and not M.treesitter.have_query(lang, query) then return false end
    return true
end

function M.treesitter.foldexpr()
    return M.treesitter.have(nil, "folds") and vim.treesitter.foldexpr() or "0"
end

function M.treesitter.indentexpr()
    return M.treesitter.have(nil, "indents")
            and require("nvim-treesitter").indentexpr()
        or -1
end

---@return string?
local function win_find_cl()
    local path = "C:/Program Files (x86)/Microsoft Visual Studio"
    local pattern = "*/*/VC/Tools/MSVC/*/bin/Hostx64/x64/cl.exe"
    return vim.fn.globpath(path, pattern, true, true)[1]
end

---@return boolean ok, lazyvim.util.treesitter.Health health
function M.treesitter.check()
    local is_win = vim.fn.has("win32") == 1
    ---@param tool string
    ---@param win boolean?
    local function have(tool, win)
        return (win == nil or is_win == win) and vim.fn.executable(tool) == 1
    end

    local have_cc = vim.env.CC ~= nil
        or have("cc", false)
        or have("cl", true)
        or (is_win and win_find_cl() ~= nil)

    if not have_cc and is_win and vim.fn.executable("gcc") == 1 then
        vim.env.CC = "gcc"
        have_cc = true
    end

    ---@class lazyvim.util.treesitter.Health: table<string,boolean>
    local ret = {
        ["tree-sitter (CLI)"] = have("tree-sitter"),
        ["C compiler"] = have_cc,
        tar = have("tar"),
        curl = have("curl"),
    }
    local ok = true
    for _, v in pairs(ret) do
        ok = ok and v
    end
    return ok, ret
end

---@param cb fun()
function M.treesitter.build(cb)
    M.treesitter.ensure_treesitter_cli(function(_, err)
        local ok, health = M.treesitter.check()
        if ok then
            return cb()
        else
            local lines =
                { "Unmet requirements for **nvim-treesitter** `main`:" }
            local keys = vim.tbl_keys(health) ---@type string[]
            table.sort(keys)
            for _, k in pairs(keys) do
                lines[#lines + 1] = ("- %s `%s`"):format(
                    health[k] and "✅" or "❌",
                    k
                )
            end
            vim.list_extend(lines, {
                "",
                "See the requirements at [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter/tree/main?tab=readme-ov-file#requirements)",
                "Run `:checkhealth nvim-treesitter` for more information.",
            })
            if vim.fn.has("win32") == 1 and not health["C compiler"] then
                lines[#lines + 1] =
                    "Install a C compiler with `winget install --id=BrechtSanders.WinLibs.POSIX.UCRT -e`"
            end
            vim.list_extend(lines, err and { "", err } or {})
            M.error(lines, { title = "LazyVim Treesitter" })
        end
    end)
end

---@param cb fun(ok:boolean, err?:string)
function M.treesitter.ensure_treesitter_cli(cb)
    if vim.fn.executable("tree-sitter") == 1 then return cb(true) end

    -- try installing with mason
    if not pcall(require, "mason") then
        return cb(
            false,
            "`mason.nvim` is disabled in your config, so we cannot install it automatically."
        )
    end

    -- check again since we might have installed it already
    if vim.fn.executable("tree-sitter") == 1 then return cb(true) end

    local mr = require("mason-registry")
    mr.refresh(function()
        local p = mr.get_package("tree-sitter-cli")
        if not p:is_installed() then
            M.info("Installing `tree-sitter-cli` with `mason.nvim`...")
            p:install(
                nil,
                vim.schedule_wrap(function(success)
                    if success then
                        M.info("Installed `tree-sitter-cli` with `mason.nvim`.")
                        cb(true)
                    else
                        cb(
                            false,
                            "Failed to install `tree-sitter-cli` with `mason.nvim`."
                        )
                    end
                end)
            )
        end
    end)
end

---@diagnostic disable: undefined-field
vim.uv = vim.uv or vim.loop
local cwd = vim.uv.cwd()
local root = "/tmp/neopywal_minit"

if vim.fn.isdirectory(root) == 0 then vim.fn.mkdir(root, "p") end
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
    profiling = {
        loader = true,
        require = true,
    },
}

local plugins = {
    {
        dir = cwd,
        opts = {

            use_palette = "" .. cwd .. "/tests/colors-wal.vim",
            default_fileformats = false,
            default_plugins = false,
        },
        config = function(_, opts)
            vim.g.neopywal_debug = true
            require("neopywal").setup(opts)
            vim.cmd.colorscheme("neopywal")
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        version = false,
        build = ":TSUpdate",
        commit = vim.fn.has("nvim-0.12") == 0
                and "7caec274fd19c12b55902a5b795100d21531391f"
            or nil,
        opts_extend = { "ensure_installed" },
        opts = {
            auto_install = true, -- Explicitly ensure it installs on startup
            indent = { enable = true },
            highlight = { enable = true },
            folds = { enable = true },
            ensure_installed = {
                "bash",
                "c",
                "diff",
                "html",
                "javascript",
                "jsdoc",
                "json",
                "lua",
                "luadoc",
                "luap",
                "markdown",
                "markdown_inline",
                "printf",
                "python",
                "query",
                "regex",
                "toml",
                "tsx",
                "typescript",
                "vim",
                "vimdoc",
                "xml",
                "yaml",
            },
        },
        config = function(_, opts)
            local TS = require("nvim-treesitter")
            if not TS.get_installed then
                return M.error(
                    "Please use `:Lazy` and update `nvim-treesitter`"
                )
            elseif type(opts.ensure_installed) ~= "table" then
                return M.error(
                    "`nvim-treesitter` opts.ensure_installed must be a table"
                )
            end
            TS.setup(opts)
            M.treesitter.get_installed(true)
            local install = vim.tbl_filter(
                function(lang) return not M.treesitter.have(lang) end,
                opts.ensure_installed or {}
            )
            if #install > 0 then
                M.treesitter.build(function()
                    TS.install(install, { summary = true }):await(function()
                        M.treesitter.get_installed(true) -- refresh the installed langs
                    end)
                end)
            end
        end,
    },
}

---@diagnostic disable-next-line: param-type-mismatch
require("lazy").setup(plugins, lazy_opts)
vim.opt.rtp:append(root .. "/data/nvim/site")
