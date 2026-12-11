local addonName, Piggy = ...

SLASH_PIGGY1 = "/piggy"

local function Print(msg)

    DEFAULT_CHAT_FRAME:AddMessage(
        "|cffd8b14fPiggy Accountant:|r "..msg
    )
end

local function ListGoals()

    local goals =
        Piggy.GoalManager:GetGoals()

    local count = 0

    Print("Goals:")

    for id, goal in pairs(goals) do

        count = count + 1

        Print(
            string.format(
                "[%d] %s | Target: %s",
                id,
                goal.name,
                Piggy.Utils.FormatMoney(goal.target)
            )
        )
    end

    if count == 0 then
        Print("No goals found.")
    end
end

local function CreateTestGoal(args)

    local goal =
        Piggy.GoalManager:CreateGoal(
            "character",
            args,
            3
        )

    Print(
        string.format(
            "Created goal [%d] %s",
            goal.id,
            goal.name
        )
    )
end

SlashCmdList["PIGGY"] = function(msg)

    local command, rest =
        msg:match("^(%S+)%s*(.-)$")

    if not command then
        Print("Commands:")
        Print("/piggy create Goal Name")
        Print("/piggy list")
        Print("/piggy delete 1")
        return
    end

    command = command:lower()

    if command == "create" then

        if rest == "" then

            Print("Goal name required.")
            return
        end

        CreateTestGoal(rest)

    elseif command == "list" then

        ListGoals()

    elseif command == "delete" then

        local id =
            tonumber(rest)

        if not id then
            Print("Goal ID required.")
            return
        end

        Piggy.GoalManager:DeleteGoal(id)

        Print(
            "Deleted goal "..id
        )
    end
end