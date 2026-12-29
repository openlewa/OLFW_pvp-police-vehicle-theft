local Config = require 'config'

local registeredStashes = {}

local function getLoadoutForModel(modelHash)
    if modelHash == `riot` or modelHash == `riot2` then
        return Config.VehicleLoadouts.riot
    end

    if modelHash == `sheriff` or modelHash == `sheriff2` then
        return Config.VehicleLoadouts.sheriff
    end

    return Config.VehicleLoadouts.default
end

local function ensureStash(stashId, modelHash)
    if registeredStashes[stashId] then return end

    exports.ox_inventory:RegisterStash(stashId, 'Police Vehicle Loot', Config.StashSlots, Config.StashWeight, nil, nil, nil)
    local loadout = getLoadoutForModel(modelHash)
    if loadout then
        for i = 1, #loadout do
            local item = loadout[i]
            exports.ox_inventory:AddItem(stashId, item.name, item.count, item.metadata)
        end
    end

    registeredStashes[stashId] = true
end

RegisterNetEvent('pvp_police_vehicle_theft:server:prepareStash', function(netId, modelHash)
    local src = source
    local id = tonumber(netId)
    local model = tonumber(modelHash)
    if not id or id <= 0 or not model then return end
    if not Config.AllowedVehicleModels[model] then return end

    local stashId = ('policeveh_%s'):format(id)
    ensureStash(stashId, model)

    TriggerClientEvent('pvp_police_vehicle_theft:client:openStash', src, stashId)
end)

AddEventHandler('playerDropped', function()
    -- noop placeholder for future anti-farm tracking if needed
end)
