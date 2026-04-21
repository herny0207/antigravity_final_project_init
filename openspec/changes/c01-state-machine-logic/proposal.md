## Why

誠如專案引言所述，現有的計數方案如 YOLO（隱私疑慮）及 PIR（無法偵測靜止人體）皆有其侷限性。本次變更將實作核心的狀態機（State Machine）邏輯，利用毫米波雷達提供一個高隱私且高精度的室內人流追蹤系統，以滿足智慧建築管理的需求。

## What Changes

- 實作進出偵測的狀態機演算法。
- 定義「Gate A (遠端)」與「Gate B (近端)」偵測區。
- 必須 (SHALL) 與毫米波感測器的數據流（UART）整合。
- 必須 (SHALL) 利用能量閾值（Energy Threshold）實作雜訊過濾。

## 核心能力 (Capabilities)

### 新增能力
- `person-counting-fsm`：追蹤目標在 Gate A 與 Gate B 之間移動的有限狀態機，用於計算進出人數。
  - 進入 (Entry)：A -> B -> 結束 (Count + 1)
  - 離開 (Exit)：B -> A -> 結束 (Count - 1)

### 修改能力
- 無

## 影響範圍 (Impact)

- 處理層的核心邏輯（ESP32 韌體或 Python 分析腳本）。
- 更新如何解析 HLK-LD2410 感測器的距離與能量數據。
