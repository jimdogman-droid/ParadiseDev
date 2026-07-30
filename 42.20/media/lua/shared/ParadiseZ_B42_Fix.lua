--[[ 
function namedColorToTable(_name)
    if not _name then return end
    local c = Colors.GetColorByName(_name);
    if c then
        return colorToTable(c);
    end

    DebugType.Lua:warn("env.lua-> namedColorToTable color not found: " .. tostring(_name));
    return {
        r=1,
        g=1,
        b=1,
        a=1,
    };
end ]]