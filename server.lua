local Bridge = exports['community_bridge']:Bridge()

RegisterServerEvent("clearkeys:removeItems", function(item, amount)
    local src = source

    -- Attempt to remove the item using Bridge.Inventory.RemoveItem
    local success = Bridge.Inventory.RemoveItem(src, item, amount)

    if success then
        print(("Removed %s x%d from player %d"):format(item, amount, src))
    else
        print(("Failed to remove %s from player %d"):format(item, src))
    end
end)