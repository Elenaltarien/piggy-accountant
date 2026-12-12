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
    end

    if not found then
        Print("No goals found.")
    end
end

local function CreateGoal(input)

    local amountText, goalName =
        input:match("^(%S+)%s+(.+)$")

    if not amountText then

        Print(
            "Usage: /piggy create 3g Goal Name"
        )

        return
    end

    local target =
        Piggy.Utils.ParseMoney(
            amountText
        )

    if not target or target <= 0 then

        Print(
            "Invalid money amount."
        )

        return
    end

    local goal =
        Piggy.GoalManager:CreateGoal({

            type =
                Piggy.Constants.GOAL_TYPE.CHARACTER,

            owner =
                Piggy.Utils.GetCharacterKey(),

            name =
                goalName,

            target =
                target
        })

    Print(
        string.format(
        "Created goal [%d]",
        goal.id
        )
    )

    Print(
        goal.name
    )   

    Print(
        "Target: " ..
        Piggy.Utils.FormatMoney(
            goal.target
        )   
    )    
    
end

local function ShowDebug()

    local db =
        Piggy.Database:GetDB()

    local characterKey =
        Piggy.Utils.GetCharacterKey()

    local goalCount = 0

    for _ in pairs(db.goals) do
        goalCount = goalCount + 1
    end

    Print("=== Debug Information ===")

    Print(
        "Character: " ..
        characterKey
    )

    Print(
        "Current Gold: " ..
        Piggy.Utils.FormatMoney(
            GetMoney()
        )
    )

    Print(
        "Goals: " ..
        goalCount
    )

    Print(
        "Next Goal ID: " ..
        db.meta.nextGoalID
    )

    Print(
        "DB Version: " ..
        db.version
    )
end

local function DumpGoals()

    local goals =
        Piggy.GoalManager:GetGoals()

    local found = false

    Print("=== Goal Dump ===")

    for goalID, goal in pairs(goals) do

        found = true

        Print(
            "-------------"
        )

        Print(
            string.format(
                "[%d] %s",
                goalID,
                goal.name
            )
        )

        Print(
            "Type: " ..
            goal.type
        )

        Print(
            "Owner: " ..
            goal.owner
        )

        Print(
            "Target: " ..
            Piggy.Utils.FormatMoney(
                goal.target
            )
        )

        Print(
            "Allocated: " ..
            Piggy.Utils.FormatMoney(
                goal.allocated
            )
        )

        Print(
            "Status: " ..
            goal.status
        )
    end

    if not found then
        Print("No goals found.")
    end
end

SlashCmdList["PIGGY"] = function(message)

    local command, rest =
        message:match("^(%S+)%s*(.-)$")

    if not command then

        Print("Commands:")
        Print("/piggy create Goal Name")
        Print("/piggy list")
        Print("/piggy delete ID")
        Print("/piggy debug")
        Print("/piggy dump")

        return
    end

    command =
        command:lower()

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

    elseif command == "debug" then

        ShowDebug()

    elseif command == "dump" then

        DumpGoals()

    elseif command == "delete" then

        local goalID =
            tonumber(rest)

        if not goalID then

            Print(
                "Goal ID required."
            )

            return
        end

        Piggy.GoalManager:DeleteGoal(
            goalID
        )

        Print(
            "Deleted goal " ..
            goalID
        )
    end
end