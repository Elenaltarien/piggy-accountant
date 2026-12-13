local addonName, Piggy = ...

Piggy.GoalManager = {}

local Constants = Piggy.Constants

function Piggy.GoalManager:CreateGoal(data)
    if not data then
        return nil, "Goal data required."
    end

    if not data.name or data.name == "" then
        return nil, "Goal name required."
    end

    if not data.target or data.target <= 0 then
        return nil, "Goal target must be greater than zero."
    end

    if data.type ~= Piggy.Constants.GOAL_TYPE.CHARACTER and
        data.type ~= Piggy.Constants.GOAL_TYPE.SHARED then

        return nil, "Invalid goal type."
    end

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

    self:EvaluateGoalStatus(goal)

    return goal, nil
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

function Piggy.GoalManager:EvaluateGoalStatus(goal)

    if not goal then
        return
    end

    local oldStatus =
        goal.status

    if goal.allocated >= goal.target then

        goal.status =
            Piggy.Constants.GOAL_STATUS.COMPLETE

        if not goal.completedAt then

            goal.completedAt =
                time()
        end

    else

        goal.status =
            Piggy.Constants.GOAL_STATUS.IN_PROGRESS

        goal.completedAt =
            nil
    end

    if oldStatus ~= goal.status then

        goal.modifiedAt =
            time()
    end

    Piggy.Database:SaveGoal(goal)

end