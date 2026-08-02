
ParadiseZ = ParadiseZ or {}

function ParadiseZ.getTraitDef(tStr)
    if not tStr then return end
    local tList = CharacterTraitDefinition.getTraits()
    if tStr == '' then return end
    tStr = string.lower(tStr)

    for i = 0, tList:size() - 1 do
        local tDef = tList:get(i)
        if tDef then
            local tType = tDef:getType()
            tType = string.lower(tostring(tType))
            local tLabel = tDef:getLabel()
            tLabel = string.lower(tostring(tLabel))          
            if tStr == tType or tStr == tLabel then
                return tDef
            end
        end
    end
end


function ParadiseZ.isHasTrait(tStr)
    if not tStr then return false end
    local tDef = ParadiseZ.getTraitDef(tStr)
    local pl = getPlayer() 
    local tType = tDef:getType()
    if not tType then return false end
    return pl:hasTrait(tType)
end
