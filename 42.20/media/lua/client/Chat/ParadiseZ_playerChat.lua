-- ParadiseZ player slash commands. Commands registered here are intercepted
-- before B42 sends an unknown slash command to the server.
require "Chat/ISChat"

ParadiseZChat = ParadiseZChat or {}
local Chat = ParadiseZChat
Chat.handlers = Chat.handlers or {}

-- This is the proven B42 chat-panel path. ChatManager messages are routed to
-- the debug console in this context, while the panel receives this directly.
function Chat.writeToChat(text)
    local chat = ISChat and ISChat.instance or nil
    local tab = chat and (chat.chatText or chat.defaultTab) or nil
    if not tab then
        print(text)
        return
    end

    table.insert(tab.chatTextLines, text .. " <LINE>")
    tab.text = table.concat(tab.chatTextLines)
    tab:paginate()
end

function Chat.register(command, handler)
    Chat.handlers[string.lower(command)] = handler
end

function Chat.handle(command)
    if type(command) ~= "string" then
        return false
    end

    local handler = Chat.handlers[string.lower(command)]
    if not handler then
        return false
    end

    handler()
    return true
end

if not Chat.chatHookInstalled then
    Chat.chatHookInstalled = true
    Chat.originalOnCommandEntered = ISChat.onCommandEntered

    function ISChat:onCommandEntered()
        local chat = ISChat.instance
        local command = chat and chat.textEntry and chat.textEntry:getText() or nil

        if Chat.handle(command) then
            chat:logChatCommand(command)
            chat:unfocus()
            doKeyPress(false)
            chat.timerTextEntry = 20
            return
        end

        return Chat.originalOnCommandEntered(self)
    end
end

-- This command intentionally has no feedback. Its effect is the feedback.
Chat.register("/die", function()
    local player = getPlayer and getPlayer() or nil
    if not player or not player:isAlive() then
        return
    end

    if isClient and isClient() then
        sendClientCommand("ParadiseZ_chat", "die", {})
    else
        player:Kill(nil)
    end
end)

-- Reserve the command so non-admins do not receive B42's unknown-command
-- response. ParadiseZ_adminChat.lua replaces this silent handler for admins.
Chat.register("/scare", function()
end)

-- Prompt-only test command. The gift function will be added separately.
Chat.register("/glytch3r", function()
    Chat.writeToChat("Gift received!")
end)

print("[ParadiseZ] Player chat commands loaded: /die, /glytch3r")