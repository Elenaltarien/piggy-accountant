local addonName, Piggy = ...

Piggy.Utils = {}

function Piggy.Utils.GetCharacterKey()

    local fullName =
        GetUnitName("player", true)

    if fullName and fullName ~= "" then
        return fullName
    end

    return UnitName("player")
end

function Piggy.Utils.GetDisplayName()

    return GetUnitName("player", true)
        or UnitName("player")
end

function Piggy.Utils.ParseMoney(input)

    if not input then
        return nil
    end

    local gold =
        tonumber(input:match("(%d+)g")) or 0

    local silver =
        tonumber(input:match("(%d+)s")) or 0

    local copper =
        tonumber(input:match("(%d+)c")) or 0

    return
        (gold * 10000) +
        (silver * 100) +
        copper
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