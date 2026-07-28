local environ = require "environ"
local getty = require "getty"

local args = { ... }
if #args < 2 then
    print("Usage: getty <seat> <command...>")
    print("Use 'default' as the seat to use the built-in monitor and keyboard.")
    return
end

getty.runInSeat(
    args[1], false,
    environ.exec, { reload = true }, table.unpack(args, 2)
)
