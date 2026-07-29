-- ParadiseZ administrator slash commands. This file is enabled only after
-- Security/ParadiseZ_access.lua completes its server-authoritative check.
ParadiseZAdminChat = ParadiseZAdminChat or {}
local AdminChat = ParadiseZAdminChat
AdminChat.installed = AdminChat.installed == true

function AdminChat.install()
    if AdminChat.installed then
        return
    end
    AdminChat.installed = true

    if not (ParadiseZAccess and ParadiseZAccess.isAuthorized and ParadiseZAccess.isAuthorized()) then
        print("[ParadiseZ] Admin chat was not installed: authorization required.")
        return
    end

    if not (ParadiseZChat and ParadiseZChat.register) then
        print("[ParadiseZ] Admin chat was not installed: player chat is unavailable.")
        return
    end

    ParadiseZChat.register("/scare", function()
        local player = getPlayer and getPlayer() or nil
        if not player or not player:getSquare() then
            return
        end

        getSoundManager():PlayWorldSound("ZombieSurprisedPlayer", player:getSquare(), 0, 5, 5, false)
    end)

    print("[ParadiseZ] Admin chat commands loaded: /scare")
end