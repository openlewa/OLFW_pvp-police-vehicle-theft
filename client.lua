local Config = require 'config'

local theftActiveUntil = 0
local usedVehicleStashes = {}

local function isAllowedPoliceVehicle(vehicle)
    if not vehicle or vehicle == 0 then return false end
    local model = GetEntityModel(vehicle)
    return Config.AllowedVehicleModels[model] == true, model
end

local function getTargetVehicle()
    local ped = cache.ped
    if IsPedInAnyVehicle(ped, false) then
        return GetVehiclePedIsIn(ped, false)
    end

    local coords = GetEntityCoords(ped)
    return GetClosestVehicle(coords.x, coords.y, coords.z, Config.InteractionDistance + 1.4, 0, 70)
end

local function applyWanted()
    theftActiveUntil = GetGameTimer() + (Config.WantedLockSeconds * 1000)
    SetMaxWantedLevel(5)
    SetPlayerWantedLevel(cache.playerId, Config.WantedLevelOnTheft, false)
    SetPlayerWantedLevelNow(cache.playerId, false)
    SetWantedLevelDifficulty(cache.playerId, 1.0)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName('Polizei-Waffenklau! Fahndung +3')
    EndTextCommandThefeedPostTicker(false, false)
end

local function openVehicleStash(vehicle, modelHash)
    local netId = NetworkGetNetworkIdFromEntity(vehicle)
    if not netId or netId == 0 then
        return
    end

    if not usedVehicleStashes[netId] then
        usedVehicleStashes[netId] = true
        applyWanted()
    end

    TriggerServerEvent('pvp_police_vehicle_theft:server:prepareStash', netId, modelHash)
end

RegisterNetEvent('pvp_police_vehicle_theft:client:openStash', function(stashId)
    if not stashId then return end
    exports.ox_inventory:openInventory('stash', stashId)
end)

CreateThread(function()
    while true do
        local sleep = 750
        local vehicle = getTargetVehicle()
        local allowed, modelHash = isAllowedPoliceVehicle(vehicle)

        if allowed then
            local ped = cache.ped
            local vehCoords = GetEntityCoords(vehicle)
            local pedCoords = GetEntityCoords(ped)
            local distance = #(pedCoords - vehCoords)

            if distance <= Config.InteractionDistance then
                sleep = 0

                local helpText
                if IsPedInAnyVehicle(ped, false) and GetVehiclePedIsIn(ped, false) == vehicle then
                    helpText = '[E] Polizei-Waffenfach öffnen (im Fahrzeug)'
                else
                    helpText = '[E] Polizei-Waffenfach am Fahrzeug öffnen'
                end

                BeginTextCommandDisplayHelp('STRING')
                AddTextComponentSubstringPlayerName(helpText)
                EndTextCommandDisplayHelp(0, false, true, 1)

                if IsControlJustPressed(0, Config.InteractionKey) then
                    openVehicleStash(vehicle, modelHash)
                    Wait(400)
                end
            end
        end

        Wait(sleep)
    end
end)

CreateThread(function()
    while true do
        if theftActiveUntil > 0 and GetGameTimer() < theftActiveUntil then
            if GetPlayerWantedLevel(cache.playerId) < Config.WantedLevelOnTheft then
                SetPlayerWantedLevel(cache.playerId, Config.WantedLevelOnTheft, false)
                SetPlayerWantedLevelNow(cache.playerId, false)
            end
            Wait(1000)
        else
            theftActiveUntil = 0
            Wait(2000)
        end
    end
end)
