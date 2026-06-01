package = "compat53"
version = "scm-1"
source = {
   url = "git+https://github.com/andrewstarks/lua-compat-5.3.git",
   branch = "lua55",
}
description = {
   summary = "Compatibility module providing Lua-5.3-style APIs for Lua 5.2 and 5.1",
   detailed = [[
      This is a small module that aims to make it easier to write Lua
      code in a Lua-5.3-style that runs on Lua 5.1+.
      It does *not* make Lua 5.2 (or even 5.1) entirely compatible
      with Lua 5.3, but it brings the API closer to that of Lua 5.3.
   ]],
   homepage = "https://github.com/lunarmodules/lua-compat-5.3",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1, < 5.6",
   --"struct" -- make Roberto's struct module optional
}
-- Lua-only build: on Lua 5.5 the C backports (utf8/table/string/io) are
-- redundant — those libraries are native — and compiling Lua's own pre-5.5
-- lib sources against the 5.5 C API is needless risk. Consumers on 5.5
-- (e.g. lua-http) need only the Lua-side compat53 modules, which no-op what
-- 5.5 already provides.
build = {
   type = "builtin",
   modules = {
      ["compat53.init"] = "compat53/init.lua",
      ["compat53.module"] = "compat53/module.lua",
      ["compat53.file_mt"] = "compat53/file_mt.lua",
   }
}

