-- Compile-checks Lua files; exits 1 on any syntax error or no arguments.
--   CI:     lua .github/scripts/check-syntax.lua $(git ls-files '*.lua')
--   Neovim: nvim -l .github/scripts/check-syntax.lua $(git ls-files '*.lua')
local files = arg
if #files == 0 then
  io.stderr:write("check-syntax: no files given\n")
  os.exit(1)
end
local failed = 0
for _, path in ipairs(files) do
  local chunk, err = loadfile(path)
  if not chunk then
    io.stderr:write(err, "\n")
    failed = failed + 1
  end
end
if failed > 0 then
  io.stderr:write(("check-syntax: %d of %d files failed\n"):format(failed, #files))
  os.exit(1)
end
print(("check-syntax: %d files compiled"):format(#files))
