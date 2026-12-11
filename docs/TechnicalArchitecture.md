# Technical Architecture

## Folder Structure

```text
PiggyAccountant/

├── PiggyAccountant.toc
├── Core.lua
├── Constants.lua
├── Utilities.lua
├── Database.lua
├── GoalManager.lua
├── AllocationEngine.lua
├── FundingEngine.lua
├── TransferEngine.lua
├── Statistics.lua
├── EventRouter.lua
├── PigComments.lua
├── Debug.lua

└── UI/
```

## Layers

```text
UI Layer
↓
Business Logic
↓
Accounting Layer
↓
Data Layer
```

## Dependency Rules

Allowed:

UI → GoalManager → FundingEngine → Database

Forbidden:

FundingEngine → UI

Database → UI
```
