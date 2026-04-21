# person-counting-fsm Specification

## Purpose
TBD - created by archiving change c02-state-machine-logic. Update Purpose after archive.
## Requirements
### Requirement: 進入 (Entry) 偵測
系統必須 (MUST) 透過追蹤目標通過定義區域的路徑，來偵測人員進入房間的行為。

#### Scenario: 成功進入
- **當 (WHEN)** 目標在 Gate A (遠端) 被偵測到。
- **且 (AND)** 目標隨後移動到 Gate B (近端)。
- **且 (AND)** 目標訊號從 Gate B 消失。
- **則 (THEN)** 進入計數必須 (SHALL) 增加 1。

### Requirement: 離開 (Exit) 偵測
系統必須 (MUST) 透過反向追蹤路徑來偵測人員離開房間的行為。

#### Scenario: 成功離開
- **當 (WHEN)** 目標在 Gate B (近端) 被偵測到。
- **且 (AND)** 目標隨後移動到 Gate A (遠端)。
- **且 (AND)** 目標訊號從 Gate A 消失。
- **則 (THEN)** 進入計數必須 (SHALL) 減少 1（或離開計數增加）。

### Requirement: 雜訊過濾 (Noise Filtering)
系統必須 (MUST) 區分有效的人員移動與環境雜訊（如窗簾飄動、寵物）。

#### Scenario: 低於閾值的雜訊
- **當 (WHEN)** 偵測到的能量等級低於定義的「能量閾值 (Energy Threshold)」。
- **則 (THEN)** 系統必須 (SHALL) 忽略該移動，且不得切換狀態機狀態。

