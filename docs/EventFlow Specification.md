# Event Flow Specification

## Definitions

Spendable Gold = Current Gold - Allocated Savings

## Accounting Rules
Goal allocations may never exceed available spendable gold through normal user workflows. Shortfalls are created only through subsequent spending, transfers, or wealth reductions, never through the allocation process itself.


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
