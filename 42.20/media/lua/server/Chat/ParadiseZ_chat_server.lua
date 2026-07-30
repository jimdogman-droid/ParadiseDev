-- Server authority for player-affecting ParadiseZ chat commands.
local MODULE = "ParadiseZ_chat"

Events.OnClientCommand.Add(function(module, command, player, args)
    if module ~= MODULE or not player then
        return
    end

    if command == "die" and player:isAlive() then
        player:Kill(nil)
    end
end)