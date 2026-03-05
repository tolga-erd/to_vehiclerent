function giveKey(src, plate, model)
    if Config.key == "item" then
        local metadata = {
            plate = plate,
            model = model
        }
        return framework.AddItem(src, Config.keyItem, 1, metadata)
    else
        return -- Custom key script here
    end
end

function removeKey(src, plate, model)
    if Config.key == "item" then
        local metadata = {
            plate = plate,
            model = model
        }
        return framework.RemoveItem(src, Config.keyItem, 1, metadata)
    else
        return -- Custom key script here
    end
end

function notification(type, title, description)

    lib.notify({
        title = title,
        description = description,
        type = type
    })
end
