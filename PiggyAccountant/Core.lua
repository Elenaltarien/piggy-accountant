local addonName, Piggy = ...

Piggy.name = addonName

Piggy.modules = {}

local frame = CreateFrame("Frame")

frame:RegisterEvent("ADDON_LOADED")

frame:SetScript("OnEvent", function(self, event, ...)
    if event == "ADDON_LOADED" then
        local loadedAddon = ...

        if loadedAddon ~= addonName then
            return
        end

        if Piggy.Database and Piggy.Database.Initialize then
            Piggy.Database:Initialize()
        end

        print("|cffd8b14fPiggy Accountant loaded.|r")
    end
end)
