# Database Specification

## Root Object

```lua
PiggyAccountantDB = {

    version = 1,

    meta = {},

    settings = {},

    characters = {},

    goals = {},

    statistics = {},

    history = {}
}
```

## Goal Object

```lua
{
    id = 1,

    name = "Level 40 Training",

    type = "character",

    owner = "Elena-Realm",

    target = 30000,

    allocated = 0,

    priority = 1,

    status = "IN_PROGRESS",

    claimBehavior = "archive",

    overflowType = "stop",

    overflowGoalID = nil,

    createdAt = 0,

    modifiedAt = 0,

    completedAt = nil,

    claimedAt = nil,

    archivedAt = nil
}
```
