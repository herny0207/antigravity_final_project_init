## 1. 環境設定 (Environment Setup)

- [ ] 1.1 建立核心 FSM 處理檔案（例如 `fsm_logic.cpp`）。
- [ ] 1.2 定義 Gate A 與 Gate B 距離範圍的常數。
- [ ] 1.3 定義能量閾值常數。

## 2. 狀態機實作 (State Machine Implementation)

- [ ] 2.1 實作 `IDLE` 狀態處理。
- [ ] 2.2 實作 `AT_GATE_A` 與 `AT_GATE_B` 的狀態切換。
- [ ] 2.3 實作進入 (Entry) 的計數邏輯 (A -> B -> 清除)。
- [ ] 2.4 實作離開 (Exit) 的計數邏輯 (B -> A -> 清除)。

## 3. 雜訊過濾 (Noise Filtering)

- [ ] 3.1 將能量閾值檢查整合至狀態切換邏輯中。

## 4. 驗證 (Verification)

- [ ] 4.1 模擬感測器數據流以模擬「進入」事件。
- [ ] 4.2 模擬感測器數據流以模擬「離開」事件。
- [ ] 4.3 驗證控制台輸出中的計數是否正確更新。
