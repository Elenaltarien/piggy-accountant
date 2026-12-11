local addonName, Piggy = ...

Piggy.GoalManager = {}

local Constants = Piggy.Constants

function Piggy.GoalManager:CreateGoal(data)

    local goalID =
        Piggy.Database:GetNextGoalID()

    local goal = {

        id = goalID,

        name = data.name,

        type = data.type,

        owner = data.owner,

        target = data.target,

        allocated = 0,

        priority = data.priority or 1,

        status =
            Constants.GOAL_STATUS.IN_PROGRESS,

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

function Piggy.GoalManager:GetGoals()

    return Piggy.Database:GetGoals()
end

function Piggy.GoalManager:DeleteGoal(goalID)

    Piggy.Database:DeleteGoal(goalID)
end