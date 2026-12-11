local addonName, Piggy = ...

Piggy.Database = {}

local defaults = {

    version = 1,

    meta = {
        nextGoalID = 1
    },

    settings = {},

    characters = {},

    goals = {},

    statistics = {},

    history = {}
}

function Piggy.Database:Initialize()

    PiggyAccountantDB = PiggyAccountantDB or {}

    for key, value in pairs(defaults) do

        if PiggyAccountantDB[key] == nil then
            PiggyAccountantDB[key] = value
        end
    end

    local characterKey =
        Piggy.Utils.GetCharacterKey()

    if not PiggyAccountantDB.characters[characterKey] then

        PiggyAccountantDB.characters[characterKey] = {

            name = UnitName("player"),

            realm = GetRealmName(),

            class = select(2, UnitClass("player")),

            createdAt = time(),

            lastSeen = time(),

            reserveThreshold = 0,

            autoSaveEnabled = true,

            allocations = {},

            sourceFilters = {},

            statistics = {}
        }
    end
end

function Piggy.Database:GetDB()

    return PiggyAccountantDB
end

function Piggy.Database:GetNextGoalID()

    local id =
        PiggyAccountantDB.meta.nextGoalID

    PiggyAccountantDB.meta.nextGoalID =
        PiggyAccountantDB.meta.nextGoalID + 1

    return id
end

function Piggy.Database:SaveGoal(goal)

    PiggyAccountantDB.goals[goal.id] = goal
end

function Piggy.Database:GetGoal(goalID)

    return PiggyAccountantDB.goals[goalID]
end

function Piggy.Database:DeleteGoal(goalID)

    PiggyAccountantDB.goals[goalID] = nil
end

function Piggy.Database:GetGoals()

    return PiggyAccountantDB.goals
end