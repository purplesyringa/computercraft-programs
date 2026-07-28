local Controller = require "getty.controller"

local getty = {
    palettes = require "getty.palettes",
    Defaults = require "getty.defaults",
    Seat = require "getty.seat",
}

getty.current = getty.Seat.current

-- Allocate a new controller for seat `seat` if the seat is vacant and run `func(ctrl)` with the controller.
-- Seats thought to be occupied can be taken by `force`.
local function withController(seat, force, func)
    assert(not force, "force not supported yet")
    if os._ctrls[seat] and not force then
        error("occupied seat " .. seat, 0)
    end
    local ctrl = Controller.new(seat)
    os._ctrls[seat] = ctrl
    local result = table.pack(pcall(func, ctrl))
    os._ctrls[seat] = nil
    if not result[1] then
        error(result[2], 0)
    end
    return table.unpack(result, 2, result.n)
end

function getty.runInSeat(seat, force, func, ...)
    if seat then
        local args = table.pack(...)
        withController(seat, force, function(ctrl)
            ctrl:run(func, table.unpack(args, 1, args.n))
        end)
    else
        -- run without seat
        func(...)
    end
end

return getty
