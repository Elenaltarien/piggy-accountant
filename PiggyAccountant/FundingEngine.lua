local addonName, Piggy = ...

Piggy.FundingEngine = {}

function Piggy.FundingEngine:GetGoalFunding(goal)

    if not goal then
        return nil
    end

    local currentGold =
        GetMoney()

    local funded =
        math.min(
            goal.allocated,
            currentGold
        )

    local shortfall =
        math.max(
            0,
            goal.allocated - funded
        )

    local coverage = 0

    if goal.allocated > 0 then

        coverage =
            math.floor(
                (funded / goal.allocated) * 100
            )
    end

    return {

        allocated = goal.allocated,

        funded = funded,

        shortfall = shortfall,

        coverage = coverage
    }
end