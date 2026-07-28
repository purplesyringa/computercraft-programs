return function(seat)
    return {
        description = "Shell on seat " .. seat,
        type = "process",
        command = { "multishell" },
        seat = seat,
    }
end
