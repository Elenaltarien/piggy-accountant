local addonName, Piggy = ...

SLASH_PIGGY1 = "/piggy"

local function Print(message)

    DEFAULT_CHAT_FRAME:AddMessage(
        "|cffd8b14fPiggy Accountant:|r " ..
        tostring(message)
    )
end

local function ListGoals()

    local goals =
        Piggy.GoalManager:GetGoals()

    local found = false

    Print("Goals:")

    for goalID, goal in pairs(goals) do

        found = true

        Print(
            string.format(
                "[%d] %s",
                goalID,
                goal.name
            )
        )

        Print(
            string.format(
                "Target: %s",
                Piggy.Utils.FormatMoney(goal.target)
            )
        )

        Print(
            string.format(
                "Status: %s",
                goal.status
            )
        )
    end

    if not found then
        Print("No goals found.")
    end
end

local function CreateGoal(goalName)

    local goal =
        Piggy.GoalManager:CreateGoal({

            type =
                Piggy.Constants.GOAL_TYPE.CHARACTER,

            owner =
                Piggy.Utils.GetCharacterKey(),

            name =
                goalName,

            target =
                30000
        })

    Print(
        string.format(
            "Created goal [%d] %s",
            goal.id,
            goal.name
        )
    )
end

SlashCmdList["PIGGY"] = function(message)

    local command, rest =
        message:match("^(%S+)%s*(.-)$")

    if not command then

        Print("Commands:")
        Print("/piggy create Goal Name")
        Print("/piggy list")
        Print("/piggy delete ID")

        return
    end

    command = command:lower()

    if command == "create" then

        if rest == "" then

            Print(
                "Goal name required."
            )

            return
        end

        CreateGoal(rest)

    elseif command == "list" then

        ListGoals()

    elseif command == "delete" then

        local goalID =
            tonumber(rest)

        if not goalID then

            Print(
                "Goal ID required."
            )

            return
        end

        Piggy.GoalManager:DeleteGoal(goalID)

        Print(
            "Deleted goal " ..
            goalID
        )
    end
end