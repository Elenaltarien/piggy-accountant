# Event Flow Specification

## Core Pipeline

```text
Event
↓
Classify
↓
Income / Transfer / Spending
↓
Allocation
↓
Funding Recalculation
↓
Shortfall Detection
↓
UI Refresh
↓
Pig Commentary
```

## Income

```text
PLAYER_MONEY
↓
Money Increased
↓
Source Detection
↓
Allocation Engine
↓
Funding Engine
↓
UI Refresh
```

## Spending

```text
PLAYER_MONEY
↓
Money Decreased
↓
Funding Recalculation
↓
Shortfall Detection
↓
UI Refresh
```
