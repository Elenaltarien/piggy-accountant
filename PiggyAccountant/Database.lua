local addonName, Piggy = ...

Piggy.Utils = {}

function Piggy.Utils.GetCharacterKey()
    return UnitName("player") .. "-" .. GetRealmName()
end

function Piggy.Utils.FormatMoney(copper)
    copper = math.max(0, copper or 0)

    local gold = math.floor(copper / 10000)
    local silver = math.floor((copper % 10000) / 100)
    local copperOnly = copper % 100

    return string.format(
        "%dg %ds %dc",
        gold,
        silver,
        copperOnly
    )
end

function Piggy.Utils.TimeStamp()
    return time()
end