## 背景 (Context)

本系統使用 HLK-LD2410 毫米波雷達，該雷達提供靜止與運動偵測。核心邏輯將依照 README 的軟體規格，使用 C++ (適用於 ESP32) 實作。

## 目標 / 非目標 (Goals / Non-Goals)

**目標：**
- 實作雙區（Gate A/B）有限狀態機。
- 在標準教室門口場景中達成高準確度。
- 利用能量閾值過濾環境雜訊。

**非目標：**
- 實作複雜的多人同時追蹤（平行路徑）。
- 在此變更中完成完整的 HTTP Post 傳輸（重點在於 FSM 邏輯）。

## 決策 (Decisions)

### 決策 1：偵測區定義 (Gate Definition)
Gate A 定義為遠端範圍（例如 2.0m - 3.0m），Gate B 定義為近端範圍（例如 0.5m - 1.5m）。這些閾值必須 (SHALL) 是可配置的。

### 決策 2：狀態切換 (State Transitions)
我們將使用列舉 (enum) 來表示狀態：`IDLE` (閒置), `AT_GATE_A` (在 A 區), `AT_GATE_B` (在 B 區), `PENDING_ENTRY` (待定進入), `PENDING_EXIT` (待定離開)。

### 決策 3：雜訊過濾 (Noise Filter)
我們將使用 LD2410 提供的原始能量值來過濾靜止或微小的干擾。
