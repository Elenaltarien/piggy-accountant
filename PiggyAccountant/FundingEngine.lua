local addonName, Piggy = ...

Piggy.FundingEngine = {}

local function SortGoals(a, b)

    if a.priority ~= b.priority then
        return a.priority < b.priority
    end

    if a.createdAt ~= b.createdAt then
        return a.createdAt < b.createdAt
    end

    return a.id < b.id
end

function Piggy.FundingEngine:GetCharacterFunding()

    local goals =
        Piggy.GoalManager:GetGoals()

    local characterGoals = {}

    local characterKey =
        Piggy.Utils.GetCharacterKey()

    for _, goal in pairs(goals) do

        if goal.type ==
            Piggy.Constants.GOAL_TYPE.CHARACTER
        and goal.owner ==
            characterKey then

            table.insert(
                characterGoals,
                goal
            )
        end
    end

    table.sort(
        characterGoals,
        SortGoals
    )

    local availableGold =
        GetMoney()

    local results = {}

    for _, goal in ipairs(characterGoals) do

        local funded =
            math.min(
                goal.allocated,
                availableGold
            )

        availableGold =
            availableGold - funded

        local shortfall =
            goal.allocated - funded

        local coverage = 0

        if goal.allocated > 0 then

            coverage =
                math.floor(
                    (funded /
                    goal.allocated) * 100
                )
        end

        results[goal.id] = {

            funded = funded,

            shortfall = shortfall,

            coverage = coverage,

            allocated = goal.allocated
        }
    end

    return results
end