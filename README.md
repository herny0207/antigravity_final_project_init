# Antigravity Final Project Init

## 1. 專案簡介 (Introduction)

本專案旨在開發一套基於毫米波雷達 (mmWave Radar) 的人流追蹤系統，解決影像辨識導致的隱私爭議與 PIR 感測器無法偵測靜止人體的問題。系統利用 FMCW 技術與有限狀態機 (FSM) 演算法，即時判定人員的進出方向。

---

## 2. OpenSpec 開發流程 (OpenSpec Workflow)

本專案採用 **OpenSpec** 規範驅動開發 (Spec-Driven Development) 流程，將開發過程標準化，確保每一項變更都經過提案、規格定義與設計驗證。

### 核心開發機制
- **變更容器 (Changes):** 所有的開發工作都封裝在 `openspec/changes/` 目錄下。每個變更包含：
  - `proposal.md`: 變更目的與影響範圍。
  - `specs/`: 詳細的功能規格要求 (Requirements/Scenarios)。
  - `design.md`: 技術決策與系統架構設計。
  - `tasks.md`: 實作清單與進度追蹤。

### 自動化腳本 (Automation Scripts)
專案根目錄提供了兩個標準化腳本，用於輔助 OpenSpec 的日常開發：
- **`startup.ps1`**: 啟動開發會話。自動執行 `git pull` 同步程式碼，並讀取上一次的交接筆記 (`HANDOVER.md`)。
- **`ending.ps1`**: 結束開發會話。自動驗證 OpenSpec 狀態，引導撰寫交接筆記，並執行 `git push` 同步至 GitHub。

---

## 3. 系統設計與規格 (Proposed Design)

### A. 系統架構
系統分為「感知層 (mmWave Sensor)」、「處理層 (ESP32/Logic)」與「應用層 (Web Dashboard)」。

### B. 硬體規格
- **感測器:** HLK-LD2410 毫米波雷達模組。
- **主控板:** ESP32 微處理器。
- **電源:** 5V Micro USB。

### C. 軟體規格
- **開發語言:** C++ (Arduino IDE) / Python。
- **通訊協議:** HTTP Post / UART。

---

## 4. 詳細實作邏輯 (Implementation)

本專案的核心在於「進出事件判斷邏輯」。感測區域劃分為 **Gate A (遠端)** 與 **Gate B (近端)**：

**狀態機 (FSM) 演算法：**
- **進入 (Entry):** 目標出現在 Gate A → 移動至 Gate B → 訊號消失 = Count + 1。
- **離開 (Exit):** 目標出現在 Gate B → 移動至 Gate A → 訊號消失 = Count - 1。
- **雜訊過濾:** 設定能量閾值 (Energy Threshold)，排除非人體移動的誤觸。

---

## 5. 如何開始？ (How to Start)

1.  執行 `./startup.ps1` 開始您的開發任務。
2.  查看 `openspec/changes/c01-state-machine-logic/` 以了解目前的開發進度。
3.  完成任務後，執行 `./ending.ps1` 記錄並推送您的進度。

---

## 聯絡資訊 (Contact)
Email: henry94027@gmail.com
