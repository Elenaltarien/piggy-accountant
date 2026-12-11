local addonName, Piggy = ...

Piggy.GoalManager = {}

local Constants = Piggy.Constants

function Piggy.GoalManager:CreateGoal(
    goalType,
    name,
    targetGold
)

    local id =
        Piggy.Database:GetNextGoalID()

    local goal = {

        id = id,

        name = name,

        type = goalType,

        owner = Piggy.Utils.GetCharacterKey(),

        target = targetGold * 10000,

        allocated = 0,

        priority = 1,

        status = Constants.GOAL_STATUS.IN_PROGRESS,

        claimBehavior =
            Constants.CLAIM_BEHAVIOR.ARCHIVE,

        overflowType =
            Constants.OVERFLOW_TYPE.STOP,

        overflowGoalID = nil,

        createdAt = time(),

        modifiedAt = time(),

        completedAt = nil,

        claimedAt = nil,

        archivedAt = nil
    }

    Piggy.Database:SaveGoal(goal)

    return goal
end

function Piggy.GoalManager:GetGoal(goalID)

    return Piggy.Database:GetGoal(goalID)
end

function Piggy.GoalManager:DeleteGoal(goalID)

    Piggy.Database:DeleteGoal(goalID)
end

function Piggy.GoalManager:GetGoals()

    return Piggy.Database:GetGoals()
end