Config = {}

Config.Framework = "qb" -- esx, qb
Config.key = "item" -- item, custom || shared/functions.lua giveKey and removeKey functions
Config.keyItem = "vehicle_key" -- if it is Config.key, it is available
Config.returnPercentage = 60 -- the money that will be given back after the vehicles are returned (in percentage terms)

Config.Vehicles = {
    ["blistaa"] = {
        label = "Blista",
        image = 'blista.png',
        price = 300 -- Hourly price
    },
    ["zentorno"] = {
        label = "Pegassi Zentorno",
        image = 'zentorno.png',
        price = 1000 -- Hourly price
    },
    ["f620"] = {
        label = "F620",
        image = 'f620.png',
        price = 1000 -- Hourly price
    },
    ["buffalo4"] = {
        label = "Buffalo STX",
        image = 'buffalo4.png',
        price = 1000 -- Hourly price
    },
    ["vigero2"] = {
        label = "Vigero ZX",
        image = 'vigero2.png',
        price = 1000 -- Hourly price
    },
    ["cinquemila"] = {
        label = "Cinquemila",
        image = 'cinquemila.png',
        price = 1000 -- Hourly price
    },
    ["club"] = {
        label = "Club",
        image = 'club.png',
        price = 1000 -- Hourly price
    },
    ["kanjo"] = {
        label = "Blista Kanjo",
        image = 'club.png',
        price = 1000 -- Hourly price
    },
    ["stafford"] = {
        label = "Stafford",
        image = 'stafford.png',
        price = 1000 -- Hourly price
    },
    ["fmj"] = {
        label = "FMJ",
        image = 'fmj.png',
        price = 1000 -- Hourly price
    },
}


Config.renterPed = {
    { 
        pedloc = vec4(-1038.94, -2730.76, 19.19, 246.61), 
        model = "a_m_m_business_01",
        vehSpawnLoc = vec4(-1036.77, -2728.90, 20.04, 238.11),
    },
}
