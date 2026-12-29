return {
    InteractionKey = 38, -- E
    InteractionDistance = 2.8,
    WantedLevelOnTheft = 3,
    WantedLockSeconds = 40,
    StashSlots = 25,
    StashWeight = 45000,

    AllowedVehicleModels = {
        [`police`] = true,
        [`police2`] = true,
        [`police3`] = true,
        [`police4`] = true,
        [`policeb`] = true,
        [`policeold1`] = true,
        [`policeold2`] = true,
        [`policet`] = true,
        [`policet3`] = true,
        [`police5`] = true,
        [`fbi`] = true,
        [`fbi2`] = true,
        [`sheriff`] = true,
        [`sheriff2`] = true,
        [`riot`] = true,
        [`riot2`] = true,
        [`pranger`] = true
    },

    VehicleLoadouts = {
        default = {
            { name = 'WEAPON_PISTOL', count = 1, metadata = { registered = false } },
            { name = 'ammo-9', count = 60 }
        },
        riot = {
            { name = 'WEAPON_PISTOL', count = 1, metadata = { registered = false } },
            { name = 'WEAPON_SMG', count = 1, metadata = { registered = false } },
            { name = 'ammo-9', count = 120 },
            { name = 'ammo-rifle', count = 90 }
        },
        sheriff = {
            { name = 'WEAPON_PISTOL', count = 1, metadata = { registered = false } },
            { name = 'WEAPON_PUMPSHOTGUN', count = 1, metadata = { registered = false } },
            { name = 'ammo-9', count = 60 },
            { name = 'ammo-shotgun', count = 32 }
        },
        policeb = {
            { name = 'WEAPON_PISTOL', count = 1, metadata = { registered = false } },
            { name = 'WEAPON_SMG', count = 1, metadata = { registered = false } },
            { name = 'ammo-9', count = 90 }
        },
        fbi = {
            { name = 'WEAPON_PISTOL', count = 1, metadata = { registered = false } },
            { name = 'WEAPON_CARBINERIFLE', count = 1, metadata = { registered = false } },
            { name = 'ammo-9', count = 90 },
            { name = 'ammo-rifle', count = 120 }
        },
        fbi2 = {
            { name = 'WEAPON_PISTOL', count = 1, metadata = { registered = false } },
            { name = 'WEAPON_CARBINERIFLE', count = 1, metadata = { registered = false } },
            { name = 'ammo-9', count = 90 },
            { name = 'ammo-rifle', count = 120 }
        }
    }
}
