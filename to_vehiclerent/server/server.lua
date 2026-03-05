Citizen.CreateThread(function()
    exports.oxmysql:execute([[
        CREATE TABLE IF NOT EXISTS `tolib_rentvehicles` (
            `rentId` int(11) NOT NULL AUTO_INCREMENT,
            `identifier` text DEFAULT NULL,
            `model` text DEFAULT NULL,
            `plate` text NOT NULL,
            PRIMARY KEY (`rentId`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
    ]], {}, function(result)
    end)
end)

lib.callback.register("to_lib:rentVehicleKey", function(src, model)
    local money = framework.money(src)

    price = Config.Vehicles[model].price

    if money >= price then
        framework.RemoveMoney(src, "bank", price)
        local plate = "RENT"
        local result = MySQL.Sync.fetchAll('SELECT plate FROM tolib_rentvehicles')

        local x = 0
        while true do
            x += 1
            for i, n in ipairs(result) do
                if plate .. x == n.plate then
                    goto continue
                end
            end
            break
            ::continue::
        end
        plate = plate .. x

        local identifier = framework.getIdentifier(src)
        MySQL.Async.execute('INSERT INTO tolib_rentvehicles(identifier, plate, model) VALUES(@identifier, @plate, @model)', {
            ["identifier"] = identifier,
            ["plate"] = plate,
            ["model"] = model
        })

        giveKey(src, plate, model)
        return true, plate
    else
        return false, nil
    end
end)

lib.callback.register("to_lib:returnVehicleList", function(src) 
    local identifier = framework.getIdentifier(src)

    local result = MySQL.Sync.fetchAll('SELECT plate, model FROM tolib_rentvehicles WHERE identifier = @identifier', {
        ["identifier"] = identifier
    })

    return result
end)

lib.callback.register("to_lib:returnVehicles", function(src, plate, model) 
    local result = removeKey(src, plate, model)

    if plate and result then
        local result = MySQL.Async.execute('DELETE FROM tolib_rentvehicles WHERE plate = @palte', {
            ["palte"] = plate
        })

        framework.AddMoney(src, (Config.Vehicles[model].price / 100) * Config.returnPercentage)
        return true
    else
        return false
    end

    
end)