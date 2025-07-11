local Bridge = exports['community_bridge']:Bridge()

RegisterCommand("clearkeys", function()
    local itemCount = Bridge.Inventory.GetItemCount(Config.Item)

    if itemCount and itemCount > 0 then
        TriggerServerEvent("clearkeys:removeItems", Config.Item, itemCount)
        print("Removed " .. itemCount .. "x " .. Config.Item)
    else
        print("You don't have any " .. Config.Item)
    end
end, false)