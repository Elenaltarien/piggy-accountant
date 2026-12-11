local addonName, Piggy = ...

Piggy.Constants = {}

Piggy.Constants.GOAL_TYPE = {
    CHARACTER = "character",
    SHARED = "shared"
}

Piggy.Constants.GOAL_STATUS = {
    IN_PROGRESS = "IN_PROGRESS",
    COMPLETE = "COMPLETE",
    CLAIMED = "CLAIMED",
    ARCHIVED = "ARCHIVED"
}

Piggy.Constants.CLAIM_BEHAVIOR = {
    ARCHIVE = "archive",
    RESET = "reset",
    KEEP_OPEN = "keepOpen"
}

Piggy.Constants.OVERFLOW_TYPE = {
    STOP = "stop",
    OVERFLOW = "overflow",
    MANUAL = "manual"
}

Piggy.Constants.INCOME_SOURCE = {
    LOOT = "loot",
    QUEST = "quest",
    VENDOR = "vendor",
    AUCTION = "auctionSale",
    MAIL = "mail",
    TRADE = "trade",
    BANK = "bank",
    GUILDBANK = "guildBank",
    UNKNOWN = "unknown"
}